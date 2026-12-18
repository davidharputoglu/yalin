#include "my_application.h"

#include <flutter_linux/flutter_linux.h>
#ifdef GDK_WINDOWING_X11
#include <gdk/gdkx.h>
#endif

#include "flutter/generated_plugin_registrant.h"

// G_APPLICATION_DEFAULT_FLAGS est une valeur d'énumération (pas une
// macro #define) ajoutée dans GLib 2.74 ; #ifndef ne peut donc pas la
// détecter. On teste la vraie version de GLib à la place : sur RHEL
// (GLib < 2.74), on retombe sur G_APPLICATION_FLAGS_NONE, qui n'y est
// alors pas dépréciée.
#include <glib.h>
#if !GLIB_CHECK_VERSION(2, 74, 0)
#define G_APPLICATION_DEFAULT_FLAGS G_APPLICATION_FLAGS_NONE
#endif

struct _MyApplication {
  GtkApplication parent_instance;
  char** dart_entrypoint_arguments;
  GtkWindow* window;             // Conservée pour basculer l'affichage.
  FlMethodChannel* window_channel;  // Canal 'yalin/window' avec Dart.
  GPtrArray* pending_files;         // Fichiers reçus avant que Dart soit prêt.
  gboolean dart_ready;              // Dart a appelé 'takePendingFiles'.
};

G_DEFINE_TYPE(MyApplication, my_application, GTK_TYPE_APPLICATION)

// Tailles par défaut : mode "sans bordure" (style lanceur) et mode
// "normal" (barre de titre du système, redimensionnable).
static const gint kYalinWindowWidth = 680;
static const gint kYalinWindowHeight = 480;
static const gint kYalinNormalWidth = 900;
static const gint kYalinNormalHeight = 620;
static const gint kYalinMinWidth = 520;
static const gint kYalinMinHeight = 380;

// Style de fenêtre choisi dans les Paramètres : le fichier
// ~/.local/share/yalin/window_style contient "frameless" (sans bordure)
// ou "normal". Par défaut : fenêtre normale avec barre de titre.
static gboolean is_frameless_style() {
  g_autofree gchar* path = g_build_filename(g_get_home_dir(), ".local", "share",
                                            "yalin", "window_style", nullptr);
  g_autofree gchar* contents = nullptr;
  if (!g_file_get_contents(path, &contents, nullptr, nullptr)) return FALSE;
  return g_str_has_prefix(g_strstrip(contents), "frameless");
}

// Nom affiché choisi à l'installation (fichier local_name du dossier de
// données), « Yalın » par défaut.
static gchar* read_local_name() {
  const gchar* xdg = g_getenv("XDG_DATA_HOME");
  g_autofree gchar* path = (xdg != nullptr && *xdg != '\0')
      ? g_build_filename(xdg, "yalin", "local_name", nullptr)
      : g_build_filename(g_get_home_dir(), ".local", "share", "yalin",
                         "local_name", nullptr);
  g_autofree gchar* contents = nullptr;
  if (g_file_get_contents(path, &contents, nullptr, nullptr)) {
    gchar* name = g_strstrip(g_strdup(contents));
    if (name[0] != '\0') return name;
    g_free(name);
  }
  return g_strdup("Yalın");
}

// Lit une chaîne dans les arguments (Map) envoyés par Dart, ou renvoie
// [fallback] : sert à afficher les sélecteurs de fichiers dans la langue
// de l'interface.
static const gchar* string_arg(FlValue* args, const gchar* key,
                               const gchar* fallback) {
  if (args == nullptr || fl_value_get_type(args) != FL_VALUE_TYPE_MAP) {
    return fallback;
  }
  FlValue* value = fl_value_lookup_string(args, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_STRING) {
    return fallback;
  }
  return fl_value_get_string(value);
}

// Réinitialise le pointeur conservé si la fenêtre venait à être
// détruite par un autre moyen que le cycle normal de l'app (sécurité
// contre pointeur pendant).
static void on_window_destroy(GtkWidget* widget, gpointer user_data) {
  MyApplication* self = MY_APPLICATION(user_data);
  self->window = nullptr;
}

// Gère les appels envoyés par Dart sur le canal 'yalin/window'.
// Seule méthode actuellement supportée : 'hide' (masque la fenêtre
// sans tuer le process, pour une réouverture instantanée).
// Permet de déplacer la fenêtre (sans bordure système, donc sans
// poignée native) en cliquant-glissant sur la zone d'en-tête (icône +
// nom "Yalın", ~68px de haut dans l'UI Flutter). Utilise l'API GTK
// dédiée au déplacement interactif, qui fonctionne aussi bien sous
// X11 que sous Wayland — contrairement à gtk_window_move().
static gboolean on_window_button_press(GtkWidget* widget,
                                        GdkEventButton* event,
                                        gpointer user_data) {
  GtkWindow* win = GTK_WINDOW(widget);

  // Fenêtre normale : la barre de titre du système gère déjà le
  // déplacement et le redimensionnement — on ne touche à aucun clic.
  if (gtk_window_get_decorated(win)) return FALSE;

  // Mode sans bordure : pas de bords système, donc on gère le
  // redimensionnement ici (zone de 6 px sur les bords et les coins).
  if (event->type == GDK_BUTTON_PRESS && event->button == 1 &&
      !gtk_window_get_decorated(win) && !gtk_window_is_maximized(win)) {
    const gint kBorder = 6;
    const gint w = gtk_widget_get_allocated_width(widget);
    const gint h = gtk_widget_get_allocated_height(widget);
    const gboolean left = event->x < kBorder;
    const gboolean right = event->x > w - kBorder;
    const gboolean top = event->y < kBorder;
    const gboolean bottom = event->y > h - kBorder;
    GdkWindowEdge edge = GDK_WINDOW_EDGE_NORTH;
    gboolean on_edge = TRUE;
    if (top && left) edge = GDK_WINDOW_EDGE_NORTH_WEST;
    else if (top && right) edge = GDK_WINDOW_EDGE_NORTH_EAST;
    else if (bottom && left) edge = GDK_WINDOW_EDGE_SOUTH_WEST;
    else if (bottom && right) edge = GDK_WINDOW_EDGE_SOUTH_EAST;
    else if (top) edge = GDK_WINDOW_EDGE_NORTH;
    else if (bottom) edge = GDK_WINDOW_EDGE_SOUTH;
    else if (left) edge = GDK_WINDOW_EDGE_WEST;
    else if (right) edge = GDK_WINDOW_EDGE_EAST;
    else on_edge = FALSE;
    if (on_edge) {
      gtk_window_begin_resize_drag(win, edge, (gint)event->button,
                                   (gint)event->x_root, (gint)event->y_root,
                                   event->time);
      return TRUE;
    }
  }

  const gint kHeaderHeight = 68;
  // Coin supérieur droit réservé aux boutons Flutter (paramètres, ajout,
  // réduire/agrandir/fermer) : on laisse passer le clic sans déclencher
  // le déplacement de fenêtre. Largeur réelle de la fenêtre (elle est
  // maintenant redimensionnable).
  const gint kButtonZoneWidth = 260;
  const gint kWindowWidth = gtk_widget_get_allocated_width(widget);
  if (event->type == GDK_BUTTON_PRESS && event->button == 1 &&
      event->y < kHeaderHeight &&
      event->x < (kWindowWidth - kButtonZoneWidth)) {
    gtk_window_begin_move_drag(GTK_WINDOW(widget), (gint)event->button,
                                (gint)event->x_root, (gint)event->y_root,
                                event->time);
    return TRUE;
  }
  return FALSE;
}

// Transmet un fichier à Dart ("Ouvrir avec Yalın" dans le gestionnaire de
// fichiers). Si Dart n'a pas encore signalé qu'il est prêt (lancement
// initial), le chemin est mis en attente : Dart le récupère ensuite via
// la méthode 'takePendingFiles'.
static void send_file_to_dart(MyApplication* self, const gchar* path) {
  if (self->dart_ready && self->window_channel != nullptr) {
    g_autoptr(FlValue) arg = fl_value_new_string(path);
    fl_method_channel_invoke_method(self->window_channel, "openFile", arg,
                                     nullptr, nullptr, nullptr);
  } else {
    g_ptr_array_add(self->pending_files, g_strdup(path));
  }
}

// Affiche la fenêtre et la ramène au premier plan, sans jamais la
// masquer (contrairement à la bascule d'un second lancement).
static void raise_window(MyApplication* self) {
  if (self->window == nullptr) return;
  gboolean was_visible = gtk_widget_get_visible(GTK_WIDGET(self->window));
  gtk_window_present(self->window);
  if (!was_visible && self->window_channel != nullptr) {
    fl_method_channel_invoke_method(self->window_channel, "shown", nullptr,
                                     nullptr, nullptr, nullptr);
  }
}

static void method_call_handler(FlMethodChannel* channel,
                                 FlMethodCall* method_call,
                                 gpointer user_data) {
  MyApplication* self = MY_APPLICATION(user_data);
  const gchar* method = fl_method_call_get_name(method_call);

  g_autoptr(FlMethodResponse) response = nullptr;
  if (g_strcmp0(method, "hide") == 0) {
    if (self->window != nullptr) {
      gtk_widget_hide(GTK_WIDGET(self->window));
    }
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(nullptr));
  } else if (g_strcmp0(method, "pickFile") == 0) {
    // Sélecteur de fichier natif GTK (pas de dépendance Dart externe).
    // Renvoie le chemin choisi (String) ou null si annulé.
    FlValue* args = fl_method_call_get_args(method_call);
    GtkFileChooserNative* chooser = gtk_file_chooser_native_new(
        string_arg(args, "title", "Choisir un fichier"),
        self->window ? GTK_WINDOW(self->window) : nullptr,
        GTK_FILE_CHOOSER_ACTION_OPEN, string_arg(args, "accept", "Ouvrir"),
        string_arg(args, "cancel", "Annuler"));
    gint result = gtk_native_dialog_run(GTK_NATIVE_DIALOG(chooser));
    g_autoptr(FlValue) path_value = nullptr;
    if (result == GTK_RESPONSE_ACCEPT) {
      g_autofree gchar* filename =
          gtk_file_chooser_get_filename(GTK_FILE_CHOOSER(chooser));
      path_value = fl_value_new_string(filename);
    } else {
      path_value = fl_value_new_null();
    }
    g_object_unref(chooser);
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(path_value));
  } else if (g_strcmp0(method, "pickFolder") == 0) {
    // Sélecteur de DOSSIER (ex: dossier d'un jeu ScummVM), même
    // principe que pickFile mais avec SELECT_FOLDER.
    FlValue* args = fl_method_call_get_args(method_call);
    GtkFileChooserNative* chooser = gtk_file_chooser_native_new(
        string_arg(args, "title", "Choisir un dossier"),
        self->window ? GTK_WINDOW(self->window) : nullptr,
        GTK_FILE_CHOOSER_ACTION_SELECT_FOLDER,
        string_arg(args, "accept", "Choisir"),
        string_arg(args, "cancel", "Annuler"));
    gint result = gtk_native_dialog_run(GTK_NATIVE_DIALOG(chooser));
    g_autoptr(FlValue) path_value = nullptr;
    if (result == GTK_RESPONSE_ACCEPT) {
      g_autofree gchar* filename =
          gtk_file_chooser_get_filename(GTK_FILE_CHOOSER(chooser));
      path_value = fl_value_new_string(filename);
    } else {
      path_value = fl_value_new_null();
    }
    g_object_unref(chooser);
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(path_value));
  } else if (g_strcmp0(method, "minimize") == 0) {
    if (self->window != nullptr) gtk_window_iconify(self->window);
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(nullptr));
  } else if (g_strcmp0(method, "toggleMaximize") == 0) {
    if (self->window != nullptr) {
      if (gtk_window_is_maximized(self->window)) {
        gtk_window_unmaximize(self->window);
      } else {
        gtk_window_maximize(self->window);
      }
    }
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(nullptr));
  } else if (g_strcmp0(method, "closeWindow") == 0) {
    // Ferme la fenêtre : comme c'est la seule, Yalın se termine.
    if (self->window != nullptr) gtk_window_close(self->window);
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(nullptr));
  } else if (g_strcmp0(method, "setDecorated") == 0) {
    // Bascule barre de titre système / sans bordure, immédiatement.
    FlValue* args = fl_method_call_get_args(method_call);
    gboolean decorated = TRUE;
    if (args != nullptr && fl_value_get_type(args) == FL_VALUE_TYPE_BOOL) {
      decorated = fl_value_get_bool(args);
    }
    if (self->window != nullptr) {
      gtk_window_set_decorated(self->window, decorated);
    }
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(nullptr));
  } else if (g_strcmp0(method, "takePendingFiles") == 0) {
    // Dart est prêt : on lui remet les fichiers reçus avant qu'il le soit
    // (lancement initial via "Ouvrir avec Yalın"). Ensuite, les nouveaux
    // fichiers lui sont poussés directement par la méthode 'openFile'.
    self->dart_ready = TRUE;
    g_autoptr(FlValue) list = fl_value_new_list();
    for (guint i = 0; i < self->pending_files->len; i++) {
      fl_value_append_take(
          list, fl_value_new_string(static_cast<const gchar*>(
                    g_ptr_array_index(self->pending_files, i))));
    }
    g_ptr_array_set_size(self->pending_files, 0);
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(list));
  } else {
    response = FL_METHOD_RESPONSE(fl_method_not_implemented_response_new());
  }

  g_autoptr(GError) error = nullptr;
  if (!fl_method_call_respond(method_call, response, &error)) {
    g_warning("Failed to send method call response: %s", error->message);
  }
}

// Implémente GApplication::activate.
static void my_application_activate(GApplication* application) {
  MyApplication* self = MY_APPLICATION(application);

  // Instance déjà active (ex : raccourci clavier global appuyé de
  // nouveau) : on bascule juste la visibilité de la fenêtre existante
  // au lieu d'en recréer une — comportement attendu d'un launcher.
  // Visible ET au premier plan : on la masque (bascule, utile avec un
  // raccourci clavier global). Visible mais passée derrière un autre
  // programme (ex : un jeu lancé), ou masquée : on la ramène devant.
  if (self->window != nullptr) {
    if (gtk_widget_get_visible(GTK_WIDGET(self->window)) &&
        gtk_window_is_active(self->window)) {
      gtk_widget_hide(GTK_WIDGET(self->window));
    } else {
      raise_window(self);
    }
    return;
  }

  GtkWindow* window =
      GTK_WINDOW(gtk_application_window_new(GTK_APPLICATION(application)));
  self->window = window;
  g_signal_connect(window, "destroy", G_CALLBACK(on_window_destroy), self);

  // --- Configuration native de la fenêtre Yalın -----------------------

  // Titre officiel : utilisé par le gestionnaire de fenêtres / la barre
  // des tâches, même si aucune décoration n'est visible.
  g_autofree gchar* local_name = read_local_name();
  gtk_window_set_title(window, local_name);

  // Icône de la fenêtre : d'abord le PNG embarqué dans le bundle Flutter
  // (data/flutter_assets/assets/icons/app_icon.png, à côté de l'exécutable),
  // pour que l'icône s'affiche aussi en AppImage ou en archive sans
  // installation. Sinon, on retombe sur l'icône du thème hicolor installée
  // par les paquets et par install.sh.
  g_autofree gchar* exe_path = g_file_read_link("/proc/self/exe", nullptr);
  if (exe_path != nullptr) {
    g_autofree gchar* exe_dir = g_path_get_dirname(exe_path);
    g_autofree gchar* icon_path = g_build_filename(
        exe_dir, "data", "flutter_assets", "assets", "icons",
        "app_icon.png", nullptr);
    if (g_file_test(icon_path, G_FILE_TEST_EXISTS)) {
      gtk_window_set_icon_from_file(window, icon_path, nullptr);
      gtk_window_set_default_icon_from_file(icon_path, nullptr);
    } else {
      gtk_window_set_default_icon_name("yalin");
    }
  } else {
    gtk_window_set_default_icon_name("yalin");
  }

  // Style choisi dans les Paramètres : fenêtre normale (barre de titre
  // du système : réduire, agrandir, fermer) par défaut, ou "sans bordure"
  // (style lanceur, coins arrondis dessinés par Flutter).
  const gboolean frameless = is_frameless_style();
  gtk_window_set_decorated(window, !frameless);

  // Fenêtre redimensionnable, avec une taille minimale.
  gtk_window_set_default_size(window,
                              frameless ? kYalinWindowWidth : kYalinNormalWidth,
                              frameless ? kYalinWindowHeight : kYalinNormalHeight);
  gtk_window_set_resizable(window, TRUE);
  gtk_widget_set_size_request(GTK_WIDGET(window), kYalinMinWidth, kYalinMinHeight);

  // CENTER (pas CENTER_ALWAYS) : centre au premier affichage seulement.
  // CENTER_ALWAYS recentrerait de force à chaque bascule d'affichage
  // (mode résident), rendant la fenêtre impossible à déplacer.
  gtk_window_set_position(window, GTK_WIN_POS_CENTER);

  // Active un fond transparent (nécessite un compositeur actif) afin que
  // Flutter puisse dessiner lui-même les coins arrondis et l'ombre
  // turquoise sans rectangle GTK opaque derrière. Si le compositing
  // n'est pas disponible, on retombe simplement sur le fond sombre uni
  // dessiné par le thème Flutter (#121212).
  GtkWidget* window_widget = GTK_WIDGET(window);
  GdkScreen* screen = gtk_widget_get_screen(window_widget);
  GdkVisual* rgba_visual = gdk_screen_get_rgba_visual(screen);
  if (frameless && rgba_visual != nullptr && gdk_screen_is_composited(screen)) {
    gtk_widget_set_visual(window_widget, rgba_visual);
    gtk_widget_set_app_paintable(window_widget, TRUE);
  }

  gtk_widget_show(GTK_WIDGET(window));

  // Active la détection de clic pour le déplacement de fenêtre (zone
  // d'en-tête uniquement, voir on_window_button_press).
  gtk_widget_add_events(GTK_WIDGET(window), GDK_BUTTON_PRESS_MASK);
  g_signal_connect(window, "button-press-event",
                    G_CALLBACK(on_window_button_press), nullptr);

  g_autoptr(FlDartProject) project = fl_dart_project_new();
  fl_dart_project_set_dart_entrypoint_arguments(project,
                                                 self->dart_entrypoint_arguments);

  FlView* view = fl_view_new(project);
  gtk_widget_show(GTK_WIDGET(view));
  gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));

  fl_register_plugins(FL_PLUGIN_REGISTRY(view));

  // Canal Dart <-> natif ('yalin/window') : permet à l'UI de demander
  // à masquer la fenêtre (mode résident, process conservé) et permet
  // au natif de prévenir l'UI quand elle redevient visible.
  FlEngine* engine = fl_view_get_engine(view);
  FlBinaryMessenger* messenger = fl_engine_get_binary_messenger(engine);
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  self->window_channel = fl_method_channel_new(
      messenger, "yalin/window", FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(
      self->window_channel, method_call_handler, self, nullptr);

  gtk_widget_grab_focus(GTK_WIDGET(view));
}

// Implémente GApplication::open : fichiers transmis en argument, par
// exemple via "Ouvrir avec Yalın" dans le gestionnaire de fichiers.
static void my_application_open(GApplication* application,
                                GFile** files,
                                gint n_files,
                                const gchar* hint) {
  MyApplication* self = MY_APPLICATION(application);

  if (self->window == nullptr) {
    my_application_activate(application);  // Premier lancement : crée la fenêtre.
  } else {
    raise_window(self);  // Jamais de bascule/masquage dans ce cas.
  }

  for (gint i = 0; i < n_files; i++) {
    g_autofree gchar* path = g_file_get_path(files[i]);
    if (path != nullptr) {
      send_file_to_dart(self, path);
    }
  }
}

// Implémente GApplication::local_command_line.
static gboolean my_application_local_command_line(GApplication* application,
                                                    gchar*** arguments,
                                                    int* exit_status) {
  MyApplication* self = MY_APPLICATION(application);
  // Retire le premier argument (nom du binaire).
  self->dart_entrypoint_arguments = g_strdupv(*arguments + 1);

  g_autoptr(GError) error = nullptr;
  if (!g_application_register(application, nullptr, &error)) {
     g_warning("Failed to register: %s", error->message);
     *exit_status = 1;
     return TRUE;
  }

  // Fichiers passés en argument (ex : "Ouvrir avec Yalın") : on ne garde
  // que les fichiers existants, les options (--xxx) sont ignorées.
  g_autoptr(GPtrArray) files = g_ptr_array_new_with_free_func(g_object_unref);
  for (gchar** arg = *arguments + 1; *arg != nullptr; arg++) {
    if ((*arg)[0] == '-') continue;
    g_autoptr(GFile) file = g_file_new_for_commandline_arg(*arg);
    g_autofree gchar* path = g_file_get_path(file);
    if (path != nullptr && g_file_test(path, G_FILE_TEST_IS_REGULAR)) {
      g_ptr_array_add(files, g_object_ref(file));
    }
  }

  if (files->len > 0) {
    // Transmis à l'instance principale (via D-Bus si ce n'est pas nous).
    g_application_open(application, reinterpret_cast<GFile**>(files->pdata),
                       files->len, "");
  } else {
    g_application_activate(application);
  }
  *exit_status = 0;

  return TRUE;
}

// Implémente GApplication::startup.
static void my_application_startup(GApplication* application) {
  //// Actions éventuelles à effectuer au démarrage de l'application.

  G_APPLICATION_CLASS(my_application_parent_class)->startup(application);
}

// Implémente GApplication::shutdown.
static void my_application_shutdown(GApplication* application) {
  //// Actions éventuelles à effectuer à l'arrêt de l'application.

  G_APPLICATION_CLASS(my_application_parent_class)->shutdown(application);
}

// Implémente GObject::dispose.
static void my_application_dispose(GObject* object) {
  MyApplication* self = MY_APPLICATION(object);
  g_clear_pointer(&self->dart_entrypoint_arguments, g_strfreev);
  g_clear_object(&self->window_channel);
  g_clear_pointer(&self->pending_files, g_ptr_array_unref);
  G_OBJECT_CLASS(my_application_parent_class)->dispose(object);
}

static void my_application_class_init(MyApplicationClass* klass) {
  G_APPLICATION_CLASS(klass)->activate = my_application_activate;
  G_APPLICATION_CLASS(klass)->open = my_application_open;
  G_APPLICATION_CLASS(klass)->local_command_line = my_application_local_command_line;
  G_APPLICATION_CLASS(klass)->startup = my_application_startup;
  G_APPLICATION_CLASS(klass)->shutdown = my_application_shutdown;
  G_OBJECT_CLASS(klass)->dispose = my_application_dispose;
}

static void my_application_init(MyApplication* self) {
  self->pending_files = g_ptr_array_new_with_free_func(g_free);
  self->dart_ready = FALSE;
}

MyApplication* my_application_new() {
  // Fixe le nom du programme à l'identifiant de l'application : aide le
  // gestionnaire de fenêtres / l'environnement de bureau à l'identifier
  // et à utiliser la bonne icône, etc.
  g_set_prgname(APPLICATION_ID);

  // Pas de G_APPLICATION_NON_UNIQUE : une seule instance tourne à la
  // fois. Un second lancement (raccourci clavier) réactive celle-ci
  // au lieu d'en démarrer une autre — voir my_application_activate.
  // HANDLES_OPEN : permet de recevoir des fichiers en argument ("Ouvrir
  // avec Yalın") — voir my_application_open.
  return MY_APPLICATION(g_object_new(my_application_get_type(),
                                      "application-id", APPLICATION_ID,
                                      "flags",
                                      static_cast<GApplicationFlags>(
                                          G_APPLICATION_DEFAULT_FLAGS |
                                          G_APPLICATION_HANDLES_OPEN),
                                      nullptr));
}
