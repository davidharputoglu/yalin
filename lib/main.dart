import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common/sqlite_api.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'l10n/app_localizations.dart';

part 'edit_entry.dart';
part 'uninstall.dart';
part 'settings_screen.dart';
part 'library_screen.dart';
part 'installer.dart';
part 'launch_options.dart';
part 'gog.dart';
part 'steam.dart';
part 'steam_account.dart';
part 'epic.dart';
part 'itch.dart';
part 'ea.dart';
part 'ubisoft.dart';
part 'auto_stores.dart';
part 'game_updates.dart';
part 'playtime.dart';
part 'saves.dart';
part 'gamepad.dart';
part 'perf.dart';
part 'global_shortcut.dart';
part 'task_progress.dart';
part 'battlenet.dart';
part 'archive.dart';
part 'export.dart';
part 'theme.dart';
part 'dxvk.dart';
part 'diagnostics.dart';
part 'emulators.dart';
part 'gamepad_nav.dart';
part 'sound.dart';

// ---------------------------------------------------------------------------
// Palette & constantes de style — suit le thème actif (appTheme).
// `turquoise` reste l'alias historique de la couleur d'accent.
// ---------------------------------------------------------------------------
class YalinColors {
  static YalinTheme get current => appTheme.value;
  static Color get background => current.background;
  static Color get container => current.container;
  static Color get surface => current.surface;
  static Color get accent => current.accent;
  static Color get turquoise => current.accent;
  static Color get onAccent => current.onAccent;
  static Color get textPrimary => current.textPrimary;
  static Color get textSecondary => current.textSecondary;
  static Color get divider => current.divider;
  static Color get danger => current.danger;
  static Color get warning => current.warning;
}

const double kWindowWidth = 680;
const double kWindowHeight = 480;

// À garder synchronisé manuellement avec la version dans pubspec.yaml
// et yalin.spec à chaque bump de version.
const String kYalinVersion = '0.3.0';
const String kYalinGithubRepo = 'davidharputoglu/yalin';

// ---------------------------------------------------------------------------
// Point d'entrée
// ---------------------------------------------------------------------------
Future<void> main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Si une mise à jour a été téléchargée en arrière-plan, on lance tout de
  // suite la nouvelle version (sans rien demander) et l'ancienne s'arrête.
  await YalinUpdater.applyPendingUpdateAndRestart(args);

  // Initialisation du moteur SQLite FFI pour l'environnement desktop Linux.
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  // Affiche la fenêtre tout de suite : les réglages (thème, langue, nom)
  // sont chargés ensuite dans _initialize(), pendant l'écran de démarrage.
  runApp(const YalinApp());
}

/// Délai maximal d'une requête réseau (réponse) : sans lui, une connexion
/// lente ou bloquée laisserait un écran d'attente indéfiniment.
const Duration _kHttpTimeout = Duration(seconds: 25);

/// Client HTTP avec délai de connexion : à utiliser partout à la place de
/// HttpClient().
HttpClient newHttpClient() {
  final client = HttpClient();
  client.connectionTimeout = const Duration(seconds: 10);
  return client;
}

/// Langue de l'interface choisie dans Paramètres (null = langue du système).
final ValueNotifier<Locale?> appLocale = ValueNotifier<Locale?>(null);

/// Nom affiché de l'application (choisi pendant l'installation, « Yalın »
/// par défaut).
final ValueNotifier<String> appName = ValueNotifier<String>('Yalın');

/// Style de fenêtre : 'normal' (barre de titre du système : réduire,
/// agrandir, fermer) ou 'frameless' (sans bordure, style lanceur).
final ValueNotifier<String> windowStyle = ValueNotifier<String>('normal');

const MethodChannel _kWindowChannel = MethodChannel('yalin/window');

/// Clé du navigateur principal (navigation au gamepad et retours).
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

/// Observateur stable des routes pour les sons d'ouverture/retour.
final SoundNavigatorObserver soundNavigatorObserver = SoundNavigatorObserver();

/// Commandes de fenêtre envoyées au code natif GTK (my_application.cc).
class WindowController {
  static Future<void> minimize() async {
    try {
      await _kWindowChannel.invokeMethod('minimize');
    } catch (_) {}
  }

  static Future<void> toggleMaximize() async {
    try {
      await _kWindowChannel.invokeMethod('toggleMaximize');
    } catch (_) {}
  }

  static Future<void> close() async {
    try {
      await _kWindowChannel.invokeMethod('closeWindow');
    } catch (_) {}
  }

  static String _styleFilePath() => p.join(
        Platform.environment['HOME'] ?? '',
        '.local',
        'share',
        'yalin',
        'window_style',
      );

  /// Le code natif lit ce petit fichier au démarrage pour créer la fenêtre
  /// dans le bon style (avant que Dart ne soit prêt).
  static Future<void> _writeStyleFile(String style) async {
    try {
      final f = File(_styleFilePath());
      await f.parent.create(recursive: true);
      await f.writeAsString(style);
    } catch (_) {}
  }

  /// Applique un style : mémorisé pour les prochains démarrages et
  /// appliqué tout de suite à la fenêtre ouverte.
  static Future<void> setStyle(String style) async {
    windowStyle.value = style;
    await AppDatabase.instance.setSetting('window_style', style);
    await _writeStyleFile(style);
    try {
      await _kWindowChannel.invokeMethod('setDecorated', style != 'frameless');
    } catch (_) {}
  }

  /// Change la langue de l'interface ('system' = langue du système).
  static Future<void> setLanguage(String code) async {
    appLocale.value = code == 'system' ? null : Locale(code);
    await AppDatabase.instance.setSetting('language', code);
  }

  /// Au démarrage : relit les réglages enregistrés (style, langue).
  static Future<void> loadSavedSettings() async {
    // Fenêtre toujours normale (barre de titre du système).
    windowStyle.value = 'normal';
    await _writeStyleFile('normal');
    var lang = await AppDatabase.instance.getSetting('language');
    if (lang == null || lang.isEmpty) {
      // Langue choisie pendant l'installation (script install.sh) :
      // enregistrée une seule fois dans les réglages, puis le fichier
      // est supprimé.
      try {
        final home = Platform.environment['HOME'] ?? '';
        final xdg = Platform.environment['XDG_DATA_HOME'];
        final shareDir = (xdg != null && xdg.isNotEmpty)
            ? xdg
            : p.join(home, '.local', 'share');
        final file = File(p.join(shareDir, 'yalin', 'language'));
        if (await file.exists()) {
          final code = (await file.readAsString()).trim();
          const supported = {'fr', 'en', 'it', 'pt', 'es', 'tr', 'ar'};
          if (supported.contains(code)) {
            await AppDatabase.instance.setSetting('language', code);
            await file.delete();
            lang = code;
          }
        }
      } catch (_) {}
    }
    appLocale.value = (lang == null || lang.isEmpty || lang == 'system')
        ? null
        : Locale(lang);
    // Thème enregistré (intégré ou personnalisé).
    await ThemeController.load();
    // Navigation au gamepad (désactivée par défaut).
    try {
      GamepadNav.enabled.value = await AppDatabase.instance.getSetting(
            'feature_gamepad_nav',
          ) ==
          'true';
    } catch (_) {
      GamepadNav.enabled.value = false;
    }
    // Nom affiché choisi pendant l'installation (script install.sh).
    try {
      final home = Platform.environment['HOME'] ?? '';
      final xdg = Platform.environment['XDG_DATA_HOME'];
      final shareDir = (xdg != null && xdg.isNotEmpty)
          ? xdg
          : p.join(home, '.local', 'share');
      final nameFile = File(p.join(shareDir, 'yalin', 'local_name'));
      if (await nameFile.exists()) {
        final name = (await nameFile.readAsString()).trim();
        if (name.isNotEmpty && name.length <= 64) {
          appName.value = name;
        }
      }
    } catch (_) {}
  }
}

/// Sélecteur de fichier/dossier natif, avec ses libellés dans la langue de
/// l'interface. Retourne null si annulé.
Future<String?> nativePick(BuildContext context, {required bool folder}) async {
  final l = AppLocalizations.of(context)!;
  try {
    return await _kWindowChannel.invokeMethod<String>(
      folder ? 'pickFolder' : 'pickFile',
      <String, String>{
        'title': folder ? l.pickFolderTitle : l.pickFileTitle,
        'accept': folder ? l.pickFolderAccept : l.pickFileAccept,
        'cancel': l.cancel,
      },
    );
  } catch (_) {
    return null;
  }
}

class YalinApp extends StatelessWidget {
  const YalinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appName,
      builder: (context, name, _) => ValueListenableBuilder<Locale?>(
        valueListenable: appLocale,
        builder: (context, locale, _) => ValueListenableBuilder<YalinTheme>(
          valueListenable: appTheme,
          builder: (context, theme, _) => MaterialApp(
            title: name,
            locale: locale,
            navigatorKey: appNavigatorKey,
            navigatorObservers: [soundNavigatorObserver],
            builder: (context, child) => GamepadNavListener(
              child: child ?? const SizedBox.shrink(),
            ),
            debugShowCheckedModeBanner: false,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('fr'),
              Locale('en'),
              Locale('it'),
              Locale('pt'),
              Locale('es'),
              Locale('tr'),
              Locale('ar'),
            ],
            theme: theme.toThemeData(),
            themeAnimationDuration: const Duration(milliseconds: 250),
            home: const LauncherScreen(),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Aide système : détection distro, terminaux, WineHQ, CrossOver
// ---------------------------------------------------------------------------
/// Familles de distributions supportées pour l'installation de
/// dépendances (chacune a son propre gestionnaire de paquets).
enum DistroFamily {
  fedora,
  debian,
  arch,
  solus,
  opensuse,
  mageia,
  alpine,
  voidLinux,
  gentoo,
  nixos,
  guix,
  unknown,
}

class SystemHelper {
  static bool? _isFlatpakCache;

  /// true si Yalın tourne dans un bac à sable Flatpak (présence de
  /// /.flatpak-info, mécanisme standard de détection).
  static bool isRunningInFlatpak() {
    _isFlatpakCache ??= File('/.flatpak-info').existsSync();
    return _isFlatpakCache!;
  }

  /// Exécute [executable] — si Yalın tourne en Flatpak, préfixe
  /// automatiquement avec `flatpak-spawn --host` pour s'exécuter sur le
  /// vrai système (indispensable : Yalın installe des paquets et lance
  /// d'autres applications du système, incompatible avec le bac à
  /// sable). Ne change rien en dehors de Flatpak (RPM/DEB/AppImage).
  static Future<ProcessResult> hostRun(String executable, List<String> args) {
    if (isRunningInFlatpak()) {
      return Process.run('flatpak-spawn', ['--host', executable, ...args]);
    }
    return Process.run(executable, args);
  }

  static Future<Process> hostStart(
    String executable,
    List<String> args, {
    String? workingDirectory,
    ProcessStartMode mode = ProcessStartMode.normal,
  }) {
    if (isRunningInFlatpak()) {
      return Process.start(
        'flatpak-spawn',
        [
          '--host',
          if (workingDirectory != null) '--directory=$workingDirectory',
          executable,
          ...args,
        ],
        mode: mode,
      );
    }
    return Process.start(
      executable,
      args,
      workingDirectory: workingDirectory,
      mode: mode,
    );
  }

  static Future<bool> commandExists(String cmd) async {
    try {
      // `command -v` (POSIX sh) fonctionne sur toutes les distributions,
      // y compris celles sans la commande `which` (Alpine, minimales).
      final result = await hostRun(
        'sh',
        ['-c', 'command -v "\$1" >/dev/null 2>&1', 'sh', cmd],
      );
      return result.exitCode == 0;
    } catch (_) {
      return false;
    }
  }

  static const Set<String> _windowsFilesystems = {
    'ntfs', 'ntfs3', 'exfat', 'vfat', 'msdos', 'fuseblk',
  };

  /// Type de système de fichiers de la partition contenant [path]
  /// (ex: "ext4", "btrfs", "ntfs3"), ou null si indéterminable.
  static Future<String?> filesystemTypeOf(String path) async {
    try {
      final result = await SystemHelper.hostRun('stat', ['-f', '-c', '%T', path]);
      if (result.exitCode != 0) return null;
      return (result.stdout as String).trim().toLowerCase();
    } catch (_) {
      return null;
    }
  }

  /// true si [path] est sur un système de fichiers Windows (NTFS/exFAT/
  /// FAT) — les permissions Unix (chmod +x, exécutables, préfixes Wine)
  /// n'y fonctionnent pas correctement.
  static Future<bool> isOnWindowsFilesystem(String path) async {
    final fsType = await filesystemTypeOf(path);
    if (fsType == null) return false; // indéterminé : on laisse passer
    return _windowsFilesystems.contains(fsType);
  }

  /// Lit /etc/os-release (ID, VERSION_ID, etc.) pour adapter les
  /// commandes d'installation à la distribution réelle.
  static Future<Map<String, String>> readOsRelease() async {
    final map = <String, String>{};
    final file = File('/etc/os-release');
    if (!await file.exists()) return map;
    for (final line in await file.readAsLines()) {
      final idx = line.indexOf('=');
      if (idx == -1) continue;
      map[line.substring(0, idx)] = line.substring(idx + 1).replaceAll('"', '');
    }
    return map;
  }

  /// Détecte la famille de distribution à partir de ID/ID_LIKE, puis du
  /// gestionnaire de paquets présent (pour les dérivés et distributions
  /// exotiques). Couvre Fedora/RHEL, Debian/Ubuntu, Arch, Solus,
  /// openSUSE, Mageia, Alpine, Void, Gentoo, NixOS et Guix ; au-delà,
  /// "unknown" — Yalın guide alors vers une installation manuelle.
  static Future<DistroFamily> detectDistroFamily() async {
    final osRelease = await readOsRelease();
    final combined =
        '${osRelease['ID'] ?? ''} ${osRelease['ID_LIKE'] ?? ''}'.toLowerCase();
    if (combined.contains('fedora') || combined.contains('rhel')) {
      return DistroFamily.fedora;
    }
    if (combined.contains('debian') || combined.contains('ubuntu')) {
      return DistroFamily.debian;
    }
    if (combined.contains('arch')) return DistroFamily.arch;
    if (combined.contains('solus')) return DistroFamily.solus;
    if (combined.contains('suse')) return DistroFamily.opensuse;
    if (combined.contains('mageia') ||
        combined.contains('mandriva') ||
        combined.contains('rosa')) {
      return DistroFamily.mageia;
    }
    if (combined.contains('alpine')) return DistroFamily.alpine;
    if (combined.contains('void')) return DistroFamily.voidLinux;
    if (combined.contains('gentoo')) return DistroFamily.gentoo;
    if (combined.contains('nixos')) return DistroFamily.nixos;
    if (combined.contains('guix')) return DistroFamily.guix;
    // Repli : gestionnaire de paquets détecté dans le PATH.
    if (await commandExists('apt-get')) return DistroFamily.debian;
    if (await commandExists('dnf')) return DistroFamily.fedora;
    if (await commandExists('pacman')) return DistroFamily.arch;
    if (await commandExists('zypper')) return DistroFamily.opensuse;
    if (await commandExists('eopkg')) return DistroFamily.solus;
    if (await commandExists('apk')) return DistroFamily.alpine;
    if (await commandExists('xbps-install')) return DistroFamily.voidLinux;
    if (await commandExists('emerge')) return DistroFamily.gentoo;
    if (await commandExists('nix-env')) return DistroFamily.nixos;
    if (await commandExists('urpmi')) return DistroFamily.mageia;
    if (await commandExists('guix')) return DistroFamily.guix;
    return DistroFamily.unknown;
  }

  /// true si une requête HEAD sur [url] répond 200 — sert à vérifier
  /// qu'un dépôt WineHQ existe réellement avant de lancer une
  /// installation (plutôt que de deviner et échouer en plein milieu).
  static Future<bool> urlExists(String url) async {
    final client = newHttpClient();
    try {
      final request = await client.headUrl(Uri.parse(url));
      final response = await request.close().timeout(_kHttpTimeout);
      return response.statusCode == 200;
    } catch (_) {
      return false;
    } finally {
      client.close();
    }
  }

  /// Liste les sous-dossiers d'un index Apache-style (ex: le répertoire
  /// dists/ de WineHQ) — sert à proposer une liste réelle de versions
  /// disponibles quand celle détectée n'existe pas encore.
  static Future<List<String>> listDirectoryEntries(String url) async {
    final client = newHttpClient();
    try {
      final request = await client.getUrl(Uri.parse(url));
      final response = await request.close().timeout(_kHttpTimeout);
      if (response.statusCode != 200) return [];
      final body = await response.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      final matches = RegExp(r'href="([a-zA-Z0-9_.]+)/"').allMatches(body);
      return matches.map((m) => m.group(1)!).toSet().toList();
    } catch (_) {
      return [];
    } finally {
      client.close();
    }
  }

  /// Cherche une installation de CrossOver déjà présente (achetée par
  /// l'utilisateur) : Yalın ne vérifie jamais l'achat lui-même, juste
  /// la présence du logiciel.
  static Future<String?> detectCrossOver() async {
    final home = Platform.environment['HOME'] ?? '';
    final candidates = [
      '/opt/cxoffice/bin/crossover',
      if (home.isNotEmpty)
        p.join(home, '.var', 'app', 'com.codeweavers.CrossOver'),
    ];
    for (final c in candidates) {
      if (await File(c).exists() || await Directory(c).exists()) return c;
    }
    return null;
  }

  static const List<String> _terminals = [
    'gnome-terminal', 'konsole', 'xfce4-terminal', 'mate-terminal',
    'lxterminal', 'qterminal', 'tilix', 'terminator', 'kitty',
    'alacritty', 'foot', 'wezterm', 'urxvt', 'x-terminal-emulator', 'xterm',
  ];

  /// Ouvre [url] dans le navigateur système par défaut (xdg-open, le
  /// mécanisme standard Linux — aucune dépendance externe nécessaire).
  static Future<void> openUrl(String url) async {
    try {
      await SystemHelper.hostRun('xdg-open', [url]);
    } catch (_) {
      // Best-effort : si xdg-open est absent, on ne peut rien faire de
      // plus fiable sans dépendance supplémentaire.
    }
  }

  static Future<String?> findTerminalEmulator() async {
    for (final t in _terminals) {
      if (await commandExists(t)) return t;
    }
    return null;
  }

  /// Ouvre un terminal VISIBLE qui exécute [scriptContent] : l'utilisateur
  /// voit chaque commande, tape lui-même son mot de passe sudo, et voit
  /// immédiatement toute erreur. Rien ne s'installe en silence.
  static Future<bool> runInVisibleTerminal(String scriptContent) async {
    final terminal = await findTerminalEmulator();
    if (terminal == null) return false;

    final tempDir = await getTemporaryDirectory();
    final scriptFile = File(p.join(
      tempDir.path,
      'yalin_install_${DateTime.now().millisecondsSinceEpoch}.sh',
    ));
    await scriptFile.writeAsString(
      '#!/bin/sh\nset -e\n$scriptContent\n'
      'echo\necho "--- Terminé. Appuyez sur Entrée pour fermer. ---"\nread\n',
    );
    await SystemHelper.hostRun('chmod', ['+x', scriptFile.path]);
    final shell = await SystemHelper.commandExists('bash') ? 'bash' : 'sh';

    switch (terminal) {
      case 'gnome-terminal':
      case 'mate-terminal':
      case 'tilix':
        await SystemHelper.hostStart(terminal, ['--', shell, scriptFile.path]);
        break;
      case 'konsole':
      case 'alacritty':
        await SystemHelper.hostStart(terminal, ['-e', shell, scriptFile.path]);
        break;
      case 'kitty':
      case 'foot':
        await SystemHelper.hostStart(terminal, [shell, scriptFile.path]);
        break;
      case 'wezterm':
        await SystemHelper.hostStart(terminal, ['start', '--', shell, scriptFile.path]);
        break;
      case 'terminator':
        await SystemHelper.hostStart(terminal, ['-x', shell, scriptFile.path]);
        break;
      default: // xfce4-terminal, lxterminal, qterminal, urxvt, xterm...
        await SystemHelper.hostStart(terminal, ['-e', '$shell "${scriptFile.path}"']);
    }
    return true;
  }
}

// ---------------------------------------------------------------------------
// Intégrations optionnelles par élément : entrée .desktop système et
// bundle exportable — activées au choix, item par item, depuis le
// dialogue de catégorisation.
// ---------------------------------------------------------------------------
class IntegrationHelper {
  /// Crée une entrée .desktop dans le menu applications de la distro
  /// (visible en dehors de Yalın, ex: menu Xfce/GNOME), pointant vers
  /// exactement la même commande que Yalın utiliserait.
  static Future<void> createDesktopEntry({
    required String name,
    required String exec,
    String? comment,
  }) async {
    try {
      final home = Platform.environment['HOME'] ?? '';
      if (home.isEmpty) return;
      final appsDir = Directory(p.join(home, '.local', 'share', 'applications'));
      await appsDir.create(recursive: true);

      final safeFileName = name
          .replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_')
          .toLowerCase();
      final file = File(p.join(appsDir.path, 'yalin-$safeFileName.desktop'));

      final lines = <String>[
        '[Desktop Entry]',
        'Type=Application',
        'Name=$name',
        "Exec=sh -c '$exec'",
        if (comment != null && comment.isNotEmpty) 'Comment=$comment',
        'Terminal=false',
        'Categories=Application;',
        'X-Created-By=Yalin',
      ];
      await file.writeAsString('${lines.join('\n')}\n');

      // Best-effort : rafraîchit le cache du menu, échoue silencieusement
      // si l'outil n'est pas présent (pas critique, le fichier suffit).
      try {
        await SystemHelper.hostRun('update-desktop-database', [appsDir.path]);
      } catch (_) {}
    } catch (_) {
      // Non bloquant : l'ajout à Yalın reste valide même si ceci échoue.
    }
  }

  /// Crée une archive exportable (.tar.gz) de [sourcePath] — fichier ou
  /// dossier — dans ~/Yalin-Bundles/, pour partage avec quelqu'un
  /// d'autre. Best-effort, ne bloque jamais le flux principal.
  static Future<String?> createBundle({
    required String sourcePath,
    required String name,
  }) async {
    try {
      final home = Platform.environment['HOME'] ?? '';
      if (home.isEmpty) return null;
      final bundlesDir = Directory(p.join(home, 'Yalin-Bundles'));
      await bundlesDir.create(recursive: true);

      final safeFileName = name.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
      final archivePath = p.join(bundlesDir.path, '$safeFileName.tar.gz');

      final sourceDir = p.dirname(sourcePath);
      final sourceBase = p.basename(sourcePath);
      final result = await SystemHelper.hostRun(
        'tar', ['-czf', archivePath, '-C', sourceDir, sourceBase],
      );
      return result.exitCode == 0 ? archivePath : null;
    } catch (_) {
      return null;
    }
  }
}

// ---------------------------------------------------------------------------
// Ruffle : mise à jour automatique en arrière-plan (téléchargement
// direct, copie privée isolée)
// ---------------------------------------------------------------------------
class RuffleUpdater {
  /// Copie privée gérée par Yalın — totalement isolée de tout runtime
  /// partagé (pas de Flatpak) : ne peut jamais affecter d'autres
  /// applications ni provoquer de fermeture inattendue.
  static Future<String> _installDir() async {
    final home = Platform.environment['HOME'] ?? '';
    return p.join(home, '.local', 'share', 'yalin', 'tools', 'ruffle');
  }

  static Future<String> managedBinaryPath() async =>
      p.join(await _installDir(), 'ruffle');

  static Future<String> _versionFilePath() async =>
      p.join(await _installDir(), '.version');

  static Future<bool> isManagedInstalled() async =>
      File(await managedBinaryPath()).existsSync();

  /// Vérifie la dernière nightly Linux sur le dépôt officiel GitHub et
  /// (ré)installe la copie privée si une nouvelle version est
  /// disponible. Échoue toujours silencieusement : une vérification en
  /// arrière-plan ne doit jamais interrompre l'utilisateur.
  static Future<void> checkAndUpdateInBackground({
    void Function(int received, int? total)? onProgress,
  }) async {
    try {
      final latestTag = await _fetchLatestNightlyTag();
      if (latestTag == null) return;

      final versionFile = File(await _versionFilePath());
      final currentTag =
          await versionFile.exists() ? await versionFile.readAsString() : '';
      if (currentTag.trim() == latestTag) return; // déjà à jour

      await _downloadAndInstall(latestTag, onProgress: onProgress);
    } catch (_) {
      // Échec silencieux (réseau absent, GitHub indisponible, etc.).
    }
  }

  /// Liste les releases (inclut les pre-releases : les nightlies de
  /// Ruffle sont marquées comme telles, donc /releases/latest ne les
  /// verrait pas) et retourne le tag "nightly-*" le plus récent.
  static Future<String?> _fetchLatestNightlyTag() async {
    final client = newHttpClient();
    try {
      final request = await client.getUrl(Uri.parse(
        'https://api.github.com/repos/ruffle-rs/ruffle/releases',
      ));
      request.headers.set('User-Agent', 'Yalin-App');
      final response = await request.close().timeout(_kHttpTimeout);
      if (response.statusCode != 200) return null;
      final body = await response.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      final List<dynamic> releases = jsonDecode(body) as List<dynamic>;
      for (final r in releases) {
        final tag = (r as Map<String, dynamic>)['tag_name'] as String?;
        if (tag != null && tag.startsWith('nightly-')) return tag;
      }
      return null;
    } finally {
      client.close();
    }
  }

  static Future<void> _downloadAndInstall(
    String tag, {
    void Function(int received, int? total)? onProgress,
  }) async {
    // Tag : "nightly-2026-08-18" -> fichier : "..._2026_08_18-linux-x86_64...".
    final datePart = tag.replaceFirst('nightly-', '').replaceAll('-', '_');
    final url = 'https://github.com/ruffle-rs/ruffle/releases/download/'
        '$tag/ruffle-nightly-$datePart-linux-x86_64.tar.gz';

    final installDirPath = await _installDir();
    final installDir = Directory(installDirPath);
    await installDir.create(recursive: true);
    final archivePath = p.join(installDirPath, 'ruffle.tar.gz');

    final client = newHttpClient();
    try {
      final request = await client.getUrl(Uri.parse(url));
      request.headers.set('User-Agent', 'Yalin-App');
      final response = await request.close().timeout(_kHttpTimeout);
      if (response.statusCode != 200) {
        await response.drain<void>();
        return;
      }
      final total = response.contentLength > 0 ? response.contentLength : null;
      final sink = File(archivePath).openWrite();
      var received = 0;
      var lastTick = 0;
      try {
        await for (final chunk
            in response.timeout(const Duration(seconds: 30))) {
          sink.add(chunk);
          received += chunk.length;
          final now = DateTime.now().millisecondsSinceEpoch;
          if (now - lastTick > 100) {
            lastTick = now;
            onProgress?.call(received, total);
          }
        }
      } finally {
        await sink.close();
      }
      onProgress?.call(received, total ?? received);
    } finally {
      client.close();
    }

    await SystemHelper.hostRun('tar', ['-xzf', archivePath, '-C', installDirPath]);
    await File(archivePath).delete();
    await SystemHelper.hostRun('chmod', ['+x', await managedBinaryPath()]);
    await File(await _versionFilePath()).writeAsString(tag);
  }
}

// ---------------------------------------------------------------------------
// Intégration Wine/WineHQ/CrossOver/WineZGUI — multi-distributions
// ---------------------------------------------------------------------------
enum WineVariant { stable, staging, devel, crossover, winezgui }

/// Résultat de la résolution d'un dépôt WineHQ : la cible à utiliser
/// (version Fedora ou codename Debian/Ubuntu) réellement vérifiée
/// existante côté serveur, avec repli si besoin.
class WineRepoResolution {
  final String repoPath; // "fedora", "ubuntu" ou "debian"
  final String target; // version ou codename à utiliser
  final bool isFallback;
  final List<String> availableAlternatives;
  const WineRepoResolution(
    this.repoPath,
    this.target,
    this.isFallback,
    this.availableAlternatives,
  );
}

class WineHelper {
  static Future<bool> isWineInstalled() => SystemHelper.commandExists('wine');

  /// Vérifie que le dépôt WineHQ existe RÉELLEMENT (requête HTTP) pour
  /// la distribution détectée, avant de lancer quoi que ce soit. Ne
  /// s'applique qu'à Fedora/RHEL et Debian/Ubuntu (seules familles où
  /// WineHQ fournit un dépôt séparé) — les autres utilisent leur
  /// paquet natif directement (voir buildInstallScript).
  static Future<WineRepoResolution?> resolveWineHqTarget(
    DistroFamily family,
    Map<String, String> osRelease,
  ) async {
    if (family == DistroFamily.fedora) {
      final versionId = osRelease['VERSION_ID'] ?? '';
      if (versionId.isEmpty) return null;
      final url =
          'https://dl.winehq.org/wine-builds/fedora/$versionId/winehq.repo';
      if (await SystemHelper.urlExists(url)) {
        return WineRepoResolution('fedora', versionId, false, []);
      }
      final available = await SystemHelper.listDirectoryEntries(
        'https://dl.winehq.org/wine-builds/fedora/',
      );
      final numeric = available.where((e) => int.tryParse(e) != null).toList()
        ..sort((a, b) => int.parse(b).compareTo(int.parse(a)));
      if (numeric.isEmpty) return null;
      return WineRepoResolution('fedora', numeric.first, true, numeric);
    }

    if (family == DistroFamily.debian) {
      final isUbuntu = (osRelease['ID'] ?? '').toLowerCase() == 'ubuntu';
      final repoPath = isUbuntu ? 'ubuntu' : 'debian';
      final codename = (osRelease['UBUNTU_CODENAME'] ?? '').isNotEmpty
          ? osRelease['UBUNTU_CODENAME']!
          : (osRelease['VERSION_CODENAME'] ?? '');
      if (codename.isEmpty) return null;
      final url = 'https://dl.winehq.org/wine-builds/$repoPath/dists/'
          '$codename/winehq-$codename.sources';
      if (await SystemHelper.urlExists(url)) {
        return WineRepoResolution(repoPath, codename, false, []);
      }
      final available = await SystemHelper.listDirectoryEntries(
        'https://dl.winehq.org/wine-builds/$repoPath/dists/',
      );
      if (available.isEmpty) return null;
      return WineRepoResolution(repoPath, available.first, true, available);
    }

    return null; // Arch/Solus/openSUSE/unknown : pas de dépôt séparé.
  }

  /// Construit le script d'installation adapté à la distribution
  /// détectée. [resolution] est requis pour staging/devel sur
  /// Fedora/Debian/Ubuntu (résultat de resolveWineHqTarget) ; ignoré
  /// pour stable et pour les autres familles (paquet natif direct).
  static String buildInstallScript(
    WineVariant variant,
    DistroFamily family,
    WineRepoResolution? resolution,
  ) {
    switch (family) {
      case DistroFamily.fedora:
        if (variant == WineVariant.stable || resolution == null) {
          return 'echo ">>> Installation de Wine (dépôts Fedora officiels)"\n'
              'sudo dnf install -y wine';
        }
        final pkg = variant == WineVariant.staging
            ? 'winehq-staging'
            : 'winehq-devel';
        return 'echo ">>> Ajout du dépôt WineHQ (Fedora ${resolution.target})"\n'
            'sudo dnf install -y dnf-plugins-core\n'
            'sudo rpm --import https://dl.winehq.org/wine-builds/winehq.key\n'
            'sudo dnf config-manager addrepo --from-repofile='
            'https://dl.winehq.org/wine-builds/fedora/${resolution.target}/winehq.repo\n'
            'sudo dnf install -y $pkg';

      case DistroFamily.debian:
        if (variant == WineVariant.stable || resolution == null) {
          return 'echo ">>> Installation de Wine (dépôts natifs)"\n'
              'sudo apt update\n'
              'sudo apt install -y wine';
        }
        final pkg = variant == WineVariant.staging
            ? 'winehq-staging'
            : 'winehq-devel';
        return 'echo ">>> Ajout du dépôt WineHQ (${resolution.repoPath} '
            '${resolution.target})"\n'
            'sudo dpkg --add-architecture i386\n'
            'sudo mkdir -pm755 /etc/apt/keyrings\n'
            'wget -O - https://dl.winehq.org/wine-builds/winehq.key | '
            'sudo gpg --dearmor -o /etc/apt/keyrings/winehq-archive.key -\n'
            'sudo wget -NP /etc/apt/sources.list.d/ https://dl.winehq.org/'
            'wine-builds/${resolution.repoPath}/dists/${resolution.target}/'
            'winehq-${resolution.target}.sources\n'
            'sudo apt update\n'
            'sudo apt install -y --install-recommends $pkg';

      case DistroFamily.arch:
        return 'echo ">>> Installation de Wine (dépôts Arch officiels)"\n'
            'sudo pacman -Sy --noconfirm wine winetricks';

      case DistroFamily.solus:
        return 'echo ">>> Installation de Wine (dépôts Solus officiels)"\n'
            'sudo eopkg install -y wine winetricks';

      case DistroFamily.opensuse:
        return 'echo ">>> Installation de Wine (dépôts openSUSE officiels)"\n'
            'sudo zypper install -y wine winetricks';

      case DistroFamily.mageia:
        return 'echo ">>> Installation de Wine (dépôts Mageia officiels)"\n'
            'sudo dnf install -y wine winetricks';

      case DistroFamily.alpine:
        return 'echo ">>> Installation de Wine (dépôts Alpine)"\n'
            'sudo apk add wine winetricks';

      case DistroFamily.voidLinux:
        return 'echo ">>> Installation de Wine (dépôts Void Linux)"\n'
            'sudo xbps-install -Sy wine winetricks';

      case DistroFamily.gentoo:
        return 'echo ">>> Installation de Wine (Portage)"\n'
            'sudo emerge --ask=n app-emulation/wine-vanilla '
            'app-emulation/winetricks';

      case DistroFamily.nixos:
        return 'echo ">>> Installation de Wine (NixOS)"\n'
            'nix-env -iA nixos.wine nixos.winetricks';

      case DistroFamily.guix:
        return 'echo ">>> Installation de Wine (Guix)"\n'
            'guix install wine winetricks';

      case DistroFamily.unknown:
        return 'echo "Distribution non reconnue automatiquement par Yalın."\n'
            'echo "Installe Wine via le gestionnaire de paquets de ta '
            'distribution, ou consulte :"\n'
            'echo "https://gitlab.winehq.org/wine/wine/-/wikis/Download"';
    }
  }

  /// Quel paquet Wine est installé — vérifié selon le gestionnaire de
  /// paquets réel de la distribution (rpm/dpkg/pacman).
  static Future<String?> installedPackageName(DistroFamily family) async {
    const candidates = ['winehq-staging', 'winehq-devel', 'winehq-stable', 'wine'];
    for (final pkg in candidates) {
      try {
        ProcessResult result;
        switch (family) {
          case DistroFamily.fedora:
            result = await SystemHelper.hostRun('rpm', ['-q', pkg]);
            break;
          case DistroFamily.debian:
            result = await SystemHelper.hostRun('dpkg', ['-s', pkg]);
            break;
          case DistroFamily.arch:
            result = await SystemHelper.hostRun('pacman', ['-Q', pkg]);
            break;
          case DistroFamily.opensuse:
          case DistroFamily.mageia:
            result = await SystemHelper.hostRun('rpm', ['-q', pkg]);
            break;
          case DistroFamily.alpine:
            result = await SystemHelper.hostRun('apk', ['info', '-e', pkg]);
            break;
          case DistroFamily.solus:
            final r = await SystemHelper.hostRun(
              'eopkg', ['list-installed'],
            );
            result = r.exitCode == 0 && (r.stdout as String).contains(pkg)
                ? r
                : ProcessResult(0, -1, '', '');
            break;
          default:
            continue;
        }
        if (result.exitCode == 0) return pkg;
      } catch (_) {
        // Paquet suivant.
      }
    }
    return null;
  }

  /// Vérifie silencieusement si une mise à jour Wine est disponible.
  /// Ne l'installe JAMAIS automatiquement (nécessite sudo) — retourne
  /// juste le nom du paquet, ou null. Seuls Fedora/Debian/Arch sont
  /// couverts (dnf/apt/pacman ont un "check-update" simple à utiliser).
  static Future<String?> checkForUpdate(DistroFamily family) async {
    final pkg = await installedPackageName(family);
    if (pkg == null) return null;
    try {
      switch (family) {
        case DistroFamily.fedora:
          final r = await SystemHelper.hostRun('dnf', ['check-update', pkg]);
          return r.exitCode == 100 ? pkg : null;
        case DistroFamily.debian:
          await SystemHelper.hostRun('apt', ['update']);
          final r = await SystemHelper.hostRun(
            'apt-get', ['--just-print', 'upgrade'],
          );
          final out = (r.stdout as String);
          return out.contains(pkg) ? pkg : null;
        case DistroFamily.mageia:
          final r = await SystemHelper.hostRun('dnf', ['check-update', pkg]);
          return r.exitCode == 100 ? pkg : null;
        case DistroFamily.arch:
          final r = await SystemHelper.hostRun('pacman', ['-Qu', pkg]);
          return r.exitCode == 0 && (r.stdout as String).trim().isNotEmpty
              ? pkg
              : null;
        case DistroFamily.opensuse:
          final r = await SystemHelper.hostRun(
            'zypper', ['--non-interactive', 'list-updates'],
          );
          return r.exitCode == 0 && (r.stdout as String).contains(pkg)
              ? pkg
              : null;
        case DistroFamily.alpine:
          final r = await SystemHelper.hostRun(
            'apk', ['version', '-l', '<'],
          );
          return r.exitCode == 0 && (r.stdout as String).contains(pkg)
              ? pkg
              : null;
        default:
          return null;
      }
    } catch (_) {
      return null;
    }
  }
}

// ---------------------------------------------------------------------------
// WineZGUI : gestion de préfixes Wine séparés par jeu/appli, avec
// intégration bureau. Installation depuis les sources (PAS Flatpak,
// pour éviter tout partage de runtime avec d'autres applications).
// https://github.com/fastrizwaan/WineZGUI
// ---------------------------------------------------------------------------
class WineZguiHelper {
  static const String _repoUrl = 'https://github.com/fastrizwaan/WineZGUI.git';

  static Future<bool> isInstalled() => SystemHelper.commandExists('winezgui');

  /// Script d'installation DEPUIS LES SOURCES (pas Flatpak) : clone,
  /// puis `setup --install` en système, comme documenté dans le README
  /// officiel. Les dépendances (wine, winetricks, zenity, etc.) sont
  /// installées séparément au préalable via buildInstallScript de Wine
  /// + les paquets spécifiques listés ci-dessous par distribution.
  static String buildInstallScript(DistroFamily family) {
    final depsCmd = switch (family) {
      DistroFamily.fedora => 'sudo dnf install -y zenity winetricks '
          'perl-Image-ExifTool icoutils wget zstd',
      DistroFamily.debian => 'sudo apt install -y zenity winetricks '
          'libimage-exiftool-perl icoutils wget zstd',
      DistroFamily.arch => 'sudo pacman -Sy --noconfirm zenity winetricks '
          'perl-image-exiftool icoutils wget zstd',
      DistroFamily.solus => 'sudo eopkg install -y zenity winetricks '
          'perl-image-exiftool icoutils wget zstd',
      DistroFamily.opensuse => 'sudo zypper install -y zenity winetricks '
          'perl-Image-ExifTool icoutils wget zstd',
      DistroFamily.mageia => 'sudo dnf install -y zenity winetricks '
          'perl-Image-ExifTool icoutils wget zstd',
      DistroFamily.alpine => 'sudo apk add zenity winetricks exiftool '
          'icoutils wget zstd',
      DistroFamily.voidLinux => 'sudo xbps-install -Sy zenity winetricks '
          'perl-Image-ExifTool icoutils wget zstd',
      DistroFamily.gentoo => 'sudo emerge --ask=n net-misc/zenity '
          'app-emulation/winetricks dev-perl/Image-ExifTool dev-util/icoutils '
          'net-misc/wget app-arch/zstd',
      DistroFamily.nixos => 'nix-env -iA nixos.zenity nixos.winetricks '
          'nixos.exiftool nixos.icoutils nixos.wget nixos.zstd',
      DistroFamily.guix => 'guix install zenity winetricks exiftool icoutils '
          'wget zstd',
      _ => 'echo "Installe manuellement : zenity, winetricks, '
          'exiftool, icoutils, wget, zstd"',
    };
    return 'echo ">>> Dépendances WineZGUI"\n'
        '$depsCmd\n'
        'echo ">>> Téléchargement de WineZGUI (dépôt officiel GitHub, '
        'installation système, sans Flatpak)"\n'
        'cd /tmp && rm -rf WineZGUI\n'
        'git clone --depth 1 $_repoUrl\n'
        'cd WineZGUI\n'
        'sudo ./setup --install';
  }

  static const String flatpakId = 'io.github.fastrizwaan.WineZGUI';

  static Future<bool> isInstalledViaFlatpak() async {
    if (!await SystemHelper.commandExists('flatpak')) return false;
    try {
      final result = await SystemHelper.hostRun('flatpak', ['info', flatpakId]);
      return result.exitCode == 0;
    } catch (_) {
      return false;
    }
  }

  static String buildFlatpakInstallScript() =>
      'echo ">>> Installation de WineZGUI via Flatpak/Flathub"\n'
      'flatpak install -y flathub $flatpakId';
}

// ---------------------------------------------------------------------------
// Intégration Lutris : Yalın délègue l'installation réelle à Lutris
// lui-même (son moteur de scripts YAML est trop complexe/spécifique
// pour être réimplémenté ici de façon fiable) — Yalın se contente de
// l'installer si besoin, chercher un jeu via l'API publique, et
// déléguer via `lutris lutris:<slug>` (installe si absent, lance sinon
// — géré nativement par Lutris).
// ---------------------------------------------------------------------------
/// Version (installateur) proposée par Lutris pour un jeu.
class LutrisInstaller {
  final String name;
  final String slug;
  final String store;
  final String runner;
  const LutrisInstaller({
    required this.name,
    required this.slug,
    required this.store,
    required this.runner,
  });
}

/// Magasin lisible correspondant à un service fournisseur Lutris.
/// Retourne null pour les services qui ne sont pas des magasins (IGDB).
String? lutrisStoreLabel(String service) {
  switch (service.trim().toLowerCase()) {
    case 'steam':
      return 'Steam';
    case 'gog':
      return 'GOG';
    case 'epic':
    case 'epicgames':
    case 'epic-games':
    case 'epic_games':
    case 'egs':
      return 'Epic Games';
    case 'ea':
    case 'origin':
    case 'eagames':
    case 'ea_games':
      return 'EA';
    case 'humble':
    case 'humblebundle':
    case 'humble-bundle':
      return 'Humble Bundle';
    case 'ubisoft':
    case 'uplay':
      return 'Ubisoft';
    case 'battlenet':
    case 'battle-net':
    case 'blizzard':
      return 'Battle.net';
    case 'xbox':
    case 'microsoft':
      return 'Xbox';
    case 'itch':
    case 'itchio':
    case 'itch.io':
      return 'itch.io';
    case 'amazon':
      return 'Amazon Games';
    case 'gmg':
      return 'Green Man Gaming';
    case 'gamesplanet':
      return 'GamesPlanet';
    case 'zoomplatform':
      return 'Zoom Platform';
    case 'rockstar':
    case 'rockstargames':
      return 'Rockstar Games';
    case 'igdb':
      return null;
    default:
      return null;
  }
}

/// Magasin d'un installateur Lutris, déduit de sa version, de son slug ou
/// de son runner (les champs steamid/gogid du jeu ne distinguent pas les
/// versions entre elles).
String lutrisInstallerStore(String version, String slug, String runner) {
  final hay = '${version.toLowerCase()} ${slug.toLowerCase()}';
  final run = runner.trim().toLowerCase();
  if (hay.contains('gog') || hay.contains('galaxy')) return 'GOG';
  if (hay.contains('steam') || run == 'steam') return 'Steam';
  if (hay.contains('epic')) return 'Epic Games';
  if (hay.contains('ea app') ||
      hay.contains('origin') ||
      RegExp(r'(^|[^a-z])ea([^a-z]|$)').hasMatch(hay)) {
    return 'EA';
  }
  if (hay.contains('humble')) return 'Humble Bundle';
  if (hay.contains('ubisoft') || hay.contains('uplay')) return 'Ubisoft';
  if (hay.contains('battle.net') ||
      hay.contains('battlenet') ||
      hay.contains('blizzard')) {
    return 'Battle.net';
  }
  if (hay.contains('xbox')) return 'Xbox';
  if (hay.contains('itch.io') ||
      RegExp(r'(^|[^a-z])itch([^a-z]|$)').hasMatch(hay)) {
    return 'itch.io';
  }
  if (hay.contains('amazon')) return 'Amazon Games';
  if (hay.contains('gmg') || hay.contains('green man')) {
    return 'Green Man Gaming';
  }
  if (hay.contains('gamesplanet')) return 'GamesPlanet';
  if (hay.contains('zoom')) return 'Zoom Platform';
  if (hay.contains('rockstar')) return 'Rockstar Games';
  if (hay.contains('retail') || hay.contains('disc') || hay.contains('dvd')) {
    return 'Retail';
  }
  final v = version.trim();
  return v.isEmpty ? 'Lutris' : v;
}

class LutrisGame {
  final String name;
  final String slug;
  final List<String> stores;
  final String? installerSlug;
  final String? store;
  const LutrisGame(
    this.name,
    this.slug, {
    this.stores = const [],
    this.installerSlug,
    this.store,
  });

  /// Identifiant passé à Lutris : l'installateur choisi, sinon le jeu.
  String get execSlug => installerSlug ?? slug;
}

// ---------------------------------------------------------------------------
// RAWG : suggestion automatique de genre pour les jeux (optionnelle,
// nécessite une clé API réglée dans Paramètres). Échoue TOUJOURS en
// silence côté appelant — voir RawgLookupResult.
// ---------------------------------------------------------------------------
class RawgLookupResult {
  final List<String>? genres; // null si échec
  final bool keyWasConfigured; // pour savoir si ça vaut le coup d'avertir
  final String? imageUrl; // background_image RAWG (bannière), si trouvée
  const RawgLookupResult(this.genres, this.keyWasConfigured, [this.imageUrl]);
}

class RawgHelper {
  static const String apiDocsUrl = 'https://rawg.io/apidocs';
  // Conditions RAWG (offre gratuite, projets non commerciaux) : citer
  // RAWG avec un lien actif partout où ses données/images s'affichent.
  static const String siteUrl = 'https://rawg.io';

  static Future<RawgLookupResult> suggestGenres(
    String gameName,
    String? apiKey,
  ) async {
    final key = apiKey?.trim() ?? '';
    if (key.isEmpty) return const RawgLookupResult(null, false);

    final client = newHttpClient();
    try {
      final uri = Uri.parse(
        'https://api.rawg.io/api/games?key=${Uri.encodeComponent(key)}'
        '&search=${Uri.encodeComponent(gameName)}&page_size=1',
      );
      final request = await client.getUrl(uri);
      final response = await request.close().timeout(_kHttpTimeout);
      if (response.statusCode != 200) {
        return const RawgLookupResult(null, true);
      }
      final body = await response.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final results = decoded['results'] as List<dynamic>?;
      if (results == null || results.isEmpty) {
        return const RawgLookupResult(null, true);
      }
      final first = results.first as Map<String, dynamic>;
      final image = first['background_image'] as String?;
      final genres = first['genres'] as List<dynamic>?;
      final names = (genres ?? const [])
          .map((g) => (g as Map<String, dynamic>)['name'] as String?)
          .whereType<String>()
          .toList();
      return RawgLookupResult(names.isEmpty ? null : names, true, image);
    } catch (_) {
      // Panne réseau, format de réponse changé, etc. : échec silencieux
      // pour l'appelant, mais on signale que la clé était bien réglée
      // (pour proposer le lien de vérification).
      return const RawgLookupResult(null, true);
    } finally {
      client.close();
    }
  }
}

// ---------------------------------------------------------------------------
// Bannières : images locales (choisies à la main ou téléchargées depuis
// RAWG), copiées dans le dossier de données de Yalın pour rester valides
// même si le fichier d'origine est déplacé ou supprimé.
// ---------------------------------------------------------------------------
class BannerHelper {
  static Future<Directory> _dir() async {
    final home = Platform.environment['HOME'] ?? '';
    final d = Directory(p.join(home, '.local', 'share', 'yalin', 'banners'));
    await d.create(recursive: true);
    return d;
  }

  static String _safe(String name) =>
      name.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');

  /// Copie [sourcePath] dans le dossier des bannières et retourne la copie.
  static Future<String?> importFile(String sourcePath, String name) async {
    try {
      final dir = await _dir();
      final ext = p.extension(sourcePath).toLowerCase();
      final dest = p.join(
        dir.path,
        '${_safe(name)}-${DateTime.now().millisecondsSinceEpoch}$ext',
      );
      await File(sourcePath).copy(dest);
      return dest;
    } catch (_) {
      return null;
    }
  }

  /// Télécharge l'image [url] et retourne son chemin local.
  static Future<String?> download(String url, String name) async {
    final client = newHttpClient();
    try {
      final request = await client.getUrl(Uri.parse(url));
      final response = await request.close().timeout(_kHttpTimeout);
      if (response.statusCode != 200) return null;
      final dir = await _dir();
      final ext = p.extension(Uri.parse(url).path).toLowerCase();
      final dest = p.join(
        dir.path,
        '${_safe(name)}-${DateTime.now().millisecondsSinceEpoch}'
        '${ext.isEmpty ? '.jpg' : ext}',
      );
      await response.timeout(const Duration(seconds: 30)).pipe(File(dest).openWrite());
      return dest;
    } catch (_) {
      return null;
    } finally {
      client.close();
    }
  }

  /// Bannière automatique : cherche le jeu sur RAWG et télécharge son
  /// image. Retourne null si pas de clé, pas de résultat ou panne.
  static Future<String?> fromRawg(String name, String? apiKey) async {
    final r = await RawgHelper.suggestGenres(name, apiKey);
    final url = r.imageUrl;
    if (url == null || url.isEmpty) return null;
    return download(url, name);
  }

  static String _normalizeName(String s) => s
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .trim();

  /// Bannière via la boutique Steam publique : aucune clé et aucun compte.
  /// Cherche le nom, puis télécharge l'image d'en-tête du jeu.
  static Future<String?> fromSteam(String name) async {
    final query = name.trim();
    if (query.isEmpty) return null;
    final client = newHttpClient();
    try {
      final uri = Uri.parse(
        'https://store.steampowered.com/api/storesearch/'
        '?term=${Uri.encodeQueryComponent(query)}&l=english&cc=US',
      );
      final request = await client.getUrl(uri);
      request.headers.set('User-Agent', 'Yalin-App');
      final response = await request.close().timeout(_kHttpTimeout);
      if (response.statusCode != 200) {
        await response.drain<void>();
        return null;
      }
      final body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(_kHttpTimeout);
      final decoded = jsonDecode(body);
      final rawItems = decoded is Map ? decoded['items'] : null;
      if (rawItems is! List || rawItems.isEmpty) return null;

      final wanted = _normalizeName(query);
      Map<dynamic, dynamic>? best;
      var bestScore = -1;
      for (final item in rawItems) {
        if (item is! Map) continue;
        if (item['type'] != 'app') continue;
        final id = item['id'];
        final title = item['name'] as String? ?? '';
        if (id == null || title.isEmpty) continue;
        final cand = _normalizeName(title);
        final score = cand == wanted
            ? 100
            : (cand.contains(wanted) || wanted.contains(cand))
                ? 60
                : 10;
        if (score > bestScore) {
          bestScore = score;
          best = item;
        }
      }
      if (best == null) return null;
      final id = best['id'];
      final base =
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/$id';
      return await download('$base/header.jpg', name) ??
          await download('$base/capsule_616x353.jpg', name);
    } catch (_) {
      return null;
    } finally {
      client.close();
    }
  }

  /// Bannière automatique : Steam (sans clé) d'abord, puis RAWG si une clé
  /// est réglée.
  static Future<String?> auto(String name, String? rawgKey) async {
    final steam = await fromSteam(name);
    if (steam != null) return steam;
    if (rawgKey != null && rawgKey.trim().isNotEmpty) {
      return fromRawg(name, rawgKey);
    }
    return null;
  }

  static const Set<String> imageExts = {
    '.png',
    '.jpg',
    '.jpeg',
    '.webp',
    '.bmp',
    '.gif',
  };

  static bool isImagePath(String path) =>
      imageExts.contains(p.extension(path).toLowerCase());

  /// Images trouvées dans le dossier du jeu (ou le dossier donné), les
  /// plus pertinentes pour une bannière en premier.
  static Future<List<String>> imagesNear(String pathOrDir) async {
    if (pathOrDir.isEmpty) return const [];
    try {
      final dirPath = FileSystemEntity.isDirectorySync(pathOrDir)
          ? pathOrDir
          : p.dirname(pathOrDir);
      final dir = Directory(dirPath);
      if (!await dir.exists()) return const [];
      final found = <String>[];
      var scanned = 0;
      await for (final e
          in dir.list(recursive: true, followLinks: false)) {
        if (++scanned > 4000) break;
        if (e is! File) continue;
        final rel = p.relative(e.path, from: dirPath);
        final segs = rel.split(p.separator);
        if (segs.any((s) => s.startsWith('.'))) continue;
        if (segs.length > 3) continue;
        if (!isImagePath(e.path)) continue;
        found.add(e.path);
        if (found.length >= 60) break;
      }

      int score(String f) {
        final n = p.basename(f).toLowerCase();
        var s = 0;
        if (n.contains('banner')) s += 100;
        if (n.contains('cover') ||
            n.contains('boxart') ||
            n.contains('box_art') ||
            n.contains('box-art') ||
            n.contains('poster') ||
            n.contains('front')) {
          s += 80;
        }
        if (n.contains('logo') || n.contains('title')) s += 60;
        if (n.contains('splash') ||
            n.contains('loading') ||
            n.contains('background') ||
            n.contains('wallpaper')) {
          s += 40;
        }
        if (n.contains('screenshot') || n.contains('screen')) s += 10;
        return s;
      }

      final sizes = <String, int>{};
      for (final f in found) {
        try {
          sizes[f] = await File(f).length();
        } catch (_) {
          sizes[f] = 0;
        }
      }
      found.sort((a, b) {
        final sa = score(a);
        final sb = score(b);
        if (sa != sb) return sb.compareTo(sa);
        final la = sizes[a] ?? 0;
        final lb = sizes[b] ?? 0;
        if (la != lb) return lb.compareTo(la);
        return a.compareTo(b);
      });
      return found;
    } catch (_) {
      return const [];
    }
  }

  /// Importe comme bannière la première image trouvée dans le dossier.
  static Future<String?> fromNearby(String path, String name) async {
    final imgs = await imagesNear(path);
    if (imgs.isEmpty) return null;
    return importFile(imgs.first, name);
  }
}

// ---------------------------------------------------------------------------
// Jeux MS-DOS via DOSBox (Staging de préférence, sinon DOSBox classique ou
// DOSBox-X si déjà installés).
// ---------------------------------------------------------------------------
enum ExeKind { windows, dos, win16 }

class DosHelper {
  static const List<String> _binaries = ['dosbox-staging', 'dosbox', 'dosbox-x'];

  /// Premier DOSBox trouvé sur le système, ou null.
  static Future<String?> findDosbox() async {
    for (final b in _binaries) {
      if (await SystemHelper.commandExists(b)) return b;
    }
    return null;
  }

  static String buildInstallScript(DistroFamily family) {
    switch (family) {
      case DistroFamily.fedora:
        return 'echo ">>> Installation de DOSBox Staging (dépôts Fedora officiels)"\n'
            'sudo dnf install -y dosbox-staging';
      case DistroFamily.debian:
        return 'echo ">>> Installation de DOSBox (dépôts officiels)"\n'
            'sudo apt update\n'
            'sudo apt install -y dosbox';
      case DistroFamily.arch:
        return 'echo ">>> Installation de DOSBox (dépôts Arch officiels)"\n'
            'sudo pacman -Sy --noconfirm dosbox';
      case DistroFamily.solus:
        return 'echo ">>> Installation de DOSBox (dépôts Solus officiels)"\n'
            'sudo eopkg install -y dosbox';
      case DistroFamily.opensuse:
        return 'echo ">>> Installation de DOSBox (dépôts openSUSE officiels)"\n'
            'sudo zypper install -y dosbox';
      case DistroFamily.mageia:
        return 'echo ">>> Installation de DOSBox (dépôts Mageia officiels)"\n'
            'sudo dnf install -y dosbox';
      case DistroFamily.alpine:
        return 'echo ">>> Installation de DOSBox (dépôts Alpine)"\n'
            'sudo apk add dosbox';
      case DistroFamily.voidLinux:
        return 'echo ">>> Installation de DOSBox (dépôts Void Linux)"\n'
            'sudo xbps-install -Sy dosbox';
      case DistroFamily.gentoo:
        return 'echo ">>> Installation de DOSBox (Portage)"\n'
            'sudo emerge --ask=n games-emulation/dosbox';
      case DistroFamily.nixos:
        return 'echo ">>> Installation de DOSBox (NixOS)"\n'
            'nix-env -iA nixos.dosbox';
      case DistroFamily.guix:
        return 'echo ">>> Installation de DOSBox (Guix)"\n'
            'guix install dosbox';
      case DistroFamily.unknown:
        return 'echo "Distribution non reconnue. Installe DOSBox (ou DOSBox '
            'Staging) via ton gestionnaire de paquets."';
    }
  }

  /// Distingue un .exe DOS d'un .exe Windows en lisant son en-tête :
  /// "MZ" seul (ou extendeur DOS LE/LX) = DOS ; "PE" = Windows 32/64 bits ;
  /// "NE" = Windows 3.x 16 bits (laissé à Wine comme avant).
  static Future<ExeKind> classifyExe(String path) async {
    RandomAccessFile? raf;
    try {
      raf = await File(path).open();
      final len = await raf.length();
      final head = await raf.read(64);
      if (head.length < 64 || head[0] != 0x4D || head[1] != 0x5A) {
        return ExeKind.windows; // pas un exécutable MZ : on laisse Wine décider
      }
      final peOffset = head[0x3C] |
          (head[0x3D] << 8) |
          (head[0x3E] << 16) |
          (head[0x3F] << 24);
      if (peOffset < 64 || peOffset + 4 > len) return ExeKind.dos;
      await raf.setPosition(peOffset);
      final sig = await raf.read(4);
      if (sig.length < 2) return ExeKind.dos;
      if (sig[0] == 0x50 && sig[1] == 0x45) return ExeKind.windows; // PE
      if (sig[0] == 0x4E && sig[1] == 0x45) return ExeKind.win16; // NE
      return ExeKind.dos; // LE/LX (extendeurs DOS) ou inconnu
    } catch (_) {
      return ExeKind.windows;
    } finally {
      await raf?.close();
    }
  }

  /// Valeur de "cycles" DOSBox pour un préréglage de vitesse.
  static String cyclesFor(String speed) => switch (speed) {
        'slow' => 'fixed 3000', // ≈ 286
        'normal' => 'fixed 12000', // ≈ 386
        'fast' => 'fixed 30000', // ≈ 486
        'max' => 'max',
        _ => 'auto',
      };

  /// Écrit la config DOSBox d'un jeu (monte son dossier en C:, règle la
  /// vitesse, lance l'exécutable puis quitte) et retourne son chemin.
  /// Réécrite à chaque changement de vitesse.
  static Future<String> writeConfig({
    required String gameDir,
    required String exeName,
    required String speed,
    required String confName,
    String? qbasicDir, // Programme QBasic : dossier contenant QBASIC.EXE
    String? qbasicExe, // ... et son nom (QBASIC.EXE ou QB.EXE)
  }) async {
    final home = Platform.environment['HOME'] ?? '';
    final dir = Directory(p.join(home, '.local', 'share', 'yalin', 'dos'));
    await dir.create(recursive: true);
    final safe = confName.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    final conf = File(p.join(dir.path, '$safe.conf'));
    final lines = [
      '[cpu]',
      'cycles=${cyclesFor(speed)}',
      '',
      '[autoexec]',
      '@echo off',
      'mount c "$gameDir"',
      if (qbasicDir != null && qbasicExe != null) ...[
        // QBasic : le programme .bas est lancé par QBASIC.EXE (monté en D:)
        // avec /RUN, depuis le dossier du jeu.
        'mount d "$qbasicDir"',
        'c:',
        'd:\\$qbasicExe /RUN $exeName',
      ] else ...[
        'c:',
        exeName,
      ],
      'exit',
    ];
    await conf.writeAsString('${lines.join('\n')}\n');
    return conf.path;
  }
}

// ---------------------------------------------------------------------------
// QBasic : les programmes .bas sont lancés dans DOSBox par le vrai
// QBASIC.EXE (ou QB.EXE) avec /RUN. QBasic appartient à Microsoft : Yalın
// ne le distribue pas, l'utilisateur indique son exemplaire une seule fois
// (copié dans ~/.local/share/yalin/qbasic/).
// ---------------------------------------------------------------------------
class QBasicHelper {
  static String get dirPath => p.join(
        Platform.environment['HOME'] ?? '',
        '.local',
        'share',
        'yalin',
        'qbasic',
      );

  static const List<String> _names = ['QBASIC.EXE', 'QB.EXE'];

  /// Nom du programme enregistré (QBASIC.EXE ou QB.EXE), ou null.
  static Future<String?> installedExeName() async {
    for (final n in _names) {
      if (await File(p.join(dirPath, n)).exists()) return n;
    }
    return null;
  }

  /// Un nom de fichier utilisable tel quel sous DOS (8.3, sans espaces).
  static bool isShortDosName(String fileName) =>
      RegExp(r'^[A-Za-z0-9_~!#$%&()@^{}-]{1,8}\.[A-Za-z0-9]{1,3}$').hasMatch(fileName);

  /// Copie [srcPath] dans le dossier de Yalın si c'est bien QBASIC.EXE ou
  /// QB.EXE. Retourne false sinon (mauvais fichier ou échec de copie).
  static Future<bool> install(String srcPath) async {
    final name = p.basename(srcPath).toUpperCase();
    if (!_names.contains(name)) return false;
    try {
      await Directory(dirPath).create(recursive: true);
      await remove();
      await File(srcPath).copy(p.join(dirPath, name));
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> remove() async {
    for (final n in _names) {
      try {
        final f = File(p.join(dirPath, n));
        if (await f.exists()) await f.delete();
      } catch (_) {}
    }
  }

  /// Cherche un QBASIC.EXE / QB.EXE à côté du programme (même dossier ou
  /// dossier parent), pour éviter de le demander quand il est déjà là.
  static Future<String?> findNear(String gameDir) async {
    for (final dir in [gameDir, p.dirname(gameDir)]) {
      try {
        await for (final e in Directory(dir).list(followLinks: false)) {
          if (e is File && _names.contains(p.basename(e.path).toUpperCase())) {
            return e.path;
          }
        }
      } catch (_) {}
    }
    return null;
  }
}

// ---------------------------------------------------------------------------
// Versions de Wine privées ("runners") : plusieurs versions installables
// côte à côte, sans droits root, chacune dans son dossier
// (~/.local/share/yalin/wine/<version>/), au choix pour chaque application.
// Builds précompilés : https://github.com/Kron4ek/Wine-Builds
// ---------------------------------------------------------------------------

/// Échappement shell sûr entre apostrophes (chemins avec espaces, etc.).
String shellQuote(String s) {
  final escaped = s.replaceAll("'", "'\\''");
  return "'$escaped'";
}

class InstalledRunner {
  final String folder; // Identifiant = nom du dossier (ex: wine-11.21-amd64-wow64)
  final String dir; // Chemin complet
  const InstalledRunner(this.folder, this.dir);
  String get label => WineRunnerHelper.labelFor(folder);
}

class RemoteRunner {
  final String tag; // ex: 11.21
  final bool staging;
  final String assetName; // ex: wine-11.21-amd64-wow64.tar.xz
  final String url;
  final int sizeBytes;
  const RemoteRunner(this.tag, this.staging, this.assetName, this.url, this.sizeBytes);
  String get folder => assetName.replaceAll('.tar.xz', '');
  String get label => WineRunnerHelper.labelFor(folder);
}

class WineRunnerHelper {
  static const String _repo = 'Kron4ek/Wine-Builds';

  static String get _home => Platform.environment['HOME'] ?? '';
  static String get runnersPath => p.join(_home, '.local', 'share', 'yalin', 'wine');
  static String get prefixesPath => p.join(_home, '.local', 'share', 'yalin', 'prefixes');

  /// "wine-11.21-staging-amd64-wow64" -> "Wine Staging 11.21"
  static String labelFor(String folder) {
    final m = RegExp(r'^wine-(\d+(?:\.\d+)*)(-staging)?(-tkg)?-(?:amd64|x86)(-wow64)?$')
        .firstMatch(folder);
    if (m == null) return folder;
    var label = 'Wine ';
    if (m.group(2) != null) label += 'Staging ';
    if (m.group(3) != null) label += 'TKG ';
    return label + m.group(1)!;
  }

  static List<int> _versionOf(String s) {
    final m = RegExp(r'(\d+(?:\.\d+)+)').firstMatch(s);
    if (m == null) return const [0];
    return m.group(1)!.split('.').map((x) => int.tryParse(x) ?? 0).toList();
  }

  static int _compareVersions(List<int> a, List<int> b) {
    final n = a.length > b.length ? a.length : b.length;
    for (var i = 0; i < n; i++) {
      final x = i < a.length ? a[i] : 0;
      final y = i < b.length ? b[i] : 0;
      if (x != y) return x.compareTo(y);
    }
    return 0;
  }

  /// Versions déjà installées (dossiers contenant bin/wine), plus récentes
  /// d'abord.
  static Future<List<InstalledRunner>> listInstalled() async {
    final dir = Directory(runnersPath);
    if (!await dir.exists()) return [];
    final result = <InstalledRunner>[];
    await for (final e in dir.list(followLinks: false)) {
      if (e is Directory && await File(p.join(e.path, 'bin', 'wine')).exists()) {
        result.add(InstalledRunner(p.basename(e.path), e.path));
      }
    }
    result.sort((a, b) {
      final c = _compareVersions(_versionOf(b.folder), _versionOf(a.folder));
      return c != 0 ? c : a.folder.compareTo(b.folder);
    });
    return result;
  }

  static Future<InstalledRunner?> findInstalled(String folder) async {
    for (final r in await listInstalled()) {
      if (r.folder == folder) return r;
    }
    return null;
  }

  /// Builds disponibles en ligne (API GitHub). Pour chaque version, la
  /// variante "wow64" est préférée quand elle existe (elle n'exige pas de
  /// bibliothèques 32 bits sur le système), sinon "amd64". Retourne null en
  /// cas d'échec (réseau, limite de requêtes...).
  static Future<List<RemoteRunner>?> fetchAvailable() async {
    final client = newHttpClient();
    try {
      final req = await client.getUrl(
        Uri.parse('https://api.github.com/repos/$_repo/releases?per_page=40'),
      );
      req.headers.set('User-Agent', 'Yalin-App');
      req.headers.set('Accept', 'application/vnd.github+json');
      final resp = await req.close().timeout(_kHttpTimeout);
      if (resp.statusCode != 200) return null;
      final body = await resp.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      final releases = jsonDecode(body) as List<dynamic>;
      final out = <RemoteRunner>[];
      for (final r in releases) {
        final rel = r as Map<String, dynamic>;
        final tag = rel['tag_name'] as String? ?? '';
        // Seules les versions numérotées (on ignore proton-*, etc.).
        if (!RegExp(r'^\d+\.\d+(\.\d+)?$').hasMatch(tag)) continue;
        final assets = (rel['assets'] as List<dynamic>? ?? const [])
            .cast<Map<String, dynamic>>();
        for (final staging in const [false, true]) {
          final base = staging ? 'wine-$tag-staging-amd64' : 'wine-$tag-amd64';
          Map<String, dynamic>? pick;
          for (final suffix in const ['-wow64', '']) {
            final name = '$base$suffix.tar.xz';
            for (final a in assets) {
              if (a['name'] == name) {
                pick = a;
                break;
              }
            }
            if (pick != null) break;
          }
          if (pick != null) {
            out.add(RemoteRunner(
              tag,
              staging,
              pick['name'] as String,
              pick['browser_download_url'] as String,
              (pick['size'] as num?)?.toInt() ?? 0,
            ));
          }
        }
      }
      out.sort((a, b) {
        final c = _compareVersions(_versionOf(b.tag), _versionOf(a.tag));
        return c != 0 ? c : (a.staging == b.staging ? 0 : (a.staging ? 1 : -1));
      });
      return out;
    } catch (_) {
      return null;
    } finally {
      client.close();
    }
  }

  /// Vérifie le SHA-256 de [archive] avec le fichier sha256sums.txt de la
  /// release. Si la vérification est impossible (fichier absent, outil
  /// manquant), on laisse passer ; seule une différence avérée refuse.
  static Future<bool> _verifySha256(String archivePath, RemoteRunner r) async {
    final client = newHttpClient();
    try {
      final req = await client.getUrl(Uri.parse(
        'https://github.com/$_repo/releases/download/${r.tag}/sha256sums.txt',
      ));
      req.headers.set('User-Agent', 'Yalin-App');
      final resp = await req.close().timeout(_kHttpTimeout);
      if (resp.statusCode != 200) return true;
      final sums = await resp.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      String? expected;
      for (final line in sums.split('\n')) {
        final parts = line.trim().split(RegExp(r'\s+'));
        if (parts.length >= 2 && parts.last.replaceFirst('*', '') == r.assetName) {
          expected = parts.first.toLowerCase();
          break;
        }
      }
      if (expected == null) return true;
      final res = await SystemHelper.hostRun('sha256sum', [archivePath]);
      if (res.exitCode != 0) return true;
      final actual = (res.stdout as String).trim().split(RegExp(r'\s+')).first.toLowerCase();
      return actual == expected;
    } catch (_) {
      return true;
    } finally {
      client.close();
    }
  }

  /// Télécharge puis installe [r]. [onStatus] reçoit la phase
  /// ('download' avec progression 0..1, puis 'verify', puis 'extract').
  /// Retourne false en cas d'échec (rien n'est laissé à moitié installé).
  static Future<bool> install(
    RemoteRunner r,
    void Function(String phase, double? progress) onStatus,
  ) async {
    final tmpDir = Directory(p.join(_home, '.local', 'share', 'yalin', 'tmp'));
    await tmpDir.create(recursive: true);
    final archive = File(p.join(tmpDir.path, r.assetName));
    final dest = Directory(p.join(runnersPath, r.folder));
    final client = newHttpClient();
    try {
      onStatus('download', 0);
      final request = await client.getUrl(Uri.parse(r.url));
      request.headers.set('User-Agent', 'Yalin-App');
      final response = await request.close().timeout(_kHttpTimeout);
      if (response.statusCode != 200) return false;
      final total = response.contentLength > 0 ? response.contentLength : r.sizeBytes;
      var received = 0;
      final sink = archive.openWrite();
      await for (final chunk in response.timeout(const Duration(seconds: 30))) {
        received += chunk.length;
        sink.add(chunk);
        if (total > 0) onStatus('download', received / total);
      }
      await sink.close();

      onStatus('verify', null);
      if (!await _verifySha256(archive.path, r)) {
        await _safeDelete(archive);
        return false;
      }

      onStatus('extract', null);
      if (await dest.exists()) await dest.delete(recursive: true);
      await dest.create(recursive: true);
      final res = await SystemHelper.hostRun(
        'tar',
        ['-xJf', archive.path, '-C', dest.path, '--strip-components=1'],
      );
      await _safeDelete(archive);
      final wineBin = File(p.join(dest.path, 'bin', 'wine'));
      if (res.exitCode != 0 || !await wineBin.exists()) {
        try {
          await dest.delete(recursive: true);
        } catch (_) {}
        return false;
      }
      return true;
    } catch (_) {
      await _safeDelete(archive);
      try {
        if (await dest.exists()) await dest.delete(recursive: true);
      } catch (_) {}
      return false;
    } finally {
      client.close();
    }
  }

  static Future<void> _safeDelete(File f) async {
    try {
      if (await f.exists()) await f.delete();
    } catch (_) {}
  }

  static Future<void> remove(InstalledRunner r) async {
    try {
      await Directory(r.dir).delete(recursive: true);
    } catch (_) {}
  }

  /// Commande pour lancer [path] avec la Wine du système.
  static String systemExec(String path, {required bool isolated, String? prefix}) {
    final base = 'wine ${shellQuote(path)}';
    if (prefix != null) return 'env WINEPREFIX=${shellQuote(prefix)} $base';
    return isolated ? IsolationHelper.wineExec(path, base) : base;
  }

  /// Commande pour lancer [path] avec la version privée [runner]. Préfixe
  /// Wine dédié : dans le dossier du jeu si [isolated], sinon un préfixe
  /// par version de Wine (pour ne pas mélanger des versions différentes).
  static String execFor({
    required InstalledRunner runner,
    required String path,
    required bool isolated,
    String? prefix, // Préfixe imposé (programme installé par Yalın)
  }) {
    final effective = prefix ??
        (isolated
            ? p.join(p.dirname(path), '.yalin', 'wineprefix')
            : p.join(prefixesPath, runner.folder));
    return 'env WINEPREFIX=${shellQuote(effective)} '
        '${shellQuote(p.join(runner.dir, 'bin', 'wine'))} ${shellQuote(path)}';
  }
}

// ---------------------------------------------------------------------------
// Rendre exécutables les fichiers d'un dossier (jeu Linux décompressé dont
// les fichiers ont perdu leurs droits d'exécution). Détection prudente :
// binaires ELF, scripts à shebang et extensions usuelles — jamais "tous
// les fichiers".
// ---------------------------------------------------------------------------
class ExecFixHelper {
  static const Set<String> _exts = {'.sh', '.run', '.bin', '.x86', '.x86_64', '.appimage'};
  static const int _maxScanned = 20000; // Garde-fou sur les très gros dossiers

  /// Fichiers de [folder] (récursif) qui devraient être exécutables mais ne
  /// le sont pas encore. Les bibliothèques (.so) sont ignorées.
  static Future<List<String>> findNonExecutable(String folder) async {
    final result = <String>[];
    var scanned = 0;
    try {
      await for (final e in Directory(folder).list(recursive: true, followLinks: false)) {
        if (e is! File) continue;
        if (++scanned > _maxScanned) break;
        final name = p.basename(e.path).toLowerCase();
        if (name.contains('.so') || name.endsWith('.o')) continue;
        final stat = await e.stat();
        if ((stat.mode & 0x49) != 0) continue; // Déjà exécutable (0o111)
        var candidate = _exts.contains(p.extension(name));
        if (!candidate) {
          try {
            final raf = await e.open();
            final head = await raf.read(4);
            await raf.close();
            final isElf = head.length == 4 &&
                head[0] == 0x7F && head[1] == 0x45 && head[2] == 0x4C && head[3] == 0x46;
            final isShebang = head.length >= 2 && head[0] == 0x23 && head[1] == 0x21;
            candidate = isElf || isShebang;
          } catch (_) {}
        }
        if (candidate) result.add(e.path);
      }
    } catch (_) {}
    result.sort();
    return result;
  }

  /// Applique chmod +x par lots ; retourne le nombre de fichiers traités.
  static Future<int> makeExecutable(List<String> files) async {
    var done = 0;
    for (var i = 0; i < files.length; i += 100) {
      final batch = files.sublist(i, i + 100 > files.length ? files.length : i + 100);
      try {
        final res = await SystemHelper.hostRun('chmod', ['+x', ...batch]);
        if (res.exitCode == 0) done += batch.length;
      } catch (_) {}
    }
    return done;
  }
}

// ---------------------------------------------------------------------------
// Isolation optionnelle des données d'une application dans son propre
// dossier (<dossier de l'application>/.yalin/), pour ne pas alourdir le
// disque principal. Efficace pour : Wine (préfixe dédié), AppImage (mode
// portable) et scripts .sh qui respectent les dossiers XDG. Ne peut pas
// empêcher un programme d'écrire ailleurs de lui-même.
// ---------------------------------------------------------------------------
class IsolationHelper {
  /// Échappement shell sûr entre apostrophes (chemins avec espaces, etc.).
  static String _shq(String s) {
    final escaped = s.replaceAll("'", "'\\''");
    return "'$escaped'";
  }

  static String _dataDir(String itemDir) => p.join(itemDir, '.yalin');

  /// Wine : préfixe dédié dans le dossier du jeu (au lieu de ~/.wine).
  static String wineExec(String path, String exec) {
    final prefix = p.join(_dataDir(p.dirname(path)), 'wineprefix');
    return 'env WINEPREFIX=${_shq(prefix)} $exec';
  }

  /// AppImage : mode portable — l'AppImage utilise <fichier>.home comme
  /// dossier personnel et <fichier>.config comme dossier de configuration
  /// quand ils existent à côté d'elle.
  static Future<void> prepareAppImage(String path) async {
    try {
      await Directory('$path.home').create(recursive: true);
      await Directory('$path.config').create(recursive: true);
    } catch (_) {}
  }

  /// Script .sh : crée un script enveloppe qui lance le .sh dans son
  /// dossier, avec les dossiers de données XDG redirigés vers
  /// <dossier>/.yalin/. Retourne le chemin de l'enveloppe (ou null).
  static Future<String?> writeShellWrapper(
    String path,
    String name, {
    bool runInDir = true,
  }) async {
    try {
      final home = Platform.environment['HOME'] ?? '';
      final dir = Directory(p.join(home, '.local', 'share', 'yalin', 'launchers'));
      await dir.create(recursive: true);
      final safe = name.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
      final wrapper = File(p.join(dir.path, '$safe.sh'));
      final itemDir = p.dirname(path);
      final data = _dataDir(itemDir);
      final lines = <String>[
        '#!/bin/sh',
        '# Généré par Yalın : les données du script restent dans son dossier.',
        if (runInDir) 'cd ${_shq(itemDir)} || exit 1',
        'export XDG_DATA_HOME=${_shq(p.join(data, 'data'))}',
        'export XDG_CONFIG_HOME=${_shq(p.join(data, 'config'))}',
        'export XDG_CACHE_HOME=${_shq(p.join(data, 'cache'))}',
        'export XDG_STATE_HOME=${_shq(p.join(data, 'state'))}',
        'mkdir -p "\$XDG_DATA_HOME" "\$XDG_CONFIG_HOME" "\$XDG_CACHE_HOME" "\$XDG_STATE_HOME"',
        'exec ${_shq(path)} "\$@"',
      ];
      await wrapper.writeAsString('${lines.join('\n')}\n');
      await SystemHelper.hostRun('chmod', ['+x', wrapper.path]);
      return wrapper.path;
    } catch (_) {
      return null;
    }
  }
}

// ---------------------------------------------------------------------------
// Auto-mise à jour de Yalın lui-même. Distribué en .rpm/.deb (paquets
// système), donc la bonne méthode est de télécharger le nouveau paquet
// depuis GitHub Releases puis de le donner à dnf/apt (qui gèrent
// nativement la mise à niveau d'un paquet déjà installé) — pas un
// remplacement de binaire à la main.
// ---------------------------------------------------------------------------
class YalinUpdateInfo {
  final String version;
  final String? rpmAssetUrl;
  final String? debAssetUrl;
  final String? tarAssetUrl;
  const YalinUpdateInfo(
    this.version,
    this.rpmAssetUrl,
    this.debAssetUrl,
    this.tarAssetUrl,
  );
}

class YalinUpdater {
  /// Compare deux versions "x.y.z" — retourne true si [remote] > [local].
  static bool _isNewer(String remote, String local) {
    List<int> parse(String v) => v
        .split('.')
        .map((p) => int.tryParse(RegExp(r'\d+').stringMatch(p) ?? '0') ?? 0)
        .toList();
    final r = parse(remote);
    final l = parse(local);
    for (var i = 0; i < 3; i++) {
      final rv = i < r.length ? r[i] : 0;
      final lv = i < l.length ? l[i] : 0;
      if (rv != lv) return rv > lv;
    }
    return false;
  }

  /// Vérifie silencieusement s'il existe une release GitHub plus récente
  /// que kYalinVersion. Retourne null si aucune (ou en cas d'échec :
  /// pas de release publiée pour l'instant, pas de réseau, etc.).
  static Future<YalinUpdateInfo?> checkForUpdate() async {
    final client = newHttpClient();
    try {
      final request = await client.getUrl(Uri.parse(
        'https://api.github.com/repos/$kYalinGithubRepo/releases/latest',
      ));
      request.headers.set('User-Agent', 'Yalin-App');
      final response = await request.close().timeout(_kHttpTimeout);
      if (response.statusCode != 200) return null;
      final body = await response.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final tag = (decoded['tag_name'] as String? ?? '').replaceFirst('v', '');
      if (tag.isEmpty || !_isNewer(tag, kYalinVersion)) return null;

      final assets = decoded['assets'] as List<dynamic>? ?? [];
      String? rpmUrl;
      String? debUrl;
      String? tarUrl;
      for (final a in assets) {
        final map = a as Map<String, dynamic>;
        final name = (map['name'] as String? ?? '').toLowerCase();
        final url = map['browser_download_url'] as String?;
        if (url == null) continue;
        if (name.endsWith('.rpm')) rpmUrl = url;
        if (name.endsWith('.deb')) debUrl = url;
        if (name.endsWith('.tar.gz') && name.contains('linux')) tarUrl = url;
      }
      return YalinUpdateInfo(tag, rpmUrl, debUrl, tarUrl);
    } catch (_) {
      return null;
    } finally {
      client.close();
    }
  }

  static String get _updatesDir => p.join(
        Platform.environment['HOME'] ?? '',
        '.local',
        'share',
        'yalin',
        'updates',
      );
  static String get _readyMarker => p.join(_updatesDir, 'ready');

  /// Au démarrage : si une mise à jour a été préparée, lance la nouvelle
  /// version avec les mêmes arguments et arrête l'ancienne. La nouvelle
  /// version supprime ensuite le marqueur (elle se reconnaît elle-même).
  static Future<void> applyPendingUpdateAndRestart(List<String> args) async {
    try {
      final marker = File(_readyMarker);
      if (!await marker.exists()) return;
      final target = (await marker.readAsString()).trim();
      if (target.isEmpty) return;
      final exe = File(target);
      if (!await exe.exists()) {
        await marker.delete();
        return;
      }
      final current = File(Platform.resolvedExecutable).resolveSymbolicLinksSync();
      final next = exe.resolveSymbolicLinksSync();
      if (current == next) {
        await marker.delete();
        return;
      }
      await Process.start(
        next,
        args,
        workingDirectory: p.dirname(next),
        mode: ProcessStartMode.detached,
      );
      exit(0);
    } catch (_) {
      // En cas de souci, on continue simplement avec la version actuelle.
    }
  }

  /// Télécharge la nouvelle version (archive portable Linux, sans droits
  /// root) et la prépare pour le prochain lancement. Retourne le numéro de
  /// version prêt, ou null si rien de nouveau / pas de réseau.
  static Future<String?> autoUpdateInBackground() async {
    try {
      final info = await checkForUpdate();
      if (info == null) return null;
      final url = info.tarAssetUrl;
      if (url == null) return null;
      final dir = Directory(p.join(_updatesDir, info.version));
      final bin = File(p.join(dir.path, 'yalin'));
      if (!await bin.exists()) {
        await Directory(_updatesDir).create(recursive: true);
        final tmpDir = Directory(p.join(_updatesDir, '.tmp-${info.version}'));
        if (await tmpDir.exists()) await tmpDir.delete(recursive: true);
        await tmpDir.create(recursive: true);
        final archive = File(p.join(_updatesDir, 'yalin-${info.version}.tar.gz'));
        final client = newHttpClient();
        try {
          final req = await client.getUrl(Uri.parse(url));
          req.headers.set('User-Agent', 'Yalin-App');
          final resp = await req.close().timeout(_kHttpTimeout);
          if (resp.statusCode != 200) {
            await resp.drain<void>();
            return null;
          }
          final sink = archive.openWrite();
          await resp.pipe(sink);
        } finally {
          client.close();
        }
        final res = await Process.run(
          'tar',
          ['-xzf', archive.path, '-C', tmpDir.path],
        );
        try {
          await archive.delete();
        } catch (_) {}
        if (res.exitCode != 0) {
          await tmpDir.delete(recursive: true);
          return null;
        }
        final extracted = File(p.join(tmpDir.path, 'yalin'));
        if (!await extracted.exists()) {
          await tmpDir.delete(recursive: true);
          return null;
        }
        await Process.run('chmod', ['+x', extracted.path]);
        if (await dir.exists()) await dir.delete(recursive: true);
        await tmpDir.rename(dir.path);
      }
      await File(_readyMarker).writeAsString(p.join(dir.path, 'yalin'));
      return info.version;
    } catch (_) {
      return null;
    }
  }

  /// Télécharge le paquet adapté à la distro et lance son installation
  /// dans un terminal visible (dnf/apt gèrent la mise à niveau).
  static Future<bool> downloadAndInstall(
    YalinUpdateInfo info,
    DistroFamily family,
  ) async {
    final isDeb = family == DistroFamily.debian;
    final isDnf = family == DistroFamily.fedora ||
        family == DistroFamily.mageia;
    final isZypper = family == DistroFamily.opensuse;
    // Les autres distributions (Arch, Alpine, NixOS...) utilisent la
    // mise à jour automatique par archive portable (autoUpdateInBackground).
    if (!isDeb && !isDnf && !isZypper) return false;
    final url = isDeb ? info.debAssetUrl : info.rpmAssetUrl;
    if (url == null) return false;

    final ext = isDeb ? 'deb' : 'rpm';
    final installCmd = isDeb
        ? 'sudo apt install -y'
        : isZypper
            ? 'sudo zypper --non-interactive install'
            : 'sudo dnf install -y';

    final script = 'echo ">>> Téléchargement de Yalın ${info.version}"\n'
        'cd /tmp\n'
        'wget -O yalin-update.$ext "$url"\n'
        'echo ">>> Installation"\n'
        '$installCmd ./yalin-update.$ext\n'
        'rm -f yalin-update.$ext';

    return SystemHelper.runInVisibleTerminal(script);
  }
}


// lui-même (son moteur de scripts YAML est trop complexe/spécifique
// pour être réimplémenté ici de façon fiable) — Yalın se contente de
// l'installer si besoin, chercher un jeu via l'API publique, et
// déléguer via `lutris lutris:<slug>` (installe si absent, lance sinon
// — géré nativement par Lutris).
// ---------------------------------------------------------------------------
class LutrisHelper {
  static Future<bool> isInstalled() => SystemHelper.commandExists('lutris');

  static String buildInstallScript(DistroFamily family) {
    switch (family) {
      case DistroFamily.fedora:
        return 'echo ">>> Installation de Lutris (nécessite RPM Fusion "'
            '"free, dépôt tiers officiellement recommandé par Fedora)"\n'
            'sudo dnf install -y '
            'https://download1.rpmfusion.org/free/fedora/'
            'rpmfusion-free-release-\$(rpm -E %fedora).noarch.rpm\n'
            'sudo dnf install -y lutris';
      case DistroFamily.debian:
        return 'echo ">>> Installation de Lutris (dépôts officiels)"\n'
            'sudo apt update\n'
            'sudo apt install -y lutris';
      case DistroFamily.arch:
        return 'echo ">>> Installation de Lutris (dépôts Arch officiels)"\n'
            'sudo pacman -Sy --noconfirm lutris';
      case DistroFamily.solus:
        return 'echo ">>> Installation de Lutris (dépôts Solus officiels)"\n'
            'sudo eopkg install -y lutris';
      case DistroFamily.opensuse:
        return 'echo ">>> Installation de Lutris (dépôts openSUSE officiels)"\n'
            'sudo zypper install -y lutris';
      case DistroFamily.mageia:
        return 'echo ">>> Installation de Lutris (dépôts Mageia officiels)"\n'
            'sudo dnf install -y lutris';
      case DistroFamily.nixos:
        return 'echo ">>> Installation de Lutris (NixOS)"\n'
            'nix-env -iA nixos.lutris';
      case DistroFamily.alpine:
      case DistroFamily.voidLinux:
      case DistroFamily.gentoo:
      case DistroFamily.guix:
      case DistroFamily.unknown:
        return 'echo "Installe Lutris via le gestionnaire de paquets de ta '
            'distribution (ou Flatpak), ou vois https://lutris.net/downloads"';
    }
  }

  static const String flatpakId = 'net.lutris.Lutris';
  static String buildFlatpakInstallScript() =>
      'echo ">>> Installation de Lutris via Flatpak/Flathub"\n'
      'flatpak install -y flathub $flatpakId';

  /// Recherche dans le catalogue public Lutris (API confirmée :
  /// lutris.net/api/games?search=...).
  static Future<List<LutrisGame>> searchGames(String query) async {
    if (query.trim().isEmpty) return [];
    final client = newHttpClient();
    try {
      final uri = Uri.parse(
        'https://lutris.net/api/games?search=${Uri.encodeComponent(query)}'
        '&with-installers=True',
      );
      final request = await client.getUrl(uri);
      request.headers.set('User-Agent', 'Yalin-App');
      final response = await request.close().timeout(_kHttpTimeout);
      if (response.statusCode != 200) return [];
      final body = await response.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final results = decoded['results'] as List<dynamic>? ?? [];
      return results
          .map((raw) {
            final g = raw as Map<String, dynamic>;
            final stores = <String>[];
            for (final p in (g['provider_games'] as List<dynamic>? ?? [])) {
              if (p is! Map<String, dynamic>) continue;
              final label = lutrisStoreLabel(p['service'] as String? ?? '');
              if (label != null && !stores.contains(label)) stores.add(label);
            }
            return LutrisGame(
              g['name'] as String? ?? '',
              g['slug'] as String? ?? '',
              stores: stores,
            );
          })
          .where((g) => g.slug.isNotEmpty)
          .toList();
    } catch (_) {
      return [];
    } finally {
      client.close();
    }
  }

  /// Liste les versions/installateurs d'un jeu (GOG, Steam, Epic Games,
  /// EA, etc.) pour permettre le choix du magasin avant l'installation.
  static Future<List<LutrisInstaller>> fetchInstallers(String gameSlug) async {
    if (gameSlug.trim().isEmpty) return [];
    final client = newHttpClient();
    try {
      final uri = Uri.parse(
        'https://lutris.net/api/games/${Uri.encodeComponent(gameSlug)}',
      );
      final request = await client.getUrl(uri);
      request.headers.set('User-Agent', 'Yalin-App');
      final response = await request.close().timeout(_kHttpTimeout);
      if (response.statusCode != 200) return [];
      final body =
          await response.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      final decoded = jsonDecode(body);
      if (decoded is! Map<String, dynamic>) return [];
      final list = decoded['installers'] as List<dynamic>? ?? [];
      final out = <LutrisInstaller>[];
      final seen = <String>{};
      for (final raw in list) {
        if (raw is! Map<String, dynamic>) continue;
        if (raw['draft'] == true || raw['published'] == false) continue;
        final slug = (raw['slug'] as String? ?? '').trim();
        if (slug.isEmpty || !seen.add(slug)) continue;
        final version = (raw['version'] as String? ?? '').trim();
        final runner = (raw['runner'] as String? ?? '').trim();
        out.add(LutrisInstaller(
          name: version.isEmpty ? slug : version,
          slug: slug,
          store: lutrisInstallerStore(version, slug, runner),
          runner: runner,
        ));
      }
      return out;
    } catch (_) {
      return [];
    } finally {
      client.close();
    }
  }
}

// ---------------------------------------------------------------------------
// Intégration ScummVM (jeux point-and-click classiques)
// ---------------------------------------------------------------------------
class ScummVmHelper {
  static Future<bool> isInstalled() => SystemHelper.commandExists('scummvm');

  static String installScript(DistroFamily family) {
    switch (family) {
      case DistroFamily.fedora:
      case DistroFamily.mageia:
        return 'echo ">>> Installation de ScummVM (dépôts officiels)"\n'
            'sudo dnf install -y scummvm';
      case DistroFamily.debian:
        return 'echo ">>> Installation de ScummVM (dépôts officiels)"\n'
            'sudo apt update\n'
            'sudo apt install -y scummvm';
      case DistroFamily.arch:
        return 'echo ">>> Installation de ScummVM (dépôts Arch officiels)"\n'
            'sudo pacman -Sy --noconfirm scummvm';
      case DistroFamily.solus:
        return 'echo ">>> Installation de ScummVM (dépôts Solus officiels)"\n'
            'sudo eopkg install -y scummvm';
      case DistroFamily.opensuse:
        return 'echo ">>> Installation de ScummVM (dépôts openSUSE officiels)"\n'
            'sudo zypper install -y scummvm';
      case DistroFamily.alpine:
        return 'echo ">>> Installation de ScummVM (dépôts Alpine)"\n'
            'sudo apk add scummvm';
      case DistroFamily.voidLinux:
        return 'echo ">>> Installation de ScummVM (dépôts Void Linux)"\n'
            'sudo xbps-install -Sy scummvm';
      case DistroFamily.gentoo:
        return 'echo ">>> Installation de ScummVM (Portage)"\n'
            'sudo emerge --ask=n games-emulation/scummvm';
      case DistroFamily.nixos:
        return 'echo ">>> Installation de ScummVM (NixOS)"\n'
            'nix-env -iA nixos.scummvm';
      case DistroFamily.guix:
        return 'echo ">>> Installation de ScummVM (Guix)"\n'
            'guix install scummvm';
      case DistroFamily.unknown:
        return 'echo "Distribution non reconnue. Installe ScummVM via le '
            'gestionnaire de paquets de ta distribution, ou vois '
            'https://www.scummvm.org/downloads/"';
    }
  }

  /// Vérifie silencieusement si une mise à jour est disponible (jamais
  /// installée automatiquement, comme pour Wine).
  static Future<String?> checkForUpdate(DistroFamily family) async {
    if (!await isInstalled()) return null;
    try {
      switch (family) {
        case DistroFamily.fedora:
        case DistroFamily.mageia:
          final result =
              await SystemHelper.hostRun('dnf', ['check-update', 'scummvm']);
          return result.exitCode == 100 ? 'scummvm' : null;
        case DistroFamily.arch:
          final r = await SystemHelper.hostRun('pacman', ['-Qu', 'scummvm']);
          return r.exitCode == 0 && (r.stdout as String).trim().isNotEmpty
              ? 'scummvm'
              : null;
        case DistroFamily.opensuse:
          final r = await SystemHelper.hostRun(
            'zypper', ['--non-interactive', 'list-updates'],
          );
          return r.exitCode == 0 && (r.stdout as String).contains('scummvm')
              ? 'scummvm'
              : null;
        case DistroFamily.alpine:
          final r = await SystemHelper.hostRun(
            'apk', ['version', '-l', '<'],
          );
          return r.exitCode == 0 && (r.stdout as String).contains('scummvm')
              ? 'scummvm'
              : null;
        default:
          return null;
      }
    } catch (_) {
      return null;
    }
  }
}

// ---------------------------------------------------------------------------
// Modèle de données
// ---------------------------------------------------------------------------
class AppEntry {
  final int? id;
  final String name;
  final String exec;
  final String? icon;
  final String? comment;
  final String? keywords;
  final String? sourcePath; // Chemin du .desktop d'origine (scan système).
  final String? category; // Jeux / Utilitaire (categorized_files uniquement)
  final String? subcategory;
  final String? path; // Chemin du fichier importé (categorized_files)
  final String? extension; // sh, exe, appimage, swf, desktop...
  final String? speed; // Vitesse DOSBox (auto/slow/normal/fast/max)
  final String? bannerPath; // Image locale de bannière
  final String? handler; // wine, crossover, winezgui, dosbox, appimage...
  final String? runner; // Version de Wine privée (dossier), null = système
  final String? optionsJson; // Réglages de lancement (JSON) : terminal, Ruffle...
  final String? autoStore; // 'steam' / 'epic' si ajouté automatiquement
  final int playtimeSeconds; // Temps de jeu cumulé (secondes)
  final String? lastLaunched; // Date ISO du dernier lancement
  final int? runningPid; // PID du jeu en cours (suivi du temps)
  final int? runningSince; // Début du lancement en cours (ms epoch)
  final int? runningHeartbeat; // Dernier signe de vie du jeu (ms epoch)

  const AppEntry({
    this.id,
    required this.name,
    required this.exec,
    this.icon,
    this.comment,
    this.keywords,
    this.sourcePath,
    this.category,
    this.subcategory,
    this.path,
    this.extension,
    this.speed,
    this.bannerPath,
    this.handler,
    this.runner,
    this.optionsJson,
    this.autoStore,
    this.playtimeSeconds = 0,
    this.lastLaunched,
    this.runningPid,
    this.runningSince,
    this.runningHeartbeat,
  });

  Map<String, Object?> toMap() {
    return {
      'name': name,
      'exec': exec,
      'icon': icon,
      'comment': comment,
      'keywords': keywords,
      'source_path': sourcePath,
      'search_text':
          [name, comment ?? '', keywords ?? ''].join(' ').toLowerCase(),
    };
  }

  factory AppEntry.fromMap(Map<String, Object?> map) {
    return AppEntry(
      id: map['id'] as int?,
      name: map['name'] as String,
      exec: map['exec'] as String,
      icon: map['icon'] as String?,
      comment: map['comment'] as String?,
      keywords: map['keywords'] as String?,
      sourcePath: map['source_path'] as String?,
      category: map['category'] as String?,
      subcategory: map['subcategory'] as String?,
      path: map['path'] as String?,
      extension: map['extension'] as String?,
      speed: map['speed'] as String?,
      bannerPath: map['banner_path'] as String?,
      handler: map['handler'] as String?,
      runner: map['runner'] as String?,
      optionsJson: map['options'] as String?,
      autoStore: map['auto_store'] as String?,
      playtimeSeconds: (map['playtime_seconds'] as num?)?.toInt() ?? 0,
      lastLaunched: map['last_launched'] as String?,
      runningPid: (map['running_pid'] as num?)?.toInt(),
      runningSince: (map['running_since'] as num?)?.toInt(),
      runningHeartbeat: (map['running_heartbeat'] as num?)?.toInt(),
    );
  }
}

/// Type de fichier et origine d'un élément (GOG, Linux, Windows, Wine...),
/// affichés à l'ajout et dans la bibliothèque.
class EntryInfo {
  static String typeLabel(AppLocalizations l, String? extension) {
    final ext = (extension ?? '').toLowerCase();
    return switch (ext) {
      'sh' => l.typeShellScript,
      'swf' => l.typeFlashSwf,
      'appimage' => l.typeAppImage,
      'exe' => l.typeWindowsExe,
      'dos' || 'com' || 'bat' => l.typeDosProgram,
      'bas' => l.typeQBasic,
      'bin' => l.typeLinuxBinary,
      'lutris' => l.typeLutrisGame,
      'scummvm' => l.typeScummVmGame,
      'steam' => l.typeSteamGame,
      'epic' => l.typeEpicGame,
      'ea' => l.typeEaApp,
      'ubisoft' => l.typeUbisoft,
      'battlenet' => l.typeBattleNet,
      'desktop' => l.typeDesktopApp,
      _ => ext.isEmpty ? l.typeUnknown : '.${ext.toUpperCase()}',
    };
  }

  static String originLabel(
    AppLocalizations l, {
    String? extension,
    String? handler,
    String? keywords,
  }) {
    final ext = (extension ?? '').toLowerCase();
    final key = (keywords ?? '').toLowerCase();
    if (key.contains('battlenet') || key.contains('blizzard')) {
      return l.originBattleNet;
    }
    if (key.contains('itch.io')) {
      return 'itch.io';
    }
    if (key.contains('gog')) {
      return ext == 'bin' ? l.originGogLinux : l.originGogWindows;
    }
    if (ext == 'ea' || key.contains('electronic arts')) {
      return l.originEa;
    }
    if (ext == 'ubisoft' || key.contains('ubisoft')) {
      return l.originUbisoft;
    }
    if (ext == 'epic' || key.contains('epic')) {
      return l.originEpic;
    }
    final h = (handler ?? '').toLowerCase();
    switch (h) {
      case 'native':
        return l.originLinux;
      case 'shell':
      case 'appimage':
        return '${l.originLinux} · ${l.originLocalFile}';
      case 'ruffle':
        return '${l.originLocalFile} · Ruffle';
      case 'wine':
        return '${l.originWindows} · ${l.originWine}';
      case 'crossover':
        return '${l.originWindows} · ${l.handlerCrossOver}';
      case 'winezgui':
        return '${l.originWindows} · ${l.handlerWineZGUI}';
      case 'dosbox':
        return '${l.originDos} · DOSBox';
      case 'lutris':
        return 'Lutris';
      case 'scummvm':
        return 'ScummVM';
      case 'emulator':
        return l.originEmulator;
      case 'steam':
        return 'Steam';
      case 'epic':
        return 'Epic Games';
      case 'desktop':
        return '${l.originLinux} · .desktop';
    }
    if (ext == 'sh' ||
        ext == 'appimage' ||
        ext == 'bin' ||
        ext == 'desktop') {
      return '${l.originLinux} · ${l.originLocalFile}';
    }
    if (ext == 'exe' || ext == 'msi') return l.originWindows;
    if (ext == 'dos' || ext == 'com' || ext == 'bat' || ext == 'bas') {
      return '${l.originDos} · DOSBox';
    }
    return l.originUnknown;
  }
}

/// Demande à l'utilisateur quel Wine utiliser (système ou version privée).
/// Retourne null si aucun Wine n'est installé ou si l'utilisateur annule.
Future<({String wineBin, InstalledRunner? runner})?> chooseWineRunner(
  BuildContext context,
) async {
  final l = AppLocalizations.of(context)!;
  final runners = await WineRunnerHelper.listInstalled();
  final wineInstalled = await WineHelper.isWineInstalled();
  final ids = <String>[
    if (wineInstalled) 'wine',
    for (final r in runners) 'runner:${r.folder}',
  ];
  if (ids.isEmpty) {
    if (!context.mounted) return null;
    final open = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(
          l.wineRequiredTitle,
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: Text(
          l.wineRequiredBody,
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              l.wineRunnersManage,
              style: TextStyle(color: YalinColors.turquoise),
            ),
          ),
        ],
      ),
    );
    if (open == true && context.mounted) {
      await showDialog<void>(
        context: context,
        builder: (_) => const _WineRunnersDialog(),
      );
    }
    return null;
  }
  var chosen = ids.first;
  if (ids.length > 1) {
    if (!context.mounted) return null;
    final c = await showDialog<String>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        backgroundColor: YalinColors.container,
        title: Text(
          l.wineRunnersTitle,
          style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
        ),
        children: [
          for (final id in ids)
            SimpleDialogOption(
              onPressed: () => Navigator.of(dialogContext).pop(id),
              child: Text(
                id == 'wine'
                    ? l.wineRunnersSystem
                    : id.substring('runner:'.length),
                style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
              ),
            ),
        ],
      ),
    );
    if (c == null) return null;
    chosen = c;
  }
  InstalledRunner? runner;
  if (chosen.startsWith('runner:')) {
    final folder = chosen.substring('runner:'.length);
    for (final r in runners) {
      if (r.folder == folder) runner = r;
    }
  }
  final wineBin = runner != null ? p.join(runner.dir, 'bin', 'wine') : 'wine';
  return (wineBin: wineBin, runner: runner);
}

// ---------------------------------------------------------------------------
// Scanner des fichiers .desktop
// ---------------------------------------------------------------------------
class DesktopFileScanner {
  static const List<String> _fieldCodes = [
    '%f', '%F', '%u', '%U', '%d', '%D',
    '%n', '%N', '%i', '%c', '%k', '%v', '%m',
  ];

  static List<String> _applicationDirectories() {
    final home = Platform.environment['HOME'] ?? '';
    return [
      '/usr/share/applications',
      if (home.isNotEmpty) p.join(home, '.local', 'share', 'applications'),
      '/var/lib/flatpak/exports/share/applications',
    ];
  }

  /// Scanne récursivement les dossiers d'applications connus et retourne
  /// la liste dédupliquée (par commande Exec) des entrées valides.
  static Future<List<AppEntry>> scanAll() async {
    final Map<String, AppEntry> uniqueByExec = {};

    for (final dirPath in _applicationDirectories()) {
      final dir = Directory(dirPath);
      if (!await dir.exists()) continue;

      List<FileSystemEntity> entities;
      try {
        entities =
            await dir.list(recursive: true, followLinks: true).toList();
      } catch (_) {
        continue;
      }

      for (final entity in entities) {
        if (entity is! File) continue;
        if (!entity.path.endsWith('.desktop')) continue;

        try {
          final entry = _parseDesktopFile(entity);
          if (entry != null) {
            uniqueByExec[entry.exec] = entry;
          }
        } catch (_) {
          // Fichier .desktop malformé : on l'ignore silencieusement.
          continue;
        }
      }
    }

    final list = uniqueByExec.values.toList();
    list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return list;
  }

  static AppEntry? _parseDesktopFile(File file) {
    final lines = file.readAsLinesSync();

    bool inDesktopEntry = false;
    String? name;
    String? exec;
    String? icon;
    String? comment;
    String? keywords;
    String? type;
    bool noDisplay = false;
    bool hidden = false;

    for (final rawLine in lines) {
      final line = rawLine.trim();
      if (line.isEmpty || line.startsWith('#')) continue;

      if (line.startsWith('[') && line.endsWith(']')) {
        inDesktopEntry = line == '[Desktop Entry]';
        continue;
      }
      if (!inDesktopEntry) continue;

      final separatorIndex = line.indexOf('=');
      if (separatorIndex == -1) continue;

      // On ne retient que la clé exacte (ex: "Name"), pas les variantes
      // localisées comme "Name[fr]".
      final key = line.substring(0, separatorIndex).trim();
      final value = line.substring(separatorIndex + 1).trim();

      switch (key) {
        case 'Name':
          name = value;
          break;
        case 'Exec':
          exec = value;
          break;
        case 'Icon':
          icon = value;
          break;
        case 'Comment':
          comment = value;
          break;
        case 'Keywords':
          keywords = value.replaceAll(';', ' ').trim();
          break;
        case 'Type':
          type = value;
          break;
        case 'NoDisplay':
          noDisplay = value.toLowerCase() == 'true';
          break;
        case 'Hidden':
          hidden = value.toLowerCase() == 'true';
          break;
      }
    }

    if (name == null || exec == null) return null;
    if (type != 'Application') return null;
    if (noDisplay || hidden) return null;

    final cleanExec = _cleanExecCommand(exec);
    if (cleanExec.isEmpty) return null;

    return AppEntry(
      name: name,
      exec: cleanExec,
      icon: icon,
      comment: comment,
      keywords: keywords,
      sourcePath: file.path,
    );
  }

  /// Supprime les marqueurs de champ (%u, %F, %f, %U, etc.) d'une commande
  /// Exec et nettoie les espaces superflus qui en résultent.
  static String _cleanExecCommand(String exec) {
    var result = exec;
    for (final code in _fieldCodes) {
      result = result.replaceAll(code, '');
    }
    return result.replaceAll(RegExp(r'\s+'), ' ').trim();
  }
}

// ---------------------------------------------------------------------------
// Résolution best-effort d'une icône .desktop vers un fichier local
// ---------------------------------------------------------------------------
class IconResolver {
  static const List<String> _sizes = [
    '256x256', '128x128', '64x64', '48x48', '32x32',
  ];
  static const List<String> _themes = ['hicolor', 'Adwaita', 'breeze'];

  /// Retourne un chemin de fichier PNG existant pour l'icône donnée, ou
  /// null si aucune correspondance locale n'a été trouvée (les icônes SVG
  /// ne sont pas résolues ici, l'UI retombe alors sur une icône générique).
  static String? resolve(String? iconField) {
    if (iconField == null || iconField.isEmpty) return null;

    if (iconField.startsWith('/')) {
      return File(iconField).existsSync() ? iconField : null;
    }

    for (final theme in _themes) {
      for (final size in _sizes) {
        final candidate = '/usr/share/icons/$theme/$size/apps/$iconField.png';
        if (File(candidate).existsSync()) return candidate;
      }
    }

    final pixmap = '/usr/share/pixmaps/$iconField.png';
    if (File(pixmap).existsSync()) return pixmap;

    return null;
  }
}

// ---------------------------------------------------------------------------
// Accès base de données
// ---------------------------------------------------------------------------
class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();

  Database? _db;

  Future<Database> get database async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final supportDir = await getApplicationSupportDirectory();
    final dbPath = p.join(supportDir.path, 'yalin.db');

    return databaseFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(
        // v2 : categorized_files. v3 : apps.source_path (chemin du
        // .desktop d'origine, nécessaire pour "Application déjà
        // installée"). v4 : table settings (clé/valeur) pour les
        // préférences (ex: clé API RAWG). onCreate ne s'exécute que sur
        // une base neuve : les bases existantes passent par onUpgrade,
        // cumulativement.
        // v8 : jeux ajoutés automatiquement (Steam/Epic), temps de jeu.
        version: 8,
        onCreate: (db, version) async {
          await _createAppsTable(db);
          await _createCategorizedFilesTable(db);
          await _createSettingsTable(db);
        },
        onUpgrade: (db, oldVersion, newVersion) async {
          if (oldVersion < 2) {
            await _createCategorizedFilesTable(db);
          }
          if (oldVersion < 3) {
            await db.execute('ALTER TABLE apps ADD COLUMN source_path TEXT');
          }
          if (oldVersion < 4) {
            await _createSettingsTable(db);
          }
          if (oldVersion < 5) {
            await _addColumnIfMissing(db, 'categorized_files', 'speed', 'TEXT');
            await _addColumnIfMissing(db, 'categorized_files', 'banner_path', 'TEXT');
          }
          if (oldVersion < 6) {
            await _addColumnIfMissing(db, 'categorized_files', 'runner', 'TEXT');
          }
          if (oldVersion < 7) {
            await _addColumnIfMissing(db, 'categorized_files', 'options', 'TEXT');
          }
          if (oldVersion < 8) {
            await _addColumnIfMissing(db, 'categorized_files', 'auto_store', 'TEXT');
            await _addColumnIfMissing(
              db,
              'categorized_files',
              'playtime_seconds',
              'INTEGER NOT NULL DEFAULT 0',
            );
            await _addColumnIfMissing(db, 'categorized_files', 'last_launched', 'TEXT');
            await _addColumnIfMissing(db, 'categorized_files', 'running_pid', 'INTEGER');
            await _addColumnIfMissing(db, 'categorized_files', 'running_since', 'INTEGER');
            await _addColumnIfMissing(db, 'categorized_files', 'running_heartbeat', 'INTEGER');
          }
        },
      ),
    );
  }

  /// Ajoute une colonne seulement si elle n'existe pas déjà (une base
  /// migrée depuis la v1 a pu recevoir la table avec le schéma récent).
  static Future<void> _addColumnIfMissing(
    Database db,
    String table,
    String column,
    String type,
  ) async {
    final info = await db.rawQuery('PRAGMA table_info($table)');
    if (!info.any((r) => r['name'] == column)) {
      await db.execute('ALTER TABLE $table ADD COLUMN $column $type');
    }
  }

  static Future<void> _createSettingsTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS settings (
        key TEXT PRIMARY KEY,
        value TEXT
      )
    ''');
  }

  Future<String?> getSetting(String key) async {
    final db = await database;
    final rows = await db.query('settings', where: 'key = ?', whereArgs: [key], limit: 1);
    return rows.isEmpty ? null : rows.first['value'] as String?;
  }

  Future<void> setSetting(String key, String value) async {
    final db = await database;
    await db.insert(
      'settings',
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<void> _createAppsTable(Database db) async {
    await db.execute('''
      CREATE TABLE apps (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        exec TEXT NOT NULL,
        icon TEXT,
        comment TEXT,
        keywords TEXT,
        source_path TEXT,
        search_text TEXT NOT NULL
      )
    ''');
    await db.execute('CREATE INDEX idx_apps_search ON apps(search_text)');
  }

  /// Fichiers importés manuellement (Ctrl+O) et catégorisés par
  /// l'utilisateur (ex: .swf -> Ruffle). Contrairement à `apps`, cette
  /// table N'EST PAS vidée au démarrage : elle persiste.
  static Future<void> _createCategorizedFilesTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS categorized_files (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        path TEXT NOT NULL UNIQUE,
        name TEXT NOT NULL,
        exec TEXT NOT NULL,
        icon TEXT,
        comment TEXT,
        keywords TEXT,
        search_text TEXT NOT NULL,
        extension TEXT NOT NULL,
        category TEXT NOT NULL,
        subcategory TEXT,
        handler TEXT NOT NULL,
        added_at TEXT NOT NULL,
        speed TEXT,
        banner_path TEXT,
        runner TEXT,
        options TEXT,
        auto_store TEXT,
        playtime_seconds INTEGER NOT NULL DEFAULT 0,
        last_launched TEXT,
        running_pid INTEGER,
        running_since INTEGER,
        running_heartbeat INTEGER
      )
    ''');
    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_categorized_search '
      'ON categorized_files(search_text)',
    );
  }

  /// Vide entièrement l'index puis réinsère la liste d'applications
  /// fraîchement scannée (garantit un index à jour à chaque démarrage).
  Future<void> rebuildIndex(List<AppEntry> apps) async {
    final db = await database;
    final batch = db.batch();
    batch.delete('apps');
    for (final app in apps) {
      batch.insert('apps', app.toMap());
    }
    await batch.commit(noResult: true);
  }

  /// Retourne les infos de catégorisation déjà connues pour ce chemin,
  /// ou null si ce fichier n'a jamais été importé.
  Future<Map<String, Object?>?> getCategorization(String path) async {
    final db = await database;
    final rows = await db.query(
      'categorized_files',
      where: 'path = ?',
      whereArgs: [path],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first;
  }

  Future<void> saveCategorizedFile({
    required String path,
    required String name,
    required String exec,
    required String comment,
    required String keywords,
    required String extension,
    required String category,
    required String subcategory,
    required String handler,
    String? icon,
    String? speed,
    String? bannerPath,
    String? runner,
    Map<String, Object?>? options,
  }) async {
    final db = await database;
    await db.insert(
      'categorized_files',
      {
        'path': path,
        'name': name,
        'exec': exec,
        'icon': icon,
        'comment': comment,
        'keywords': keywords,
        'search_text': [name, comment, keywords].join(' ').toLowerCase(),
        'extension': extension,
        'category': category,
        'subcategory': subcategory,
        'handler': handler,
        'added_at': DateTime.now().toIso8601String(),
        'speed': speed,
        'banner_path': bannerPath,
        'runner': runner,
        'options': (options == null || options.isEmpty) ? null : jsonEncode(options),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Ajoute une entrée créée automatiquement (Steam/Epic) seulement si
  /// aucun élément n'existe déjà pour ce chemin : les réglages de
  /// l'utilisateur ne sont jamais écrasés.
  Future<bool> insertAutoEntryIfMissing({
    required String path,
    required String name,
    required String exec,
    required String comment,
    required String keywords,
    required String extension,
    required String category,
    required String subcategory,
    required String handler,
    String? icon,
    String? bannerPath,
    String? runner,
    Map<String, Object?>? options,
    required String autoStore,
  }) async {
    if (await getCategorization(path) != null) return false;
    final db = await database;
    final res = await db.insert(
      'categorized_files',
      {
        'path': path,
        'name': name,
        'exec': exec,
        'icon': icon,
        'comment': comment,
        'keywords': keywords,
        'search_text': [name, comment, keywords].join(' ').toLowerCase(),
        'extension': extension,
        'category': category,
        'subcategory': subcategory,
        'handler': handler,
        'added_at': DateTime.now().toIso8601String(),
        'banner_path': bannerPath,
        'runner': runner,
        'options': (options == null || options.isEmpty) ? null : jsonEncode(options),
        'auto_store': autoStore,
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
    return res != 0;
  }

  /// Retire les entrées ajoutées automatiquement pour [store] (steam ou
  /// epic) si leur jeu n'est plus installé. Les entrées ajoutées à la
  /// main par l'utilisateur ne sont jamais touchées.
  Future<int> removeMissingAutoEntries(String store, Set<String> keepPaths) async {
    final db = await database;
    final rows = await db.query(
      'categorized_files',
      columns: ['id', 'path'],
      where: 'auto_store = ?',
      whereArgs: [store],
    );
    var removed = 0;
    for (final row in rows) {
      final path = row['path'] as String? ?? '';
      if (keepPaths.contains(path)) continue;
      await db.delete('categorized_files', where: 'id = ?', whereArgs: [row['id']]);
      removed++;
    }
    return removed;
  }

  /// Enregistre le début d'un lancement pour le suivi du temps de jeu.
  Future<void> setLaunchState(
    String path, {
    required int pid,
    required int sinceMs,
    required int heartbeatMs,
    required String lastLaunchedIso,
  }) async {
    final db = await database;
    await db.update(
      'categorized_files',
      {
        'running_pid': pid,
        'running_since': sinceMs,
        'running_heartbeat': heartbeatMs,
        'last_launched': lastLaunchedIso,
      },
      where: 'path = ?',
      whereArgs: [path],
    );
  }

  /// Le jeu tourne toujours : met à jour son dernier signe de vie.
  Future<void> touchLaunchHeartbeat(String path, int heartbeatMs) async {
    final db = await database;
    await db.update(
      'categorized_files',
      {'running_heartbeat': heartbeatMs},
      where: 'path = ?',
      whereArgs: [path],
    );
  }

  /// Le jeu est terminé : ajoute la durée mesurée au temps de jeu cumulé
  /// et efface l'état de lancement en cours.
  Future<void> finishLaunch(String path, int addSeconds) async {
    final db = await database;
    final safe = addSeconds < 0 ? 0 : addSeconds;
    await db.rawUpdate(
      'UPDATE categorized_files SET playtime_seconds = '
      'COALESCE(playtime_seconds, 0) + ?, running_pid = NULL, '
      'running_since = NULL, running_heartbeat = NULL WHERE path = ?',
      [safe, path],
    );
  }

  Future<void> clearLaunchState(String path) async {
    final db = await database;
    await db.update(
      'categorized_files',
      {
        'running_pid': null,
        'running_since': null,
        'running_heartbeat': null,
      },
      where: 'path = ?',
      whereArgs: [path],
    );
  }

  /// Toute la bibliothèque (éléments importés), triée comme la liste
  /// principale.
  Future<List<AppEntry>> listLibrary() async {
    final db = await database;
    final rows = await db.query(
      'categorized_files',
      orderBy: 'category COLLATE NOCASE ASC, subcategory COLLATE NOCASE ASC, '
          'name COLLATE NOCASE ASC',
    );
    return rows.map(AppEntry.fromMap).toList();
  }

  /// Modifie nom, catégorie, sous-catégorie et commande d'un élément, en
  /// recalculant le commentaire, les mots-clés et le texte de recherche.
  Future<void> updateEntryFields(
    AppEntry entry, {
    required String name,
    required String category,
    required String subcategory,
    required String exec,
  }) async {
    final path = entry.path;
    if (path == null) return;
    final db = await database;
    final comment = subcategory.isNotEmpty ? '$category · $subcategory' : category;
    final keywords = '$category $subcategory ${entry.extension ?? ''} ${entry.handler ?? ''}';
    await db.update(
      'categorized_files',
      {
        'name': name,
        'exec': exec,
        'comment': comment,
        'keywords': keywords,
        'search_text': [name, comment, keywords].join(' ').toLowerCase(),
        'category': category,
        'subcategory': subcategory,
      },
      where: 'path = ?',
      whereArgs: [path],
    );
  }

  /// Change la catégorie de plusieurs éléments à la fois.
  Future<void> setCategoryFor(
    List<AppEntry> entries,
    String category,
    String subcategory,
  ) async {
    for (final e in entries) {
      await updateEntryFields(
        e,
        name: e.name,
        category: category,
        subcategory: subcategory,
        exec: e.exec,
      );
    }
  }

  /// Retire des éléments de la bibliothèque (jamais leurs fichiers).
  Future<void> deleteEntries(List<String> paths) async {
    final db = await database;
    for (final path in paths) {
      await db.delete('categorized_files', where: 'path = ?', whereArgs: [path]);
    }
  }

  /// Met à jour les réglages d'un élément déjà importé (identifié par
  /// son chemin) : vitesse, image de bannière, et commande si besoin.
  Future<void> updateEntryExtras(
    String path, {
    String? speed,
    String? bannerPath,
    bool clearBanner = false,
    String? exec,
    String? runner,
    bool updateRunner = false,
    Map<String, Object?>? options,
  }) async {
    final db = await database;
    final values = <String, Object?>{
      if (exec != null) 'exec': exec,
      if (updateRunner) 'runner': runner,
      if (options != null) 'options': options.isEmpty ? null : jsonEncode(options),
      if (speed != null) 'speed': speed,
      if (bannerPath != null) 'banner_path': bannerPath,
      if (clearBanner) 'banner_path': null,
    };
    if (values.isEmpty) return;
    await db.update('categorized_files', values, where: 'path = ?', whereArgs: [path]);
  }

  /// Recherche dans les résultats visibles à l'utilisateur : UNIQUEMENT
  /// les fichiers/applications qu'il a explicitement importés et
  /// catégorisés (Ctrl+O). Le scan système (`apps`) n'est plus affiché
  /// automatiquement — voir searchInstalledApps() pour y accéder via le
  /// picker "Application déjà installée".
  Future<List<AppEntry>> search(String query) async {
    final db = await database;
    final trimmed = query.trim().toLowerCase();

    const orderBy = 'category COLLATE NOCASE ASC, '
        'subcategory COLLATE NOCASE ASC, '
        'name COLLATE NOCASE ASC';

    List<Map<String, Object?>> rows;
    if (trimmed.isEmpty) {
      rows = await db.query(
        'categorized_files',
        orderBy: orderBy,
        limit: 100,
      );
    } else {
      rows = await db.query(
        'categorized_files',
        where: 'search_text LIKE ?',
        whereArgs: ['%$trimmed%'],
        orderBy: orderBy,
        limit: 100,
      );
    }

    final results = rows.map(AppEntry.fromMap).toList();
    if (trimmed.isNotEmpty) _sortByRelevance(results, trimmed);
    return results;
  }

  /// Recherche dans le réservoir scanné (`apps`, non affiché
  /// directement) : alimente le picker "Application déjà installée".
  Future<List<AppEntry>> searchInstalledApps(String query) async {
    final db = await database;
    final trimmed = query.trim().toLowerCase();

    List<Map<String, Object?>> rows;
    if (trimmed.isEmpty) {
      rows = await db.query(
        'apps',
        orderBy: 'name COLLATE NOCASE ASC',
        limit: 100,
      );
    } else {
      rows = await db.query(
        'apps',
        where: 'search_text LIKE ?',
        whereArgs: ['%$trimmed%'],
        orderBy: 'name COLLATE NOCASE ASC',
        limit: 100,
      );
    }

    final results = rows.map(AppEntry.fromMap).toList();
    _sortByRelevance(results, trimmed);
    return results;
  }

  void _sortByRelevance(List<AppEntry> results, String trimmed) {
    if (trimmed.isEmpty) return;
    // Priorise les noms qui commencent directement par la requête.
    results.sort((a, b) {
      final aStarts = a.name.toLowerCase().startsWith(trimmed) ? 0 : 1;
      final bStarts = b.name.toLowerCase().startsWith(trimmed) ? 0 : 1;
      if (aStarts != bStarts) return aStarts - bStarts;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
  }

  Future<void> close() async {
    final db = _db;
    if (db != null) {
      await db.close();
      _db = null;
    }
  }
}

// ---------------------------------------------------------------------------
// Écran principal du launcher
// ---------------------------------------------------------------------------
/// Une ligne de la liste de résultats : soit un en-tête de catégorie,
/// soit une entrée d'application. Les deux partagent la même hauteur
/// (_itemHeight) pour garder un calcul de défilement simple.
sealed class _DisplayRow {}

class _HeaderRow extends _DisplayRow {
  final String label;
  _HeaderRow(this.label);
}

class _EntryRow extends _DisplayRow {
  final AppEntry entry;
  final int resultIndex; // Index dans _results (pour la sélection clavier).
  _EntryRow(this.entry, this.resultIndex);
}

/// Résultat venu du catalogue en ligne Lutris (pas encore dans la
/// bibliothèque locale).
class _LutrisRow extends _DisplayRow {
  final LutrisGame game;
  _LutrisRow(this.game);
}

class LauncherScreen extends StatefulWidget {
  const LauncherScreen({super.key});

  @override
  State<LauncherScreen> createState() => _LauncherScreenState();
}

/// Dialogue de sélection parmi les applications détectées par le scan
/// système (jamais affichées directement dans la recherche principale).
/// StatefulWidget dédié (plutôt que StatefulBuilder) pour pouvoir charger
/// la liste initiale proprement via initState, sans déclencher setState
/// pendant un build.
class _InstalledAppPickerDialog extends StatefulWidget {
  const _InstalledAppPickerDialog();

  @override
  State<_InstalledAppPickerDialog> createState() =>
      _InstalledAppPickerDialogState();
}

class _InstalledAppPickerDialogState extends State<_InstalledAppPickerDialog> {
  final TextEditingController _controller = TextEditingController();
  List<AppEntry> _results = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _runSearch('');
  }

  Future<void> _runSearch(String query) async {
    setState(() => _loading = true);
    final results = await AppDatabase.instance.searchInstalledApps(query);
    if (!mounted) return;
    setState(() {
      _results = results;
      _loading = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(
        l.installedAppTitle,
        style: TextStyle(color: YalinColors.textPrimary),
      ),
      content: SizedBox(
        width: 420,
        height: 380,
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              style: TextStyle(color: YalinColors.textPrimary),
              decoration: InputDecoration(
                hintText: l.searchPlaceholder,
                hintStyle: TextStyle(color: YalinColors.textSecondary),
              ),
              onChanged: _runSearch,
            ),
            const SizedBox(height: 10),
            Expanded(
              child: _loading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: YalinColors.turquoise,
                      ),
                    )
                  : _results.isEmpty
                      ? Center(
                          child: Text(
                            l.noAppFound,
                            style: TextStyle(color: YalinColors.textSecondary),
                          ),
                        )
                      : ListView.builder(
                          itemCount: _results.length,
                          itemBuilder: (context, index) {
                            final entry = _results[index];
                            return ListTile(
                              title: Text(
                                entry.name,
                                style: TextStyle(color: YalinColors.textPrimary),
                              ),
                              subtitle: entry.comment != null
                                  ? Text(
                                      entry.comment!,
                                      style: TextStyle(
                                        color: YalinColors.textSecondary,
                                      ),
                                    )
                                  : null,
                              onTap: () => Navigator.of(context).pop(entry),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
      ],
    );
  }
}

/// Petite étiquette de magasin (GOG, Steam, Epic Games, EA…).
class _LutrisStoreBadge extends StatelessWidget {
  final String label;
  const _LutrisStoreBadge(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
      decoration: BoxDecoration(
        color: YalinColors.turquoise.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: YalinColors.turquoise.withValues(alpha: 0.45),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: YalinColors.turquoise,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Recherche live dans le catalogue public Lutris (lutris.net/api/games).
class _LutrisGamePickerDialog extends StatefulWidget {
  const _LutrisGamePickerDialog();

  @override
  State<_LutrisGamePickerDialog> createState() =>
      _LutrisGamePickerDialogState();
}

class _LutrisGamePickerDialogState extends State<_LutrisGamePickerDialog> {
  final TextEditingController _controller = TextEditingController();
  List<LutrisGame> _results = [];
  bool _loading = false;
  bool _searched = false;
  Timer? _debounce;
  int _searchToken = 0;

  Future<void> _runSearch(String query, int token) async {
    final results = await LutrisHelper.searchGames(query);
    if (!mounted || token != _searchToken) return;
    setState(() {
      _results = results;
      _loading = false;
      _searched = true;
    });
  }

  /// Recherche au fil de la frappe (délai court pour éviter une requête
  /// à chaque lettre). Les réponses anciennes sont ignorées.
  void _onChanged(String value) {
    _debounce?.cancel();
    final query = value.trim();
    final token = ++_searchToken;
    if (query.length < 2) {
      setState(() {
        _results = [];
        _loading = false;
        _searched = false;
      });
      return;
    }
    setState(() {
      _loading = true;
      _searched = true;
    });
    _debounce = Timer(const Duration(milliseconds: 350), () {
      _runSearch(query, token);
    });
  }

  void _submit(String value) {
    _debounce?.cancel();
    final query = value.trim();
    final token = ++_searchToken;
    if (query.isEmpty) {
      setState(() {
        _results = [];
        _loading = false;
        _searched = false;
      });
      return;
    }
    setState(() {
      _loading = true;
      _searched = true;
    });
    _runSearch(query, token);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(l.lutrisGameTitle, style: TextStyle(color: YalinColors.textPrimary)),
      content: SizedBox(
        width: 420,
        height: 380,
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              style: TextStyle(color: YalinColors.textPrimary),
              decoration: InputDecoration(
                hintText: l.lutrisSearchHint,
                hintStyle: TextStyle(color: YalinColors.textSecondary),
              ),
              onChanged: _onChanged,
              onSubmitted: _submit,
            ),
            const SizedBox(height: 10),
            Expanded(
              child: _loading
                  ? Center(
                      child: CircularProgressIndicator(color: YalinColors.turquoise),
                    )
                  : !_searched
                      ? Center(
                          child: Text(
                            l.typeToSearchLutris,
                            style: TextStyle(color: YalinColors.textSecondary),
                          ),
                        )
                      : _results.isEmpty
                          ? Center(
                              child: Text(l.noLutrisGameFound, style: TextStyle(color: YalinColors.textSecondary)),
                            )
                          : ListView.builder(
                              itemCount: _results.length,
                              itemBuilder: (context, index) {
                                final game = _results[index];
                                return ListTile(
                                  title: Text(game.name, style: TextStyle(color: YalinColors.textPrimary)),
                                  subtitle: Wrap(
                                    spacing: 6,
                                    runSpacing: 4,
                                    crossAxisAlignment: WrapCrossAlignment.center,
                                    children: [
                                      Text(game.slug, style: TextStyle(color: YalinColors.textSecondary, fontSize: 11)),
                                      for (final store in game.stores) _LutrisStoreBadge(store),
                                    ],
                                  ),
                                  onTap: () => Navigator.of(context).pop(game),
                                );
                              },
                            ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop('offline'),
          child: Text(
            l.offlineImportButton,
            style: TextStyle(color: YalinColors.turquoise),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
      ],
    );
  }
}

/// Choix de la version/magasin Lutris (GOG, Steam, Epic Games, EA…)
/// avant l'installation.
class _LutrisVersionDialog extends StatefulWidget {
  final LutrisGame game;
  const _LutrisVersionDialog({required this.game});

  @override
  State<_LutrisVersionDialog> createState() => _LutrisVersionDialogState();
}

class _LutrisVersionDialogState extends State<_LutrisVersionDialog> {
  List<LutrisInstaller>? _installers;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final installers = await LutrisHelper.fetchInstallers(widget.game.slug);
    if (!mounted) return;
    setState(() => _installers = installers);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final installers = _installers;
    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(
        l.lutrisChooseVersionTitle,
        style: TextStyle(color: YalinColors.textPrimary),
      ),
      content: SizedBox(
        width: 420,
        height: 300,
        child: installers == null
            ? Center(
                child: CircularProgressIndicator(color: YalinColors.turquoise),
              )
            : installers.isEmpty
                ? Center(
                    child: Text(
                      l.lutrisNoVersionFound,
                      style: TextStyle(color: YalinColors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                  )
                : ListView.builder(
                    itemCount: installers.length,
                    itemBuilder: (context, index) {
                      final installer = installers[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          installer.name,
                          style: TextStyle(color: YalinColors.textPrimary),
                        ),
                        subtitle: Wrap(
                          spacing: 6,
                          runSpacing: 2,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (installer.store != installer.name)
                              _LutrisStoreBadge(installer.store),
                            if (installer.runner.isNotEmpty)
                              Text(
                                installer.runner,
                                style: TextStyle(
                                  color: YalinColors.textSecondary,
                                  fontSize: 11,
                                ),
                              ),
                          ],
                        ),
                        onTap: () => Navigator.of(context).pop(
                          LutrisGame(
                            widget.game.name,
                            widget.game.slug,
                            stores: widget.game.stores,
                            installerSlug: installer.slug,
                            store: installer.store,
                          ),
                        ),
                      );
                    },
                  ),
      ),
      actions: [
        if (installers != null && installers.isEmpty)
          TextButton(
            onPressed: () => Navigator.of(context).pop(widget.game),
            child: Text(
              l.lutrisUseDefaultVersion,
              style: TextStyle(color: YalinColors.turquoise),
            ),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
      ],
    );
  }
}

/// Dialogue de catégorisation (Jeux/Utilitaire + sous-catégorie), avec
/// suggestion automatique de genre via RAWG quand une clé API est
/// réglée et que la catégorie "Jeux" est sélectionnée. Échec RAWG
/// toujours silencieux pour l'utilisateur, sauf proposition d'un lien
/// pour vérifier la clé si elle semble ne plus fonctionner.
class _CategorizeDialog extends StatefulWidget {
  final String suggestion;
  final String? itemName;
  final String? rawgApiKey;
  final bool canIsolate; // Propose "garder les données dans le dossier".
  final String? optionsKind; // 'sh' ou 'swf' : réglages de lancement affichés
  final Map<String, Object?> initialOptions;
  final List<String> nearbyImages; // Images du dossier proposées pour la bannière
  final String? fileType, origin;
  const _CategorizeDialog({
    required this.suggestion,
    this.itemName,
    this.rawgApiKey,
    this.canIsolate = false,
    this.optionsKind,
    this.initialOptions = const <String, Object?> {},
    this.nearbyImages = const <String>[],
    this.fileType,
    this.origin,
  });

  @override
  State<_CategorizeDialog> createState() => _CategorizeDialogState();
}

class _CategorizeDialogState extends State<_CategorizeDialog> {
  String _category = 'Jeux';
  final _subcategoryController = TextEditingController();
  bool _createDesktopEntry = false;
  bool _createBundle = false;
  bool _isolate = false;
  bool _searchImages = false;
  String? _selectedBanner;
  late Map<String, Object?> _options;

  bool _rawgLoading = false;
  bool _rawgAttempted = false;
  List<String>? _rawgGenres;
  bool _rawgFailedWithKey = false;

  @override
  void initState() {
    super.initState();
    _options = Map<String, Object?>.of(widget.initialOptions);
    _searchImages = true;
    _selectedBanner =
        widget.nearbyImages.isNotEmpty ? widget.nearbyImages.first : null;
    if (_category == 'Jeux') _tryRawgLookup();
  }

  Future<void> _tryRawgLookup() async {
    final key = widget.rawgApiKey;
    final name = widget.itemName;
    if (key == null || key.isEmpty || name == null || name.isEmpty) return;
    if (_rawgAttempted) return;

    setState(() => _rawgLoading = true);
    final result = await RawgHelper.suggestGenres(name, key);
    if (!mounted) return;
    setState(() {
      _rawgLoading = false;
      _rawgAttempted = true;
      _rawgGenres = result.genres;
      _rawgFailedWithKey = result.genres == null && result.keyWasConfigured;
    });
  }

  @override
  void dispose() {
    _subcategoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(
        widget.suggestion,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 15),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.fileType != null || widget.origin != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: YalinColors.surface,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.fileType != null)
                      Text(
                        '${l.labelFileType}: ${widget.fileType}',
                        style: TextStyle(color: YalinColors.textPrimary, fontSize: 12.5),
                      ),
                    if (widget.origin != null)
                      Text(
                        '${l.labelOrigin}: ${widget.origin}',
                        style: TextStyle(
                          color: YalinColors.textSecondary,
                          fontSize: 12.5,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            Text(l.categoryLabel, style: TextStyle(color: YalinColors.textSecondary)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: Text(l.categoryGames),
                  selected: _category == 'Jeux',
                  onSelected: (_) {
                    SoundHelper.play(SoundCue.click);
                    setState(() => _category = 'Jeux');
                    _tryRawgLookup();
                  },
                ),
                ChoiceChip(
                  label: Text(l.categoryUtility),
                  selected: _category == 'Utilitaire',
                  onSelected: (_) {
                    SoundHelper.play(SoundCue.click);
                    setState(() => _category = 'Utilitaire');
                  },
                ),
              ],
            ),
            if (_category == 'Jeux' && widget.rawgApiKey != null && widget.rawgApiKey!.isNotEmpty) ...[
              const SizedBox(height: 10),
              if (_rawgLoading)
                Row(
                  children: [
                    SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 2, color: YalinColors.turquoise)),
                    const SizedBox(width: 8),
                    Text(l.rawgSearching, style: TextStyle(color: YalinColors.textSecondary, fontSize: 11.5)),
                  ],
                )
              else if (_rawgGenres != null && _rawgGenres!.isNotEmpty) ...[
                Text(l.rawgSuggestedGenre, style: TextStyle(color: YalinColors.textSecondary, fontSize: 11.5)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  children: _rawgGenres!.take(4).map((g) => ActionChip(
                        label: Text(g, style: const TextStyle(fontSize: 12)),
                        onPressed: () => setState(() => _subcategoryController.text = g),
                      )).toList(),
                ),
                TextButton(
                  onPressed: () => SystemHelper.openUrl(RawgHelper.siteUrl),
                  style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 0), tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                  child: Text(l.rawgCredit, style: TextStyle(color: YalinColors.textSecondary, fontSize: 11)),
                ),
              ] else if (_rawgFailedWithKey)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l.rawgUnreachable,
                        style: TextStyle(color: YalinColors.textSecondary, fontSize: 11.5),
                      ),
                    ),
                    TextButton(
                      onPressed: () => SystemHelper.openUrl(RawgHelper.apiDocsUrl),
                      style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 0)),
                      child: Text(l.checkMyKey, style: TextStyle(color: YalinColors.turquoise, fontSize: 11.5)),
                    ),
                  ],
                ),
            ],
            const SizedBox(height: 14),
            TextField(
              controller: _subcategoryController,
              style: TextStyle(color: YalinColors.textPrimary),
              decoration: InputDecoration(
                labelText: l.subcategoryLabel,
                labelStyle: TextStyle(color: YalinColors.textSecondary),
              ),
            ),
            if (widget.optionsKind != null) ...[
              const SizedBox(height: 14),
              LaunchOptionsEditor(
                kind: widget.optionsKind!,
                initial: widget.initialOptions,
                onChanged: (o) => _options = o,
              ),
            ],
            if (widget.nearbyImages.isNotEmpty) ...[
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: YalinColors.turquoise,
                title: Text(
                  l.searchImagesLabel,
                  style: TextStyle(color: YalinColors.textPrimary, fontSize: 13.5),
                ),
                value: _searchImages,
                onChanged: (v) => setState(() {
                  _searchImages = v ?? false;
                  if (_searchImages && _selectedBanner == null) {
                    _selectedBanner = widget.nearbyImages.first;
                  }
                }),
              ),
              if (_searchImages) ...[
                Text(
                  l.bannerFromFolderTitle,
                  style: TextStyle(
                    color: YalinColors.textSecondary,
                    fontSize: 11.5,
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 92,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: widget.nearbyImages.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, i) {
                      final path = widget.nearbyImages[i];
                      final selected = _selectedBanner == path;
                      return GestureDetector(
                        onTap: () =>
                            setState(() => _selectedBanner = path),
                        child: Container(
                          width: 145,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: selected
                                  ? YalinColors.turquoise
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Image.file(
                            File(path),
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) => Container(
                              color: YalinColors.surface,
                              child: Icon(
                                Icons.broken_image_outlined,
                                color: YalinColors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
            const SizedBox(height: 8),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: YalinColors.turquoise,
              title: Text(l.createDesktopEntryLabel, style: TextStyle(color: YalinColors.textPrimary, fontSize: 13.5)),
              value: _createDesktopEntry,
              onChanged: (v) => setState(() => _createDesktopEntry = v ?? false),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: YalinColors.turquoise,
              title: Text(l.createBundleLabel, style: TextStyle(color: YalinColors.textPrimary, fontSize: 13.5)),
              value: _createBundle,
              onChanged: (v) => setState(() => _createBundle = v ?? false),
            ),
            if (widget.canIsolate)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: YalinColors.turquoise,
                title: Text(l.isolateDataLabel, style: TextStyle(color: YalinColors.textPrimary, fontSize: 13.5)),
                value: _isolate,
                onChanged: (v) => setState(() => _isolate = v ?? false),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop({
            'category': _category,
            'subcategory': _subcategoryController.text.trim(),
            'createDesktopEntry': _createDesktopEntry,
            'createBundle': _createBundle,
            'isolate': _isolate,
            'options': _options,
            'searchImages': _searchImages,
            'bannerSource': _searchImages ? _selectedBanner : null,
          }),
          child: Text(l.validate, style: TextStyle(color: YalinColors.turquoise)),
        ),
      ],
    );
  }
}

/// Gestion des versions privées de Wine : versions installées, téléchargement
/// de nouvelles versions (avec progression), suppression.
class _WineRunnersDialog extends StatefulWidget {
  const _WineRunnersDialog();

  @override
  State<_WineRunnersDialog> createState() => _WineRunnersDialogState();
}

class _WineRunnersDialogState extends State<_WineRunnersDialog> {
  List<InstalledRunner> _installed = [];
  List<RemoteRunner>? _available;
  bool _fetching = true;
  bool _fetchFailed = false;
  bool _staging = false;
  String? _busyFolder; // Installation en cours (identifiant du dossier)
  String _phase = '';
  double? _progress;
  int _lastPercent = -1;
  String? _failedName;

  @override
  void initState() {
    super.initState();
    _reload();
    _fetch();
  }

  Future<void> _reload() async {
    final list = await WineRunnerHelper.listInstalled();
    if (mounted) setState(() => _installed = list);
  }

  Future<void> _fetch() async {
    final list = await WineRunnerHelper.fetchAvailable();
    if (!mounted) return;
    setState(() {
      _available = list;
      _fetching = false;
      _fetchFailed = list == null;
    });
  }

  Future<void> _install(RemoteRunner r) async {
    setState(() {
      _busyFolder = r.folder;
      _phase = 'download';
      _progress = 0;
      _lastPercent = -1;
      _failedName = null;
    });
    final ok = await WineRunnerHelper.install(r, (phase, progress) {
      if (!mounted) return;
      final percent = ((progress ?? 0) * 100).floor();
      // On ne redessine que si la phase ou le pourcentage change.
      if (phase == _phase && percent == _lastPercent) return;
      _lastPercent = percent;
      setState(() {
        _phase = phase;
        _progress = progress;
      });
    });
    if (!mounted) return;
    setState(() {
      _busyFolder = null;
      if (!ok) _failedName = r.label;
    });
    await _reload();
  }

  Future<void> _delete(InstalledRunner r) async {
    await WineRunnerHelper.remove(r);
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final sectionStyle = TextStyle(
      color: YalinColors.turquoise,
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.8,
    );
    final greyStyle = TextStyle(color: YalinColors.textSecondary, fontSize: 12, height: 1.4);
    final available = (_available ?? const <RemoteRunner>[])
        .where((r) => r.staging == _staging)
        .take(15)
        .toList();
    final installedFolders = _installed.map((r) => r.folder).toSet();

    Widget busyLine() {
      final label = _phase == 'download'
          ? l.wineRunnersDownloading(((_progress ?? 0) * 100).round())
          : _phase == 'verify'
              ? l.wineRunnersVerifying
              : l.wineRunnersExtracting;
      return Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(
          children: [
            SizedBox(
              width: 90,
              child: LinearProgressIndicator(
                value: _phase == 'download' ? _progress : null,
                minHeight: 3,
                color: YalinColors.turquoise,
              ),
            ),
            const SizedBox(width: 8),
            Text(label, style: greyStyle),
          ],
        ),
      );
    }

    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(l.wineRunnersTitle, style: TextStyle(color: YalinColors.textPrimary)),
      content: SizedBox(
        width: 440,
        height: 440,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.wineRunnersHint, style: greyStyle),
              const SizedBox(height: 14),
              Text(l.wineRunnersInstalled, style: sectionStyle),
              const SizedBox(height: 4),
              if (_installed.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(l.wineRunnersNoneInstalled, style: greyStyle),
                )
              else
                for (final r in _installed)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(r.label, style: TextStyle(color: YalinColors.textPrimary)),
                    trailing: IconButton(
                      icon: Icon(Icons.delete_outline, size: 18, color: YalinColors.textSecondary),
                      tooltip: l.wineRunnersDeleteTooltip,
                      onPressed: _busyFolder != null ? null : () => _delete(r),
                    ),
                  ),
              const SizedBox(height: 14),
              Text(l.wineRunnersAvailable, style: sectionStyle),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Wine'),
                    selected: !_staging,
                    onSelected: (_) => setState(() => _staging = false),
                  ),
                  ChoiceChip(
                    label: const Text('Wine Staging'),
                    selected: _staging,
                    onSelected: (_) => setState(() => _staging = true),
                  ),
                ],
              ),
              if (_failedName != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    l.wineRunnersInstallFailed(_failedName!),
                    style: TextStyle(color: YalinColors.warning, fontSize: 12),
                  ),
                ),
              const SizedBox(height: 6),
              if (_fetching)
                Row(
                  children: [
                    SizedBox(
                      width: 12,
                      height: 12,
                      child: CircularProgressIndicator(strokeWidth: 2, color: YalinColors.turquoise),
                    ),
                    const SizedBox(width: 8),
                    Text(l.wineRunnersFetching, style: greyStyle),
                  ],
                )
              else if (_fetchFailed)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l.wineRunnersFetchFailed,
                        style: TextStyle(color: YalinColors.warning, fontSize: 12),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.refresh, size: 18, color: YalinColors.turquoise),
                      onPressed: () {
                        setState(() {
                          _fetching = true;
                          _fetchFailed = false;
                        });
                        _fetch();
                      },
                    ),
                  ],
                )
              else
                for (final r in available)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(r.label, style: TextStyle(color: YalinColors.textPrimary)),
                    subtitle: _busyFolder == r.folder
                        ? busyLine()
                        : Text(
                            '${(r.sizeBytes / 1e6).round()} MB',
                            style: TextStyle(color: YalinColors.textSecondary, fontSize: 11),
                          ),
                    trailing: _busyFolder == r.folder
                        ? null
                        : installedFolders.contains(r.folder)
                            ? Text(
                                l.wineRunnersInstalledBadge,
                                style: TextStyle(color: YalinColors.turquoise, fontSize: 12),
                              )
                            : TextButton(
                                onPressed: _busyFolder != null ? null : () => _install(r),
                                child: Text(l.install, style: TextStyle(color: YalinColors.turquoise)),
                              ),
                  ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.close),
        ),
      ],
    );
  }
}

class _LauncherScreenState extends State<LauncherScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  /// Canal vers linux/my_application.cc : 'hide' masque la fenêtre native
  /// (mode résident, process conservé) ; 'shown' est envoyé par le natif
  /// quand la fenêtre redevient visible, pour réinitialiser l'UI.
  static const MethodChannel _windowChannel = MethodChannel('yalin/window');

  static const double _itemHeight = 56.0;

  List<AppEntry> _results = [];
  List<_DisplayRow> _displayRows = [];
  List<LutrisGame> _lutrisResults = [];
  int _lutrisToken = 0;
  int _selectedIndex = 0;
  bool _isIndexing = true;
  String? _errorMessage;

  /// Regroupe _results par catégorie/sous-catégorie en insérant des
  /// en-têtes. À appeler à chaque fois que _results change.
  void _rebuildDisplayRows() {
    final l = AppLocalizations.of(context)!;
    final rows = <_DisplayRow>[];
    String? lastKey;
    for (int i = 0; i < _results.length; i++) {
      final entry = _results[i];
      final key = '${entry.category ?? ''}|${entry.subcategory ?? ''}';
      if (key != lastKey) {
        // Valeurs canoniques stockées en base ('Jeux'/'Utilitaire') :
        // seul l'affichage est traduit.
        final rawCategory = entry.category ?? '';
        final category = rawCategory.isEmpty
            ? l.noCategory
            : rawCategory == 'Jeux'
                ? l.categoryGames
                : rawCategory == 'Utilitaire'
                    ? l.categoryUtility
                    : rawCategory;
        final label = (entry.subcategory?.isNotEmpty ?? false)
            ? '$category · ${entry.subcategory}'
            : category;
        rows.add(_HeaderRow(label));
        lastKey = key;
      }
      rows.add(_EntryRow(entry, i));
    }
    if (_lutrisResults.isNotEmpty) {
      rows.add(_HeaderRow(l.lutrisOnlineSection));
      for (final game in _lutrisResults) {
        rows.add(_LutrisRow(game));
      }
    }
    _displayRows = rows;
  }

  /// Nombre d'en-têtes de section situés avant l'entrée d'index
  /// [resultIndex] dans _results — nécessaire pour calculer la bonne
  /// position de défilement (les en-têtes décalent tout vers le bas).
  int _headersBeforeResultIndex(int resultIndex) {
    var count = 0;
    for (final row in _displayRows) {
      if (row is _EntryRow && row.resultIndex == resultIndex) break;
      if (row is _HeaderRow) count++;
    }
    return count;
  }

  @override
  void initState() {
    super.initState();
    // Interception clavier globale : garantit que Haut/Bas/Entrée/Échap
    // fonctionnent même si le TextField a le focus.
    HardwareKeyboard.instance.addHandler(_onHardwareKeyEvent);
    _windowChannel.setMethodCallHandler(_handleNativeMethodCall);
    appLocale.addListener(_onLocaleChanged);
    GamepadNav.isLauncherCurrent =
        () => mounted && (ModalRoute.of(context)?.isCurrent ?? false);
    GamepadNav.onLauncherMove = (dx, dy) {
      if (dy != 0) _moveSelection(dy);
    };
    GamepadNav.onLauncherConfirm = _launchSelected;
    GamepadNav.onLauncherBack = _onEscape;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchFocusNode.requestFocus();
    });
    _initialize();
  }

  /// La langue vient de changer : les en-têtes de catégorie (calculés à la
  /// construction de la liste) sont recalculés une fois l'interface
  /// retraduite.
  void _onLocaleChanged() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(_rebuildDisplayRows);
    });
  }

  /// Appelé depuis le natif (my_application.cc) quand la fenêtre
  /// redevient visible après avoir été masquée.
  Future<dynamic> _handleNativeMethodCall(MethodCall call) async {
    if (call.method == 'shown') {
      _resetOnShow();
    } else if (call.method == 'openFile' && call.arguments is String) {
      // Fichier transmis via "Ouvrir avec Yalın" pendant que Yalın tourne.
      // ignore: unawaited_futures
      _handleFilePath(call.arguments as String);
    }
    return null;
  }

  /// Récupère les fichiers reçus avant que Dart soit prêt (lancement via
  /// "Ouvrir avec Yalın") et signale au natif que les suivants peuvent
  /// être poussés directement ('openFile').
  Future<void> _fetchStartupFiles() async {
    try {
      final list = await _windowChannel.invokeMethod<List<dynamic>>('takePendingFiles');
      for (final f in list ?? const <dynamic>[]) {
        if (f is String && mounted) await _handleFilePath(f);
      }
    } catch (_) {
      // Ancien runner natif sans cette méthode : rien à récupérer.
    }
  }

  void _resetOnShow() {
    _searchController.clear();
    setState(() {
      _selectedIndex = 0;
    });
    _onQueryChanged('');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchFocusNode.requestFocus();
    });
  }

  Future<void> _initialize() async {
    try {
      // Style de fenêtre et langue enregistrés (ouvre aussi la base).
      await WindowController.loadSavedSettings();
      await SoundHelper.init();
      final apps = await DesktopFileScanner.scanAll();
      await AppDatabase.instance.rebuildIndex(apps);
      final initial = await AppDatabase.instance.search('');
      if (!mounted) return;
      setState(() {
        _results = initial;
        _rebuildDisplayRows();
        _isIndexing = false;
      });
      // Mise à jour Ruffle en arrière-plan (une fois par lancement du
      // process) : ni attendue ni bloquante, échoue silencieusement.
      // ignore: unawaited_futures
      RuffleUpdater.checkAndUpdateInBackground();
      // Téléchargement / mise à jour silencieuse de gogdl (GOG.com).
      // ignore: unawaited_futures
      GogHelper.checkAndUpdateInBackground();
      // Bannières manquantes des jeux déjà installés (Steam, sans clé).
      // ignore: unawaited_futures
      _backfillMissingBanners();
      // Suivi du temps de jeu (si activé) : reprend les lancements en cours.
      // ignore: unawaited_futures
      PlaytimeTracker.init();
      // Jeux Steam/Epic automatiques et mises à jour des jeux (si activés).
      // ignore: unawaited_futures
      _syncAutoStoresAndUpdates();
      // Vérification (jamais installation automatique — sudo requis)
      // des mises à jour Wine/ScummVM.
      // ignore: unawaited_futures
      _fetchStartupFiles();
      if ((await AppDatabase.instance.getSetting('check_updates')) != 'false') {
        // ignore: unawaited_futures
        _checkDependencyUpdates();
        // ignore: unawaited_futures
        _checkYalinUpdate();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _isIndexing = false;
      });
    }
  }

  /// Synchronise les jeux Steam/Epic installés (si l'utilisateur a activé
  /// ces fonctions dans Paramètres), puis vérifie les mises à jour des jeux
  /// (si activé). Sans réglage activé, ne fait rien.
  Future<void> _syncAutoStoresAndUpdates() async {
    try {
      final db = AppDatabase.instance;
      final steamAuto = await db.getSetting('steam_auto') == 'true';
      final epicAuto = await db.getSetting('epic_auto') == 'true';
      if (steamAuto || epicAuto) {
        final result = await AutoStoreSync.sync();
        if ((result.added > 0 || result.removed > 0) && mounted) {
          await _onQueryChanged(_searchController.text);
        }
      }
      if (await db.getSetting('check_game_updates') == 'true') {
        final entries = await AppDatabase.instance.listLibrary();
        await GameUpdateChecker.checkInBackground(entries);
        if (mounted) setState(() {});
      }
    } catch (_) {}
  }

  /// Vérifie silencieusement si une nouvelle version de Yalın est publiée
  /// et la télécharge en arrière-plan, sans rien demander. Elle s'active
  /// toute seule au prochain lancement.
  Future<void> _checkYalinUpdate() async {
    await YalinUpdater.autoUpdateInBackground();
  }

  /// Vérifie silencieusement les mises à jour Wine/ScummVM disponibles.
  /// Contrairement à Ruffle (copie privée), ce sont des paquets système
  /// qui demandent sudo — jamais appliqué automatiquement, juste proposé.
  Future<void> _checkDependencyUpdates() async {
    final family = await SystemHelper.detectDistroFamily();
    final updates = <String>[];
    final winePkg = await WineHelper.checkForUpdate(family);
    if (winePkg != null) updates.add(winePkg);
    final scummvmPkg = await ScummVmHelper.checkForUpdate(family);
    if (scummvmPkg != null) updates.add(scummvmPkg);

    if (updates.isEmpty || !mounted) return;
    final l = AppLocalizations.of(context)!;

    final proceed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        title: Text(l.updatesAvailableTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Text(
          l.updatesAvailableBody(updates.join(', ')),
          style: TextStyle(color: YalinColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.later),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.update, style: TextStyle(color: YalinColors.turquoise)),
          ),
        ],
      ),
    );

    if (proceed == true) {
      final pkgs = updates.join(' ');
      final cmd = switch (family) {
        DistroFamily.fedora || DistroFamily.mageia =>
          'sudo dnf update -y $pkgs',
        DistroFamily.debian =>
          'sudo apt update && sudo apt install --only-upgrade -y $pkgs',
        DistroFamily.arch => 'sudo pacman -Syu --noconfirm $pkgs',
        DistroFamily.solus => 'sudo eopkg upgrade $pkgs',
        DistroFamily.opensuse => 'sudo zypper update -y $pkgs',
        DistroFamily.alpine => 'sudo apk upgrade $pkgs',
        DistroFamily.voidLinux => 'sudo xbps-install -Su $pkgs',
        DistroFamily.gentoo => 'sudo emerge --update $pkgs',
        DistroFamily.nixos => 'nix-env -u $pkgs',
        DistroFamily.guix => 'guix upgrade $pkgs',
        DistroFamily.unknown =>
          'echo "Mets à jour manuellement : ${updates.join(', ')}"',
      };
      final script =
          'echo ">>> Mise à jour : ${updates.join(', ')}"\n$cmd';
      await SystemHelper.runInVisibleTerminal(script);
    }
  }

  Future<void> _onQueryChanged(String query) async {
    final results = await AppDatabase.instance.search(query);
    if (!mounted) return;
    final token = ++_lutrisToken;
    setState(() {
      _results = results;
      _lutrisResults = [];
      _rebuildDisplayRows();
      _selectedIndex = 0;
    });
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
    // Recherche en ligne dans le catalogue public Lutris (à partir de
    // 3 caractères). Les résultats arrivent après les résultats locaux.
    final q = query.trim();
    if (q.length < 3) return;
    final games = await LutrisHelper.searchGames(q);
    if (!mounted || token != _lutrisToken || games.isEmpty) return;
    setState(() {
      _lutrisResults = games.take(8).toList();
      _rebuildDisplayRows();
    });
  }

  bool _onHardwareKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    if (!mounted) return false;

    // Un dialogue est ouvert : on le laisse gérer ses propres touches
    // (Échap pour le fermer, Entrée pour valider un champ...) au lieu
    // de lancer/masquer/quitter Yalın derrière lui.
    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) return false;

    if (event.logicalKey == LogicalKeyboardKey.keyO &&
        HardwareKeyboard.instance.isControlPressed) {
      _showImportChoiceDialog();
      return true;
    }

    if (event.logicalKey == LogicalKeyboardKey.comma &&
        HardwareKeyboard.instance.isControlPressed) {
      _showSettingsDialog();
      return true;
    }

    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowDown:
        _moveSelection(1);
        return true;
      case LogicalKeyboardKey.arrowUp:
        _moveSelection(-1);
        return true;
      case LogicalKeyboardKey.enter:
      case LogicalKeyboardKey.numpadEnter:
        _launchSelected();
        return true;
      case LogicalKeyboardKey.escape:
        _onEscape();
        return true;
      case LogicalKeyboardKey.f2:
        _editSelected();
        return true;
      default:
        return false;
    }
  }

  void _moveSelection(int delta) {
    if (_results.isEmpty) return;
    SoundHelper.play(SoundCue.click);
    setState(() {
      _selectedIndex =
          (_selectedIndex + delta).clamp(0, _results.length - 1).toInt();
    });
    _ensureVisible();
  }

  void _ensureVisible() {
    if (!_scrollController.hasClients) return;
    final headers = _headersBeforeResultIndex(_selectedIndex);
    final targetOffset = (_selectedIndex + headers) * _itemHeight;
    final viewport = _scrollController.position.viewportDimension;
    final current = _scrollController.offset;

    if (targetOffset < current) {
      _scrollController.jumpTo(targetOffset);
    } else if (targetOffset + _itemHeight > current + viewport) {
      _scrollController.jumpTo(targetOffset + _itemHeight - viewport);
    }
  }

  Future<void> _launchSelected() async {
    if (_results.isEmpty || _selectedIndex >= _results.length) return;
          final entry = _results[_selectedIndex];
    var exec = entry.exec;
    if (entry.launchOptions['askFile'] == true) {
      // L'utilisateur a demandé un fichier au lancement : on ouvre le
      // sélecteur et on ajoute le fichier choisi en argument.
      final picked = await nativePick(context, folder: false);
      if (picked == null || picked.isEmpty) return;
      exec = '$exec ${shellQuote(picked)}';
    }
    // Options de performance / profil de manette : seulement si la
    // fonction a été activée dans Paramètres.
    if (await AppDatabase.instance.getSetting('feature_performance') == 'true') {
      exec = await PerfHelper.wrapExecChecked(exec, entry.launchOptions);
    }
    await _launchCommand(
      exec,
      workDir: _workDirFor(entry.extension, entry.path),
      label: entry.name,
      entry: entry,
    );
  }

  /// Lance [exec] de façon détachée (indépendante de Yalın : le jeu ne
  /// bloque plus Yalın et survit s'il se ferme). [workDir] : dossier de
  /// travail — pour les fichiers importés, le dossier du fichier
  /// lui-même, afin que les scripts/jeux écrivent à côté d'eux plutôt
  /// que dans le dossier d'où Yalın a été démarré.
  Future<void> _launchCommand(
    String exec, {
    String? workDir,
    String? label,
    AppEntry? entry,
  }) async {
    SoundHelper.play(SoundCue.launch);
    if (label != null && mounted) {
      _toast(AppLocalizations.of(context)!.launchingApp(label));
    }
    final diag = await LaunchDiagnostics.prepare();
    try {
      final dir = (workDir != null && Directory(workDir).existsSync()) ? workDir : null;
      Process started;
      if (diag != null) {
        // Lancé via un petit script qui garde les premiers messages du
        // programme et son code de sortie : s'il s'arrête aussitôt, on peut
        // dire pourquoi au lieu de ne rien afficher.
        started = await SystemHelper.hostStart(
          'sh',
          [diag.script, diag.log, diag.exit, exec],
          workingDirectory: dir,
          mode: ProcessStartMode.detached,
        );
        // ignore: unawaited_futures
        _watchLaunch(label ?? exec, diag.log, diag.exit);
      } else {
        started = await SystemHelper.hostStart(
          'sh',
          ['-c', exec],
          workingDirectory: dir,
          mode: ProcessStartMode.detached,
        );
      }
      if (entry != null) {
        // ignore: unawaited_futures
        PlaytimeTracker.onLaunch(entry, started.pid);
      }
    } catch (_) {
      // Échec silencieux du lancement.
    }
    // Yalın reste toujours ouvert après un lancement.
  }

  /// Quelques secondes après un lancement : si le programme s'est arrêté
  /// avec une erreur, affiche ce qu'il a écrit (au lieu de ne rien dire).
  Future<void> _watchLaunch(String name, String logPath, String exitPath) async {
    await Future<void>.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    final exitFile = File(exitPath);
    if (!await exitFile.exists()) return; // Toujours en cours : tout va bien
    final code = int.tryParse((await exitFile.readAsString()).trim()) ?? 0;
    if (code == 0) return;
    final output = await LaunchDiagnostics.tail(logPath);
    SoundHelper.play(SoundCue.error);
    if (!mounted) return;
    final l = AppLocalizations.of(context)!;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.launchFailedTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: SizedBox(
          width: 460,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.launchFailedBody(name, code),
                style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxHeight: 220),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: YalinColors.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SingleChildScrollView(
                  child: SelectableText(
                    output.isEmpty ? l.launchNoOutput : output,
                    style: TextStyle(
                      color: YalinColors.textPrimary,
                      fontSize: 11.5,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.close),
          ),
        ],
      ),
    );
  }

  /// Dossier de travail à utiliser pour un élément importé : le dossier
  /// du fichier pour les types basés sur un fichier, rien sinon.
  String? _workDirFor(String? extension, String? path) {
    const fileBased = {'sh', 'exe', 'appimage', 'swf', 'dos', 'bas', 'bin'};
    if (path == null || extension == null || !fileBased.contains(extension)) {
      return null;
    }
    if (extension == 'sh') return ShellLaunch.ensureWorkDir(path);
    return p.dirname(path);
  }

  // -------------------------------------------------------------------
  // Import de fichiers (Ctrl+O) : détection de type, catégorisation,
  // lancement via le bon gestionnaire (Ruffle, AppImage, Wine/CrossOver).
  // -------------------------------------------------------------------

  /// Menu contextuel (clic droit) d'une ligne de la bibliothèque.
  Future<void> _showRowMenu(AppEntry app, Offset position) async {
    final path = app.path;
    if (path == null) return;
    final l = AppLocalizations.of(context)!;
    final savesEnabled =
        await AppDatabase.instance.getSetting('feature_saves') == 'true';
    if (!mounted) return;
    final itemStyle = TextStyle(color: YalinColors.textPrimary, fontSize: 13);
    final choice = await showMenu<String>(
      context: context,
      color: YalinColors.container,
      position: RelativeRect.fromLTRB(position.dx, position.dy, position.dx, position.dy),
      items: [
        PopupMenuItem<String>(value: 'edit', child: Text(l.editMenuItem, style: itemStyle)),
        if (savesEnabled)
          PopupMenuItem<String>(value: 'saves', child: Text(l.savesButton, style: itemStyle)),
        PopupMenuItem<String>(value: 'folder', child: Text(l.openFolderButton, style: itemStyle)),
        PopupMenuItem<String>(
          value: 'delete',
          child: Text(l.deleteButton, style: TextStyle(color: YalinColors.danger, fontSize: 13)),
        ),
      ],
    );
    if (!mounted || choice == null) return;
    switch (choice) {
      case 'edit':
        await _showEditEntryDialog(app);
        break;
      case 'saves':
        await showSavesDialog(context, app);
        break;
      case 'folder':
        try {
          if (FileSystemEntity.isDirectorySync(path)) {
            SystemHelper.openUrl(path);
          } else if (File(path).existsSync()) {
            SystemHelper.openUrl(p.dirname(path));
          }
        } catch (_) {}
        break;
      case 'delete':
        if (await confirmDeleteEntries(context, [app]) && mounted) {
          await _onQueryChanged(_searchController.text);
        }
        break;
    }
  }

  /// Vignette à gauche d'une ligne : bannière si elle existe, sinon icône.
  /// La taille suit le réglage « Taille des bannières ».
  Widget _buildLeading(AppEntry app, String? iconPath) {
    return ValueListenableBuilder<double>(
      valueListenable: appBannerScale,
      builder: (context, scale, _) {
        final w = 56.0 * scale;
        final h = 32.0 * scale;
        final banner = app.bannerPath;
        Widget child;
        if (banner != null && File(banner).existsSync()) {
          child = ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.file(
              File(banner),
              width: w,
              height: h,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => SizedBox(width: w, height: h),
            ),
          );
        } else {
          child = Center(
            child: SizedBox(
              width: 28 * scale,
              height: 28 * scale,
              child: iconPath != null
                  ? Image.file(File(iconPath), fit: BoxFit.contain)
                  : Icon(Icons.apps, color: YalinColors.textSecondary, size: 22 * scale),
            ),
          );
        }
        return SizedBox(width: w, height: h, child: child);
      },
    );
  }

  void _editSelected() {
    if (_results.isEmpty) return;
    if (_selectedIndex < 0 || _selectedIndex >= _results.length) return;
    final entry = _results[_selectedIndex];
    if (entry.path == null) return;
    _showEditEntryDialog(entry);
  }

  /// "Modifier" : édition libre (nom, catégorie, commande, image, version
  /// de Wine, vitesse DOS, suppression) — voir edit_entry.dart.
  Future<void> _showEditEntryDialog(AppEntry entry) async {
    final changed = await showEditEntryDialog(context, entry);
    if (changed && mounted) await _onQueryChanged(_searchController.text);
  }

  /// Rend exécutables les binaires et scripts d'un dossier, après
  /// confirmation (liste des premiers fichiers concernés).
  Future<void> _makeFolderExecutable() async {
    final l = AppLocalizations.of(context)!;
    final folder = await nativePick(context, folder: true);
    if (folder == null || folder.isEmpty) return;

    if (await SystemHelper.isOnWindowsFilesystem(folder)) {
      if (!mounted) return;
      _showSimpleMessage(l.windowsFilesystemBlockedFolder);
      return;
    }

    final targets = await ExecFixHelper.findNonExecutable(folder);
    if (!mounted) return;
    if (targets.isEmpty) {
      _showSimpleMessage(l.makeExecNone);
      return;
    }

    final root = folder;
    final shown = targets.take(8).map((f) => p.relative(f, from: root)).join('\n');
    final list = targets.length > 8 ? '$shown\n…' : shown;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.makeExecConfirmTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Text(
          l.makeExecConfirmBody(targets.length, list),
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.makeExecApply, style: TextStyle(color: YalinColors.turquoise)),
          ),
        ],
      ),
    );
    if (ok != true) return;

    final done = await ExecFixHelper.makeExecutable(targets);
    if (!mounted) return;
    _showSimpleMessage(l.makeExecDone(done));
  }

  /// Ouvre l'écran de paramètres complet ; au retour, la liste est
  /// rafraîchie (la bibliothèque a pu être modifiée).
  Future<void> _showSettingsDialog() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const SettingsScreen(),
      ),
    );
    if (!mounted) return;
    await _syncAutoStoresAndUpdates();
    if (mounted) await _onQueryChanged(_searchController.text);
  }

  Future<void> _showImportChoiceDialog() async {
    final l = AppLocalizations.of(context)!;
    final choice = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.addToYalinTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.folder_open, color: YalinColors.turquoise),
              title: Text(l.browseFileOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.browseFileSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('file'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.folder_zip_outlined, color: YalinColors.turquoise),
              title: Text(l.archiveMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.archiveMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('archive'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.apps, color: YalinColors.turquoise),
              title: Text(l.installedAppOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.installedAppSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('installed'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.videogame_asset, color: YalinColors.turquoise),
              title: Text(l.scummvmGameOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.scummvmGameSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('scummvm'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.sports_esports, color: YalinColors.turquoise),
              title: Text(l.lutrisGameOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.lutrisGameSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('lutris'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.storefront, color: YalinColors.turquoise),
              title: Text(l.gogMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.gogMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('gog'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.gamepad_outlined, color: YalinColors.turquoise),
              title: Text(l.steamMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.steamMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('steam'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.account_circle_outlined, color: YalinColors.turquoise),
              title: Text(l.steamAccountMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.steamAccountMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('steam_account'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.extension_outlined, color: YalinColors.turquoise),
              title: Text(l.epicMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.epicMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('epic'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.storefront_outlined, color: YalinColors.turquoise),
              title: Text(l.itchMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.itchMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('itch'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.videogame_asset_outlined, color: YalinColors.turquoise),
              title: Text(l.eaMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.eaMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('ea'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.sports_esports_outlined, color: YalinColors.turquoise),
              title: Text(l.ubisoftMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.ubisoftMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('ubisoft'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.cloud_download_outlined, color: YalinColors.turquoise),
              title: Text(l.battlenetMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.battlenetMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('battlenet'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.folder_open, color: YalinColors.turquoise),
              title: Text(l.offlineMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.offlineMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('offline'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.lock_open, color: YalinColors.turquoise),
              title: Text(l.makeExecOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.makeExecSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('makeexec'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.install_desktop, color: YalinColors.turquoise),
              title: Text(l.installerMenuOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.installerMenuSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('installer'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
        ],
      ),
    );

    if (choice == 'file') {
      await _pickAndHandleFile();
    } else if (choice == 'archive') {
      await _pickAndHandleFile();
    } else if (choice == 'installed') {
      await _pickInstalledApp();
    } else if (choice == 'scummvm') {
      await _pickScummVmGame();
    } else if (choice == 'lutris') {
      await _pickLutrisGame();
    } else if (choice == 'gog') {
      final game = await showGogGamesDialog(context);
      if (game == null) return;
      if (!mounted) return;
      await installGogGame(context, game);
      await _onQueryChanged(_searchController.text);
    } else if (choice == 'steam') {
      await _pickSteamGame();
    } else if (choice == 'battlenet') {
      await _installBattleNet();
    } else if (choice == 'steam_account') {
      await _pickSteamAccountGame();
    } else if (choice == 'epic') {
      await _openEpicGames();
    } else if (choice == 'itch') {
      await _openItchGames();
    } else if (choice == 'ea') {
      await _installEaAppFromMenu();
    } else if (choice == 'ubisoft') {
      await installUbisoftConnect(context);
      if (mounted) await _onQueryChanged(_searchController.text);
    } else if (choice == 'offline') {
      await importOfflineInstaller();
    } else if (choice == 'makeexec') {
      await _makeFolderExecutable();
    } else if (choice == 'installer') {
      await pickInstaller();
    }
  }

  /// Vérifie que Lutris est installé ; sinon propose de l'installer.
  /// Retourne true si Lutris est prêt à être utilisé.
  Future<bool> _ensureLutrisInstalled() async {
    final l = AppLocalizations.of(context)!;
    if (await LutrisHelper.isInstalled()) return true;
    if (!mounted) return false;
    final choice = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        title: Text(l.lutrisNotInstalledTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Text(
          l.lutrisNotInstalledBody,
          style: TextStyle(color: YalinColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop('native'),
            child: Text(l.classicInstallOption, style: TextStyle(color: YalinColors.turquoise)),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop('flatpak'),
            child: Text(l.viaFlatpakOption, style: TextStyle(color: YalinColors.turquoise)),
          ),
        ],
      ),
    );
    if (choice == null) return false;

    final family = await SystemHelper.detectDistroFamily();
    final script = choice == 'flatpak'
        ? LutrisHelper.buildFlatpakInstallScript()
        : LutrisHelper.buildInstallScript(family);
    final opened = await SystemHelper.runInVisibleTerminal(script);
    if (!mounted) return false;
    _showSimpleMessage(opened ? l.lutrisTerminalOpened : l.noTerminalFound);
    return false;
  }

  Future<void> _pickLutrisGame() async {
    if (!await _ensureLutrisInstalled()) return;
    if (!mounted) return;
    final picked = await showDialog<Object>(
      context: context,
      builder: (dialogContext) => const _LutrisGamePickerDialog(),
    );
    if (picked == null) return;
    if (picked == 'offline') {
      if (!mounted) return;
      await importOfflineInstaller();
      return;
    }
    await _installLutrisGame(picked as LutrisGame);
  }

  /// Ajoute un jeu Steam déjà installé à la bibliothèque et le lance.
  Future<void> _pickSteamGame() async {
    final l = AppLocalizations.of(context)!;
    final game = await showSteamGamesDialog(context);
    if (game == null || !mounted) return;
    final key = 'steam:${game.appId}';
    final existing = await AppDatabase.instance.getCategorization(key);
    if (existing != null) {
      await _launchCommand(existing['exec'] as String, label: game.name);
      return;
    }
    if (!mounted) return;
    final info = await _showCategorizeDialog(
      l.categorizeQuestion(game.name),
      itemName: game.name,
      fileType: EntryInfo.typeLabel(l, 'steam'),
      origin: EntryInfo.originLabel(l, extension: 'steam', handler: 'steam'),
    );
    if (info == null) return;
    final exec = await SteamHelper.launchCommand(game.appId);
    await _saveAndLaunch(
      path: key,
      exec: exec,
      extension: 'steam',
      handler: 'steam',
      info: info,
      nameOverride: game.name,
    );
  }

  /// Installe Battle.net (Blizzard) : télécharge l'installeur officiel
  /// avec une barre de progression, l'installe avec Wine dans un préfixe
  /// dédié, puis ajoute le lanceur à la bibliothèque.
  Future<void> _installBattleNet() async {
    final l = AppLocalizations.of(context)!;
    final runners = await WineRunnerHelper.listInstalled();
    final wineInstalled = await WineHelper.isWineInstalled();
    final ids = <String>[
      if (wineInstalled) 'wine',
      for (final r in runners) 'runner:${r.folder}',
    ];
    if (ids.isEmpty) {
      if (!mounted) return;
      final open = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: YalinColors.container,
          scrollable: true,
          title: Text(l.wineRequiredTitle, style: TextStyle(color: YalinColors.textPrimary)),
          content: Text(
            l.wineRequiredBody,
            style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                l.wineRunnersManage,
                style: TextStyle(color: YalinColors.turquoise),
              ),
            ),
          ],
        ),
      );
      if (open == true && mounted) {
        await showDialog<void>(
          context: context,
          builder: (_) => const _WineRunnersDialog(),
        );
      }
      return;
    }
    var chosen = ids.first;
    if (ids.length > 1) {
      if (!mounted) return;
      final c = await _showHandlerChoiceDialog(ids);
      if (c == null) return;
      chosen = c;
    }
    InstalledRunner? runner;
    if (chosen.startsWith('runner:')) {
      final folder = chosen.substring('runner:'.length);
      for (final r in runners) {
        if (r.folder == folder) runner = r;
      }
    }
    final wineBin = runner != null ? p.join(runner.dir, 'bin', 'wine') : 'wine';
    final prefix = BattleNetHelper.prefixDir;

    // Déjà installé : on ajoute (ou relance) simplement le lanceur.
    var exe = await BattleNetHelper.findLauncherExe(prefix);
    if (exe != null) {
      await _addBattleNetToLibrary(exe, runner);
      return;
    }

    if (!mounted) return;
    // 1. Téléchargement avec barre de progression réelle.
    final downloadProgress = TaskProgressNotifier(
      TaskProgress(message: l.battlenetDownloading),
    );
    // ignore: unawaited_futures
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => TaskProgressDialog(
        title: l.battlenetDownloadTitle,
        progress: downloadProgress,
      ),
    );
    final ok = await BattleNetHelper.downloadInstaller(
      onProgress: (received, total) {
        final mb = (received / 1048576).toStringAsFixed(1);
        final value = (total != null && total > 0) ? received / total : null;
        final size = total != null && total > 0
            ? '$mb / ${(total / 1048576).toStringAsFixed(1)} MB'
            : '$mb MB';
        downloadProgress.update(
          value,
          '${l.battlenetDownloading} $size',
        );
      },
    );
    if (mounted) Navigator.of(context, rootNavigator: true).pop();
    if (!mounted) return;
    if (!ok) {
      _showSimpleMessage(l.battlenetDownloadFailed);
      return;
    }

    // 2. Installation avec Wine (Barre de progression indéterminée :
    // l'installeur graphique gère sa propre progression).
    await Directory(prefix).create(recursive: true);
    final installProgress = TaskProgressNotifier(
      TaskProgress(message: l.battlenetInstalling),
    );
    // ignore: unawaited_futures
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => TaskProgressDialog(
        title: l.battlenetInstallTitle,
        progress: installProgress,
      ),
    );
    await InstallerHelper.run(
      wineBin: wineBin,
      prefix: prefix,
      path: BattleNetHelper.installerPath,
      isMsi: false,
    );
    exe = await BattleNetHelper.findLauncherExe(prefix);
    for (var i = 0; exe == null && i < 10; i++) {
      await Future.delayed(const Duration(seconds: 1));
      exe = await BattleNetHelper.findLauncherExe(prefix);
    }
    if (mounted) Navigator.of(context, rootNavigator: true).pop();
    if (!mounted) return;
    if (exe == null) {
      _showSimpleMessage(l.battlenetInstallFailed);
      return;
    }
    await _addBattleNetToLibrary(exe, runner);
  }

  /// Ajoute le lanceur Battle.net à la bibliothèque (ou le relance s'il y
  /// est déjà), puis le lance.
  Future<void> _addBattleNetToLibrary(
    String exe,
    InstalledRunner? runner,
  ) async {
    final l = AppLocalizations.of(context)!;
    final existing = await AppDatabase.instance.getCategorization(exe);
    if (existing != null) {
      // L'ancienne bannière automatique (recherche Steam sur « Battle.net »)
      // affichait une jaquette sans rapport : on la retire.
      if (existing['banner_path'] != null) {
        await AppDatabase.instance.updateEntryExtras(exe, clearBanner: true);
        if (mounted) await _onQueryChanged(_searchController.text);
      }
      await _launchCommand(existing['exec'] as String, label: 'Battle.net');
      return;
    }
    if (!mounted) return;
    final info = await _showCategorizeDialog(
      l.categorizeQuestion('Battle.net'),
      itemName: 'Battle.net',
      fileType: EntryInfo.typeLabel(l, 'battlenet'),
      origin: EntryInfo.originLabel(
        l,
        extension: 'battlenet',
        handler: 'wine',
        keywords: 'battlenet blizzard',
      ),
    );
    if (info == null) return;
    final exec = runner != null
        ? WineRunnerHelper.execFor(
            runner: runner,
            path: exe,
            isolated: false,
            prefix: BattleNetHelper.prefixDir,
          )
        : WineRunnerHelper.systemExec(
            exe,
            isolated: false,
            prefix: BattleNetHelper.prefixDir,
          );
    await _saveAndLaunch(
      path: exe,
      exec: exec,
      extension: 'battlenet',
      handler: 'wine',
      info: info,
      runner: runner?.folder,
      nameOverride: 'Battle.net',
      autoBanner: false,
    );
  }

  /// Ajoute un jeu du compte Steam connecté à la bibliothèque.
  Future<void> _pickSteamAccountGame() async {
    final l = AppLocalizations.of(context)!;
    if (!await SteamAccountHelper.isConnected()) {
      if (!mounted) return;
      final connected = await showSteamConnectDialog(context);
      if (connected != true || !mounted) return;
    }
    final game = await showSteamAccountGamesDialog(context);
    if (game == null || !mounted) return;
    final installed = await SteamHelper.installedGames();
    final isInstalled = installed.any((g) => g.appId == '${game.appId}');
    if (!mounted) return;
    final info = await _showCategorizeDialog(
      l.categorizeQuestion(game.name),
      itemName: game.name,
      fileType: EntryInfo.typeLabel(l, 'steam'),
      origin: EntryInfo.originLabel(l, extension: 'steam', handler: 'steam'),
    );
    if (info == null || !mounted) return;
    final exec = await SteamHelper.launchCommand('${game.appId}');
    if (isInstalled) {
      await _saveAndLaunch(
        path: 'steam:${game.appId}',
        exec: exec,
        extension: 'steam',
        handler: 'steam',
        info: info,
        nameOverride: game.name,
      );
      return;
    }
    final category = info['category'] as String;
    final subcategory = (info['subcategory'] as String?) ?? '';
    final banner = await BannerHelper.download(
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/${game.appId}/header.jpg',
          game.name,
        ) ??
        await BannerHelper.fromSteam(game.name);
    await AppDatabase.instance.saveCategorizedFile(
      path: 'steam:${game.appId}',
      name: game.name,
      exec: exec,
      comment: subcategory.isNotEmpty
          ? '$category · $subcategory'
          : category,
      keywords: '$category $subcategory steam',
      extension: 'steam',
      category: category,
      subcategory: subcategory,
      handler: 'steam',
      bannerPath: banner,
    );
    await SystemHelper.openUrl('steam://install/${game.appId}');
    if (!mounted) return;
    _showSimpleMessage(l.steamInstallOpened(game.name));
    await _onQueryChanged(_searchController.text);
  }

  /// Connexion Epic Games puis sélection d'un jeu du compte.
  Future<void> _openEpicGames() async {
    if (!await EpicHelper.isLoggedIn()) {
      if (!mounted) return;
      final ok = await showEpicLoginDialog(context);
      if (ok != true || !mounted) return;
    }
    final game = await showEpicGamesDialog(context);
    if (game == null || !mounted) return;
    await installEpicGame(context, game);
    if (mounted) await _onQueryChanged(_searchController.text);
  }

  /// Connexion itch.io puis sélection d'un jeu du compte.
  Future<void> _openItchGames() async {
    if (!await ItchHelper.isConnected()) {
      if (!mounted) return;
      final ok = await showItchConnectDialog(context);
      if (ok != true || !mounted) return;
    }
    final game = await showItchGamesDialog(context);
    if (game == null || !mounted) return;
    await installItchGame(context, game);
    if (mounted) await _onQueryChanged(_searchController.text);
  }

  Future<void> _installEaAppFromMenu() async {
    await installEaApp(context);
    if (mounted) await _onQueryChanged(_searchController.text);
  }

  /// Ajoute un jeu du catalogue Lutris à la bibliothèque et le lance
  /// (Lutris gère l'installation réelle via `lutris lutris:<slug>`).
  Future<void> _installLutrisGame(LutrisGame picked) async {
    final l = AppLocalizations.of(context)!;
    if (!await _ensureLutrisInstalled()) return;
    if (!mounted) return;
    final chosen = await showDialog<LutrisGame>(
      context: context,
      builder: (dialogContext) => _LutrisVersionDialog(game: picked),
    );
    if (chosen == null || !mounted) return;
    final exec = 'lutris lutris:${chosen.execSlug}';
    final existing = await AppDatabase.instance.getCategorization(exec);
    if (existing != null) {
      await _launchCommand(existing['exec'] as String);
      return;
    }

    if (!mounted) return;
    final title = chosen.store == null
        ? '${chosen.name} (Lutris)'
        : '${chosen.name} (Lutris · ${chosen.store})';
    final info = await _showCategorizeDialog(
      l.categorizeQuestion(title),
      itemName: chosen.name,
      fileType: EntryInfo.typeLabel(l, 'lutris'),
      origin: EntryInfo.originLabel(l, extension: 'lutris', handler: 'lutris'),
    );
    if (info == null) return;

    await _saveAndLaunch(
      path: exec, // pas de chemin de fichier réel : l'ID Lutris sert de clé
      exec: exec,
      extension: 'lutris',
      handler: 'lutris',
      info: info,
    );
  }

  Future<void> _pickScummVmGame() async {
    final l = AppLocalizations.of(context)!;
    if (!await ScummVmHelper.isInstalled()) {
      if (!mounted) return;
      final install = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: YalinColors.container,
          title: Text(l.scummvmNotInstalledTitle, style: TextStyle(color: YalinColors.textPrimary)),
          content: Text(
            l.scummvmNotInstalledBody,
            style: TextStyle(color: YalinColors.textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l.install, style: TextStyle(color: YalinColors.turquoise)),
            ),
          ],
        ),
      );
      if (install != true) return;
      final family = await SystemHelper.detectDistroFamily();
      final opened = await SystemHelper.runInVisibleTerminal(
        ScummVmHelper.installScript(family),
      );
      if (!mounted) return;
      _showSimpleMessage(opened ? l.scummvmTerminalOpened : l.noTerminalFound);
      return;
    }

    if (!mounted) return;
    final folderPath = await nativePick(context, folder: true);
    if (folderPath == null || folderPath.isEmpty) return;

    if (await SystemHelper.isOnWindowsFilesystem(folderPath)) {
      if (!mounted) return;
      _showSimpleMessage(l.windowsFilesystemBlockedFolder);
      return;
    }

    final existing = await AppDatabase.instance.getCategorization(folderPath);
    if (existing != null) {
      await _launchCommand(existing['exec'] as String);
      return;
    }

    if (!mounted) return;
    final info = await _showCategorizeDialog(
      l.scummvmCategorizeTitle,
      itemName: p.basename(folderPath),
      fileType: EntryInfo.typeLabel(l, 'scummvm'),
      origin: EntryInfo.originLabel(l, extension: 'scummvm', handler: 'scummvm'),
    );
    if (info == null) return;

    await _saveAndLaunch(
      path: folderPath,
      exec: 'scummvm -p "$folderPath" --auto-detect',
      extension: 'scummvm',
      handler: 'scummvm',
      info: info,
    );
  }

  /// Liste cherchable des applications détectées par le scan système
  /// (jamais affichées directement en recherche) : l'utilisateur en
  /// choisit une pour l'ajouter à sa bibliothèque catégorisée.
  Future<void> _pickInstalledApp() async {
    final l = AppLocalizations.of(context)!;
    final picked = await showDialog<AppEntry>(
      context: context,
      builder: (dialogContext) => const _InstalledAppPickerDialog(),
    );

    if (picked == null) return;

    final path = picked.sourcePath ?? picked.exec;
    final existing = await AppDatabase.instance.getCategorization(path);
    if (existing != null) {
      _showSimpleMessage(l.alreadyAddedMessage(picked.name));
      return;
    }

    if (!mounted) return;
    final info = await _showCategorizeDialog(
      l.categorizeQuestion(picked.name),
      itemName: picked.name,
      fileType: EntryInfo.typeLabel(l, 'desktop'),
      origin: EntryInfo.originLabel(l, extension: 'desktop', handler: 'desktop'),
    );
    if (info == null) return;

    final category = info['category'] as String;
    final subcategory = (info['subcategory'] as String?) ?? '';
    final comment = subcategory.isNotEmpty ? '$category · $subcategory' : category;

    await AppDatabase.instance.saveCategorizedFile(
      path: path,
      name: picked.name,
      exec: picked.exec,
      comment: comment,
      keywords: '$category $subcategory ${picked.keywords ?? ''}',
      extension: 'desktop',
      category: category,
      subcategory: subcategory,
      handler: 'desktop',
      icon: picked.icon,
    );
    if (info['createDesktopEntry'] == true) {
      await IntegrationHelper.createDesktopEntry(
        name: picked.name,
        exec: picked.exec,
        comment: comment,
      );
    }
    if (info['createBundle'] == true) {
      await IntegrationHelper.createBundle(sourcePath: path, name: picked.name);
    }
    await _onQueryChanged(_searchController.text);
    _showSimpleMessage(l.addedSearchToLaunch(picked.name));
  }

  Future<void> _pickAndHandleFile() async {
    final path = await nativePick(context, folder: false);
    if (path == null || path.isEmpty) return;
    await _handleFilePath(path);
  }

  /// Traite un fichier, qu'il vienne du sélecteur ou de "Ouvrir avec
  /// Yalın" (gestionnaire de fichiers) : refus sur disque au format
  /// Windows, lancement direct s'il est déjà dans la bibliothèque, sinon
  /// import selon son type.
  Future<void> _handleFilePath(String path) async {
    if (!mounted) return;
    final l = AppLocalizations.of(context)!;

    if (!ArchiveHelper.isArchive(path) &&
        await SystemHelper.isOnWindowsFilesystem(path)) {
      if (!mounted) return;
      _showSimpleMessage(l.windowsFilesystemBlocked);
      return;
    }

    if (ArchiveHelper.isArchive(path)) {
      await _handleArchive(path);
      return;
    }

    final existing = await AppDatabase.instance.getCategorization(path);
    if (existing != null) {
      await _launchCommand(
        existing['exec'] as String,
        workDir: _workDirFor(
          existing['extension'] as String?,
          existing['path'] as String?,
        ),
      );
      return;
    }

    final extension = p.extension(path).toLowerCase().replaceFirst('.', '');
    switch (extension) {
      case 'swf':
        await _handleSwf(path);
        break;
      case 'appimage':
        await _handleAppImage(path);
        break;
      case 'sh':
        await _handleShellScript(path);
        break;
      case 'exe':
        {
          final kind = await DosHelper.classifyExe(path);
          if (kind == ExeKind.dos) {
            await _handleDos(path);
          } else {
            await _handleExe(path);
          }
          break;
        }
      case 'com':
      case 'bat':
        await _handleDos(path);
        break;
      case 'bas':
        await _handleQBasic(path);
        break;
      case 'msi':
        await runInstallerFlow(path);
        break;
      default:
        if (EmulatorHelper.isSupportedExtension(extension)) {
          await _handleEmulatorRom(path, extension);
        } else if (mounted) {
          _showSimpleMessage(l.unsupportedFileType(extension));
        }
    }
  }

  /// ROM (SUPER NINTENDO, GBA, N64, PSP...) : détecte l'émulateur installé,
  /// ajoute le jeu à la bibliothèque et le lance.
  Future<void> _handleEmulatorRom(String path, String extension) async {
    final l = AppLocalizations.of(context)!;
    final binary = await EmulatorHelper.binaryForExtension(extension);
    if (!mounted) return;
    if (binary == null) {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: YalinColors.container,
          title: Text(
            l.emulatorNotInstalledTitle,
            style: TextStyle(color: YalinColors.textPrimary),
          ),
          content: Text(
            l.emulatorNotInstalledBody(extension),
            style: TextStyle(color: YalinColors.textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l.close),
            ),
          ],
        ),
      );
      return;
    }
    await _saveAndLaunch(
      path: path,
      exec: EmulatorHelper.execFor(binary, path),
      extension: extension,
      handler: 'emulator',
      info: const {'category': 'Jeux', 'subcategory': ''},
    );
  }

  /// Archive compressée (ZIP, 7Z, RAR, TAR…) : demande le dossier
  /// d'installation, décompresse, puis laisse choisir le programme à ajouter
  /// (script .sh, AppImage, .exe/.msi ou binaire Linux).
  Future<void> _handleArchive(String path) async {
    final l = AppLocalizations.of(context)!;
    final name = ArchiveHelper.baseName(path);
    var root = ArchiveHelper.defaultInstallDir(path);
    final chosenRoot = await showDialog<String>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          backgroundColor: YalinColors.container,
          scrollable: true,
          title: Text(
            l.archiveDetected(name),
            style: TextStyle(color: YalinColors.textPrimary),
          ),
          content: SizedBox(
            width: 460,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.archiveBody,
                  style: TextStyle(
                    color: YalinColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l.archiveFolderLabel,
                  style: TextStyle(
                    color: YalinColors.textSecondary,
                    fontSize: 11.5,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: YalinColors.surface,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    root,
                    style: TextStyle(color: YalinColors.textPrimary, fontSize: 12),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () async {
                      final folder = await nativePick(dialogContext, folder: true);
                      if (folder != null &&
                          folder.isNotEmpty &&
                          dialogContext.mounted) {
                        setState(() => root = folder);
                      }
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      l.gogInstallChoose,
                      style: TextStyle(
                        color: YalinColors.turquoise,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(root),
              child: Text(
                l.archiveExtract,
                style: TextStyle(color: YalinColors.turquoise),
              ),
            ),
          ],
        ),
      ),
    );
    if (chosenRoot == null || chosenRoot.isEmpty || !mounted) return;
    root = chosenRoot;

    final progress = TaskProgressNotifier(
      TaskProgress(message: l.archiveExtracting(name)),
    );
    // ignore: unawaited_futures
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => TaskProgressDialog(
        title: l.archiveExtracting(name),
        progress: progress,
      ),
    );
    final result = await ArchiveHelper.extract(
      path,
      root,
      onProgress: (v) => progress.update(v, l.archiveExtracting(name)),
    );
    if (mounted) Navigator.of(context, rootNavigator: true).pop();
    if (!mounted) return;
    if (!result.ok) {
      _showSimpleMessage(
        result.missingTool ? l.archiveMissingTool : l.archiveExtractFailed,
      );
      return;
    }

    // Remet les droits d'exécution perdus à la décompression.
    final nonExec = await ExecFixHelper.findNonExecutable(root);
    if (nonExec.isNotEmpty) await ExecFixHelper.makeExecutable(nonExec);
    if (!mounted) return;

    final candidates = await ArchiveHelper.findCandidates(root);
    if (!mounted) return;
    if (candidates.isEmpty) {
      _showSimpleMessage(l.archiveNoProgram(root));
      return;
    }

    ArchiveCandidate? selected;
    if (candidates.length == 1) {
      selected = candidates.first;
    } else {
      selected = await showDialog<ArchiveCandidate>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: YalinColors.container,
          scrollable: true,
          title: Text(
            l.archiveChooseTitle,
            style: TextStyle(color: YalinColors.textPrimary),
          ),
          content: SizedBox(
            width: 460,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final c in candidates.take(60))
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      _archiveCandidateIcon(c.kind),
                      color: YalinColors.turquoise,
                      size: 20,
                    ),
                    title: Text(
                      p.relative(c.path, from: root),
                      style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
                    ),
                    subtitle: Text(
                      EntryInfo.typeLabel(l, c.kind == 'native' ? 'bin' : c.kind),
                      style: TextStyle(
                        color: YalinColors.textSecondary,
                        fontSize: 11.5,
                      ),
                    ),
                    onTap: () => Navigator.of(dialogContext).pop(c),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l.cancel),
            ),
          ],
        ),
      );
    }
    if (selected == null || !mounted) return;
    await _installExtractedCandidate(selected);
  }

  IconData _archiveCandidateIcon(String kind) {
    return switch (kind) {
      'sh' => Icons.terminal,
      'appimage' => Icons.widgets_outlined,
      'exe' || 'msi' => Icons.desktop_windows_outlined,
      _ => Icons.memory,
    };
  }

  /// Ajoute le programme choisi dans l'archive décompressée en réutilisant
  /// les gestionnaires existants (script, AppImage, Wine, installeur…).
  Future<void> _installExtractedCandidate(ArchiveCandidate candidate) async {
    if (candidate.kind == 'sh') {
      await _handleShellScript(
        candidate.path,
        workDirOverride: p.dirname(candidate.path),
      );
      return;
    }
    if (candidate.kind == 'native') {
      await _handleNativeBinary(candidate.path);
      return;
    }
    await _handleFilePath(candidate.path);
  }

  /// Binaire ELF Linux (jeu décompressé sans script .sh) : ajout direct.
  Future<void> _handleNativeBinary(String path) async {
    final l = AppLocalizations.of(context)!;
    try {
      await SystemHelper.hostRun('chmod', ['+x', path]);
    } catch (_) {}
    if (!mounted) return;
    final info = await _showCategorizeDialog(
      l.binaryDetected,
      itemName: p.basenameWithoutExtension(path),
      fileType: EntryInfo.typeLabel(l, 'bin'),
      origin: EntryInfo.originLabel(l, extension: 'bin', handler: 'native'),
    );
    if (info == null) return;
    await _saveAndLaunch(
      path: path,
      exec: shellQuote(path),
      extension: 'bin',
      handler: 'native',
      info: info,
    );
  }

  Future<void> _handleSwf(String path) async {
    final l = AppLocalizations.of(context)!;
    String? ruffleCommand;
    if (await SystemHelper.commandExists('ruffle')) {
      ruffleCommand = 'ruffle';
    } else if (await RuffleUpdater.isManagedInstalled()) {
      ruffleCommand = await RuffleUpdater.managedBinaryPath();
    } else {
      // Aucune copie disponible : on télécharge la copie privée de
      // Yalın maintenant (premier besoin), avec barre de progression.
      if (!mounted) return;
      final progress = TaskProgressNotifier(
        TaskProgress(message: l.ruffleDownloading),
      );
      // ignore: unawaited_futures
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (_) => TaskProgressDialog(
          title: 'Ruffle',
          progress: progress,
        ),
      );
      await RuffleUpdater.checkAndUpdateInBackground(
        onProgress: (received, total) {
          final mb = (received / 1048576).toStringAsFixed(1);
          final value = (total != null && total > 0) ? received / total : null;
          final size = total != null && total > 0
              ? '$mb / ${(total / 1048576).toStringAsFixed(1)} MB'
              : '$mb MB';
          progress.update(value, '${l.ruffleDownloading} $size');
        },
      );
      if (mounted) Navigator.of(context, rootNavigator: true).pop();
      if (!mounted) return;
      if (await RuffleUpdater.isManagedInstalled()) {
        ruffleCommand = await RuffleUpdater.managedBinaryPath();
      }
    }

    if (ruffleCommand == null) {
      if (!mounted) return;
      _showSimpleMessage(l.ruffleInstallFailed);
      return;
    }

    if (!mounted) return;
    final info = await _showCategorizeDialog(
      l.swfDetected,
      itemName: p.basenameWithoutExtension(path),
      optionsKind: 'swf',
      fileType: EntryInfo.typeLabel(l, 'swf'),
      origin: EntryInfo.originLabel(l, extension: 'swf', handler: 'ruffle'),
    );
    if (info == null) return;
    final options = (info['options'] as Map<String, Object?>?) ?? <String, Object?>{};

    await _saveAndLaunch(
      path: path,
      exec: RuffleLaunch.buildExec(ruffleCommand, path, options),
      extension: 'swf',
      handler: 'ruffle',
      info: info,
      options: options,
    );
  }

  Future<void> _handleAppImage(String path) async {
    final l = AppLocalizations.of(context)!;
    try {
      await SystemHelper.hostRun('chmod', ['+x', path]);
    } catch (_) {
      // Si chmod échoue, le lancement échouera aussi et le dira clairement.
    }
    if (!mounted) return;
    final info = await _showCategorizeDialog(
      l.appimageDetected,
      itemName: p.basenameWithoutExtension(path),
      canIsolate: true,
      fileType: EntryInfo.typeLabel(l, 'appimage'),
      origin: EntryInfo.originLabel(l, extension: 'appimage', handler: 'appimage'),
    );
    if (info == null) return;
    if (info['isolate'] == true) {
      await IsolationHelper.prepareAppImage(path);
    }

    await _saveAndLaunch(
      path: path,
      exec: '"$path"',
      extension: 'appimage',
      handler: 'appimage',
      info: info,
    );
  }

  /// Scripts .sh (jeux/utilitaires distribués en script shell, ex: itch.io).
  /// Lancé dans un terminal visible comme les installations Wine : ces
  /// scripts demandent souvent une confirmation ou affichent leur
  /// progression, contrairement à un exécutable silencieux.
  Future<void> _handleShellScript(String path, {String? workDirOverride}) async {
    final l = AppLocalizations.of(context)!;
    try {
      await SystemHelper.hostRun('chmod', ['+x', path]);
    } catch (_) {
      // Si chmod échoue, le lancement échouera aussi et le dira clairement.
    }

    final terminal = await SystemHelper.findTerminalEmulator();
    final defaults = await ShellLaunch.defaultOptions();
    final nearby = await BannerHelper.imagesNear(path);
    if (!mounted) return;
    final info = await _showCategorizeDialog(
      l.shDetected,
      itemName: p.basenameWithoutExtension(path),
      canIsolate: true,
      optionsKind: 'sh',
      initialOptions: defaults,
      nearbyImages: nearby,
      fileType: EntryInfo.typeLabel(l, 'sh'),
      origin: EntryInfo.originLabel(l, extension: 'sh', handler: 'shell'),
    );
    if (info == null) return;
    final options = (info['options'] as Map<String, Object?>?) ?? defaults;

    // Isolation demandée : on lance le script via une enveloppe qui garde
    // ses données dans son dossier ; sinon, directement.
    var target = path;
    if (info['isolate'] == true) {
      target = await IsolationHelper.writeShellWrapper(
            path,
            p.basenameWithoutExtension(path),
            runInDir: ShellLaunch.runInDir(options),
          ) ??
          path;
    }
    final exec = ShellLaunch.buildExec(
      target,
      options,
      terminal,
      workDir: workDirOverride ?? ShellLaunch.ensureWorkDir(path),
    );

    await _saveAndLaunch(
      path: path,
      exec: exec,
      extension: 'sh',
      handler: 'shell',
      info: info,
      options: options,
      bannerSource: info['bannerSource'] as String?,
      autoBanner: info['searchImages'] != false,
    );
  }

  /// Bannière automatique : d'abord une image présente dans le dossier du
  /// jeu, sinon Steam (sans clé) puis RAWG (si une clé est réglée). En
  /// arrière-plan, échec silencieux, et seulement si absent.
  Future<void> _autoBannerFor(
    String path,
    String name, {
    bool allowRawg = true,
  }) async {
    if ((await AppDatabase.instance.getSetting('auto_banner')) == 'false') return;
    final lowerName = name.toLowerCase();
    if (lowerName.contains('battle.net') || lowerName == 'ea app') return;
    final current = await AppDatabase.instance.getCategorization(path);
    if (current != null && current['banner_path'] != null) return;
    var banner = await BannerHelper.fromNearby(path, name);
    if (banner == null && allowRawg) {
      final key = await AppDatabase.instance.getSetting('rawg_api_key');
      banner = await BannerHelper.auto(name, key);
    }
    if (banner == null) return;
    await AppDatabase.instance.updateEntryExtras(path, bannerPath: banner);
    if (mounted) await _onQueryChanged(_searchController.text);
  }

  bool _bannerBackfillStarted = false;

  /// Complète une fois par lancement les bannières manquantes des jeux
  /// (Steam public, sans clé) : utile pour les jeux déjà installés.
  Future<void> _backfillMissingBanners() async {
    if (_bannerBackfillStarted) return;
    _bannerBackfillStarted = true;
    // Corrige une fois les jaquettes Battle.net erronées (recherche Steam sur
    // « Battle.net » qui affichait la pochette d'un autre jeu).
    if ((await AppDatabase.instance.getSetting('battlenet_banner_fix')) != 'true') {
      final entries = await AppDatabase.instance.search('');
      for (final e in entries) {
        final ext = (e.extension ?? '').toLowerCase();
        if (ext == 'battlenet' &&
            e.bannerPath != null &&
            e.bannerPath!.isNotEmpty) {
          await AppDatabase.instance.updateEntryExtras(
            e.path ?? e.exec,
            clearBanner: true,
          );
        }
      }
      await AppDatabase.instance.setSetting('battlenet_banner_fix', 'true');
      if (mounted) await _onQueryChanged(_searchController.text);
    }
    if ((await AppDatabase.instance.getSetting('auto_banner')) == 'false') {
      return;
    }
    final all = await AppDatabase.instance.search('');
    final candidates = all
        .where((e) =>
            e.category == 'Jeux' &&
            e.extension != 'battlenet' &&
            e.extension != 'ea' &&
            (e.bannerPath == null ||
                e.bannerPath!.isEmpty ||
                !File(e.bannerPath!).existsSync()))
        .toList();
    // Priorité aux jeux GOG (leur jaquette est souvent absente avant cette
    // version), puis les autres.
    candidates.sort((a, b) {
      final ag = (a.keywords ?? '').toLowerCase().contains('gog') ? 0 : 1;
      final bg = (b.keywords ?? '').toLowerCase().contains('gog') ? 0 : 1;
      return ag.compareTo(bg);
    });
    final missing = candidates.take(12).toList();
    if (missing.isEmpty) return;
    final key = await AppDatabase.instance.getSetting('rawg_api_key');
    for (final e in missing) {
      if (!mounted) return;
      final path = e.path ?? e.exec;
      final banner = await BannerHelper.fromNearby(path, e.name) ??
          await BannerHelper.auto(e.name, key);
      if (banner == null) continue;
      final current = await AppDatabase.instance.getCategorization(path);
      if (current == null || current['banner_path'] != null) continue;
      await AppDatabase.instance.updateEntryExtras(path, bannerPath: banner);
      if (mounted) await _onQueryChanged(_searchController.text);
    }
  }

  /// DOSBox est-il installé ? Sinon propose de l'installer dans un terminal.
  /// Retourne la commande à utiliser, ou null s'il n'est pas disponible.
  Future<String?> _ensureDosbox() async {
    final l = AppLocalizations.of(context)!;
    final found = await DosHelper.findDosbox();
    if (found != null) return found;
    if (!mounted) return null;
    final install = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.dosboxNotInstalledTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Text(
          l.dosboxNotInstalledBody,
          style: TextStyle(color: YalinColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.install, style: TextStyle(color: YalinColors.turquoise)),
          ),
        ],
      ),
    );
    if (install != true) return null;
    final family = await SystemHelper.detectDistroFamily();
    final opened = await SystemHelper.runInVisibleTerminal(
      DosHelper.buildInstallScript(family),
    );
    if (!mounted) return null;
    _showSimpleMessage(opened ? l.dosboxTerminalOpened : l.noTerminalFound);
    return null;
  }

  /// QBASIC.EXE introuvable : explique pourquoi puis laisse choisir le
  /// fichier (copié une seule fois dans le dossier de Yalın).
  Future<bool> _askForQBasic() async {
    final l = AppLocalizations.of(context)!;
    final go = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.qbasicNeedExeTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Text(
          l.qbasicNeedExeBody,
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.qbasicPickExe, style: TextStyle(color: YalinColors.turquoise)),
          ),
        ],
      ),
    );
    if (go != true || !mounted) return false;
    final src = await nativePick(context, folder: false);
    if (src == null || src.isEmpty) return false;
    final ok = await QBasicHelper.install(src);
    if (!ok && mounted) _showSimpleMessage(l.qbasicBadFile);
    return ok;
  }

  /// Programmes QBasic (.bas) : lancés dans DOSBox par QBASIC.EXE (/RUN),
  /// dossier du programme monté en C:, vitesse choisie par l'utilisateur.
  Future<void> _handleQBasic(String path) async {
    final l = AppLocalizations.of(context)!;
    final fileName = p.basename(path);
    if (!QBasicHelper.isShortDosName(fileName)) {
      _showSimpleMessage(l.qbasicShortName(fileName));
      return;
    }
    final dosbox = await _ensureDosbox();
    if (dosbox == null) return;

    // QBASIC.EXE : déjà enregistré, sinon trouvé près du programme, sinon
    // demandé une seule fois.
    var qExe = await QBasicHelper.installedExeName();
    if (qExe == null) {
      final near = await QBasicHelper.findNear(p.dirname(path));
      if (near != null) await QBasicHelper.install(near);
      qExe = await QBasicHelper.installedExeName();
    }
    if (qExe == null) {
      if (!mounted) return;
      if (!await _askForQBasic()) return;
      qExe = await QBasicHelper.installedExeName();
      if (qExe == null) return;
    }

    if (!mounted) return;
    final name = p.basenameWithoutExtension(path);
    final info = await _showCategorizeDialog(
      l.qbasicDetected,
      itemName: name,
      fileType: EntryInfo.typeLabel(l, 'bas'),
      origin: EntryInfo.originLabel(l, extension: 'bas', handler: 'dosbox'),
    );
    if (info == null) return;

    if (!mounted) return;
    final speed = await _showDosSpeedDialog();
    if (speed == null) return;

    final conf = await DosHelper.writeConfig(
      gameDir: p.dirname(path),
      exeName: fileName,
      speed: speed,
      confName: name,
      qbasicDir: QBasicHelper.dirPath,
      qbasicExe: qExe,
    );
    await _saveAndLaunch(
      path: path,
      exec: '$dosbox -conf "$conf"',
      extension: 'bas',
      handler: 'dosbox',
      info: info,
      speed: speed,
    );
  }

  /// Jeux MS-DOS (.exe DOS, .com, .bat) : lancés dans DOSBox, dossier du
  /// jeu monté en C:, vitesse (cycles) choisie par l'utilisateur.
  Future<void> _handleDos(String path) async {
    final l = AppLocalizations.of(context)!;
    final dosbox = await _ensureDosbox();
    if (dosbox == null) return;

    if (!mounted) return;
    final name = p.basenameWithoutExtension(path);
    final info = await _showCategorizeDialog(
      l.dosDetected,
      itemName: name,
      fileType: EntryInfo.typeLabel(l, 'dos'),
      origin: EntryInfo.originLabel(l, extension: 'dos', handler: 'dosbox'),
    );
    if (info == null) return;

    if (!mounted) return;
    final speed = await _showDosSpeedDialog();
    if (speed == null) return;

    final conf = await DosHelper.writeConfig(
      gameDir: p.dirname(path),
      exeName: p.basename(path),
      speed: speed,
      confName: name,
    );
    await _saveAndLaunch(
      path: path,
      exec: '$dosbox -conf "$conf"',
      extension: 'dos',
      handler: 'dosbox',
      info: info,
      speed: speed,
    );
  }

  Future<String?> _showDosSpeedDialog() {
    final l = AppLocalizations.of(context)!;
    final options = <(String, String)>[
      ('auto', l.dosSpeedAuto),
      ('slow', l.dosSpeedSlow),
      ('normal', l.dosSpeedNormal),
      ('fast', l.dosSpeedFast),
      ('max', l.dosSpeedMax),
    ];
    return showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.dosSpeedTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final o in options)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(o.$2, style: TextStyle(color: YalinColors.textPrimary)),
                onTap: () => Navigator.of(dialogContext).pop(o.$1),
              ),
            const SizedBox(height: 6),
            Text(
              l.dosSpeedHint,
              style: TextStyle(color: YalinColors.textSecondary, fontSize: 11.5),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
  }

  Future<void> _handleExe(String path) async {
    final l = AppLocalizations.of(context)!;
    if (InstallerHelper.looksLikeInstaller(p.basename(path))) {
      final choice = await askInstallOrRun(p.basename(path));
      if (choice == null) return;
      if (choice == 'install') {
        await runInstallerFlow(path);
        return;
      }
    }
    final wineInstalled = await WineHelper.isWineInstalled();
    final crossOverPath = await SystemHelper.detectCrossOver();
    final wineZguiInstalled = await WineZguiHelper.isInstalled();
    final runners = await WineRunnerHelper.listInstalled();

    // Tous les gestionnaires DÉJÀ installés — s'il y en a plusieurs,
    // l'utilisateur choisit lequel utiliser pour CETTE application
    // précisément (pas un ordre de priorité automatique). Les versions
    // privées de Wine de Yalın sont proposées à côté de celle du système.
    final available = <String, String>{
      if (wineInstalled) 'wine': WineRunnerHelper.systemExec(path, isolated: false),
      for (final r in runners)
        'runner:${r.folder}':
            WineRunnerHelper.execFor(runner: r, path: path, isolated: false),
      if (crossOverPath != null) 'crossover': '"$crossOverPath" "$path"',
      if (wineZguiInstalled) 'winezgui': 'winezgui "$path"',
    };

    String exec;
    String handlerName;

    if (available.length == 1) {
      handlerName = available.keys.first;
      exec = available.values.first;
    } else if (available.length > 1) {
      if (!mounted) return;
      final chosen = await _showHandlerChoiceDialog(available.keys.toList());
      if (chosen == null) return;
      handlerName = chosen;
      exec = available[chosen]!;
    } else {
      if (!mounted) return;
      final accepted = await _showWineRiskDialog();
      if (!accepted) return;

      if (!mounted) return;
      final variant = await _showWineVariantDialog();
      if (variant == null) return;

      final family = await SystemHelper.detectDistroFamily();

      if (variant == WineVariant.winezgui) {
        if (!mounted) return;
        final choice = await _showWineZguiInstallChoiceDialog();
        if (choice == null) return;

        // WineZGUI a lui-même besoin de Wine : on l'installe d'abord
        // (variante stable, paquet natif) avant WineZGUI.
        final wineScript = WineHelper.buildInstallScript(
          WineVariant.stable, family, null,
        );
        final nativeScript = WineZguiHelper.buildInstallScript(family);
        final flatpakScript = WineZguiHelper.buildFlatpakInstallScript();

        final fullScript = switch (choice) {
          'flatpak' => '$wineScript\n$flatpakScript',
          'both' => '$wineScript\n$nativeScript\n$flatpakScript',
          _ => '$wineScript\n$nativeScript',
        };

        final opened = await SystemHelper.runInVisibleTerminal(fullScript);
        if (!mounted) return;
        _showSimpleMessage(opened ? l.wineZguiInstallOpened : l.noTerminalFound);
        return;
      }

      // Stable/staging/devel : vérifie d'abord que le dépôt WineHQ
      // existe réellement pour ta distro (Fedora/Debian/Ubuntu) —
      // sinon propose les alternatives réellement disponibles.
      WineRepoResolution? resolution;
      if (variant != WineVariant.stable) {
        final osRelease = await SystemHelper.readOsRelease();
        resolution = await WineHelper.resolveWineHqTarget(family, osRelease);

        if (resolution == null &&
            (family == DistroFamily.fedora || family == DistroFamily.debian)) {
          if (!mounted) return;
          _showSimpleMessage(l.wineNoRepoNetworkError);
          return;
        }

        if (resolution != null && resolution.isFallback) {
          if (!mounted) return;
          final proceed = await _showWineHqFallbackDialog(resolution);
          if (proceed != true) return;
        }
      }

      final script = WineHelper.buildInstallScript(variant, family, resolution);
      final opened = await SystemHelper.runInVisibleTerminal(script);

      if (!mounted) return;
      _showSimpleMessage(opened ? l.wineInstallOpened : l.noTerminalFound);
      return;
    }

    if (!mounted) return;

    // Une version privée de Wine est enregistrée comme gestionnaire "wine"
    // avec l'identifiant de son dossier (modifiable ensuite via F2).
    InstalledRunner? chosenRunner;
    if (handlerName.startsWith('runner:')) {
      final folder = handlerName.substring('runner:'.length);
      for (final r in runners) {
        if (r.folder == folder) chosenRunner = r;
      }
      handlerName = 'wine';
    }

    final handlerLabel = chosenRunner != null
        ? chosenRunner.label
        : switch (handlerName) {
            'wine' => l.handlerWine,
            'crossover' => l.handlerCrossOver,
            'winezgui' => l.handlerWineZGUI,
            _ => handlerName,
          };
    final info = await _showCategorizeDialog(
      l.exeDetected(handlerLabel),
      itemName: p.basenameWithoutExtension(path),
      canIsolate: handlerName == 'wine',
      fileType: EntryInfo.typeLabel(l, 'exe'),
      origin: EntryInfo.originLabel(
        l,
        extension: 'exe',
        handler: handlerName,
      ),
    );
    if (info == null) return;
    if (handlerName == 'wine') {
      final isolated = info['isolate'] == true;
      if (chosenRunner != null) {
        exec = WineRunnerHelper.execFor(
          runner: chosenRunner,
          path: path,
          isolated: isolated,
        );
      } else if (isolated) {
        exec = IsolationHelper.wineExec(path, exec);
      }
    }

    await _saveAndLaunch(
      path: path,
      exec: exec,
      extension: 'exe',
      handler: handlerName,
      info: info,
      runner: chosenRunner?.folder,
    );
  }

  /// Plusieurs gestionnaires Windows sont déjà installés (Wine,
  /// CrossOver, WineZGUI) : laisse choisir lequel utiliser pour CETTE
  /// application précisément, plutôt qu'un ordre de priorité fixe.
  Future<String?> _showHandlerChoiceDialog(List<String> handlerIds) {
    final l = AppLocalizations.of(context)!;
    final hasRunners = handlerIds.any((i) => i.startsWith('runner:'));
    String labelOf(String id) {
      if (id.startsWith('runner:')) {
        return WineRunnerHelper.labelFor(id.substring('runner:'.length));
      }
      return switch (id) {
        // À côté de versions privées, Wine du système est nommé comme tel.
        'wine' => hasRunners ? l.wineRunnersSystem : l.handlerWine,
        'crossover' => l.handlerCrossOver,
        'winezgui' => l.handlerWineZGUI,
        _ => id,
      };
    }

    String subtitleOf(String id) {
      if (id.startsWith('runner:')) return l.wineRunnerChoiceSubtitle;
      return switch (id) {
        'wine' => l.directLaunch,
        'crossover' => l.alreadyInstalledOnSystem,
        'winezgui' => l.dedicatedPrefixGui,
        _ => '',
      };
    }

    return showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.whichToolTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: handlerIds
              .map((id) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(labelOf(id), style: TextStyle(color: YalinColors.textPrimary)),
                    subtitle: Text(subtitleOf(id), style: TextStyle(color: YalinColors.textSecondary)),
                    onTap: () => Navigator.of(dialogContext).pop(id),
                  ))
              .toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
  }

  /// Le dépôt WineHQ n'existe pas encore pour la version exacte
  /// détectée : montre les versions réellement disponibles côté
  /// serveur et laisse l'utilisateur choisir d'utiliser la plus
  /// récente disponible, ou d'annuler pour attendre.
  Future<bool?> _showWineHqFallbackDialog(WineRepoResolution resolution) {
    final l = AppLocalizations.of(context)!;
    final versions = '${resolution.availableAlternatives.take(8).join(', ')}'
        '${resolution.availableAlternatives.length > 8 ? '...' : ''}';
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        title: Text(l.wineHqNotYetAvailableTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Text(
          l.wineHqFallbackBody(versions, resolution.target),
          style: TextStyle(color: YalinColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancelIWait),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              l.useAnywayButton(resolution.target),
              style: TextStyle(color: YalinColors.turquoise),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveAndLaunch({
    required String path,
    required String exec,
    required String extension,
    required String handler,
    required Map<String, Object?> info,
    String? speed,
    String? runner,
    Map<String, Object?>? options,
    String? bannerSource,
    bool autoBanner = true,
    String? nameOverride,
  }) async {
    final category = info['category'] as String;
    final subcategory = (info['subcategory'] as String?) ?? '';
    final comment = subcategory.isNotEmpty ? '$category · $subcategory' : category;
    final name = nameOverride ?? p.basenameWithoutExtension(path);

    await AppDatabase.instance.saveCategorizedFile(
      path: path,
      name: name,
      exec: exec,
      comment: comment,
      keywords: '$category $subcategory $extension $handler',
      extension: extension,
      category: category,
      subcategory: subcategory,
      handler: handler,
      speed: speed,
      runner: runner,
      options: options,
    );

    // Bannière choisie pendant l'ajout, sinon automatique en arrière-plan :
    // image du dossier, puis RAWG (pour les jeux seulement, si une clé est
    // réglée).
    var bannerSet = false;
    if (bannerSource != null) {
      final imported = await BannerHelper.importFile(bannerSource, name);
      if (imported != null) {
        await AppDatabase.instance.updateEntryExtras(path, bannerPath: imported);
        bannerSet = true;
      }
    }
    if (autoBanner && !bannerSet) {
      // ignore: unawaited_futures
      _autoBannerFor(path, name, allowRawg: category == 'Jeux');
    }

    if (info['createDesktopEntry'] == true) {
      await IntegrationHelper.createDesktopEntry(
        name: name,
        exec: exec,
        comment: comment,
      );
    }
    if (info['createBundle'] == true) {
      await IntegrationHelper.createBundle(sourcePath: path, name: name);
    }

    await _onQueryChanged(_searchController.text);
    await _launchCommand(exec, workDir: _workDirFor(extension, path), label: name);
  }

  // -------------------------------------------------------------------
  // Dialogues
  // -------------------------------------------------------------------

  /// Message bref et discret (disparaît tout seul), pour confirmer qu'une
  /// action est en cours sans bloquer l'interface.
  void _toast(String message) {
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: YalinColors.textPrimary)),
        backgroundColor: YalinColors.container,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showSimpleMessage(String message) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        content: Text(message, style: TextStyle(color: YalinColors.textPrimary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text('OK', style: TextStyle(color: YalinColors.turquoise)),
          ),
        ],
      ),
    );
  }

  Future<Map<String, Object?>?> _showCategorizeDialog(
    String suggestion, {
    String? itemName,
    bool canIsolate = false,
    String? optionsKind,
    Map<String, Object?>? initialOptions,
    List<String> nearbyImages = const <String>[],
    String? fileType,
    String? origin,
  }) async {
    final apiKey = await AppDatabase.instance.getSetting('rawg_api_key');
    if (!mounted) return null;
    return showDialog<Map<String, Object?>>(
      context: context,
      builder: (dialogContext) => _CategorizeDialog(
        suggestion: suggestion,
        itemName: itemName,
        rawgApiKey: apiKey,
        canIsolate: canIsolate,
        optionsKind: optionsKind,
        initialOptions: initialOptions ?? const <String, Object?> {},
        nearbyImages: nearbyImages,
        fileType: fileType,
        origin: origin,
      ),
    );
  }

  /// Avertissement explicite avant toute installation de WineHQ : dépôt
  /// tiers, à faire à ses risques et périls — demandé explicitement par
  /// l'auteur du projet, affiché avant la moindre commande.
  Future<bool> _showWineRiskDialog() async {
    final l = AppLocalizations.of(context)!;
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        title: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: YalinColors.warning),
            const SizedBox(width: 10),
            Text(l.warningTitle, style: TextStyle(color: YalinColors.textPrimary)),
          ],
        ),
        content: Text(
          l.wineRiskBody,
          style: TextStyle(color: YalinColors.textSecondary, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              l.understoodContinue,
              style: TextStyle(color: YalinColors.turquoise),
            ),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  Future<WineVariant?> _showWineVariantDialog() {
    final l = AppLocalizations.of(context)!;
    return showDialog<WineVariant>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        title: Text(l.wineNotDetectedTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.stableRecommended, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.nativePackageSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop(WineVariant.stable),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.stagingOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.stagingSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop(WineVariant.staging),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.develOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.develSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop(WineVariant.devel),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.handlerWineZGUI, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.winezguiSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop(WineVariant.winezgui),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
  }

  /// Propose Flatpak / installation classique / les deux pour WineZGUI —
  /// jamais choisi automatiquement (voir préférence explicite contre les
  /// mises à jour Flatpak silencieuses, mais l'utilisateur reste libre
  /// de le choisir lui-même ici).
  Future<String?> _showWineZguiInstallChoiceDialog() {
    final l = AppLocalizations.of(context)!;
    return showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        title: Text(l.installWineZguiTitle, style: TextStyle(color: YalinColors.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.classicInstallRecommended, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.fromGithubSources, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('native'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.flatpakVersionOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.viaFlathub, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('flatpak'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.bothOption, style: TextStyle(color: YalinColors.textPrimary)),
              subtitle: Text(l.bothSubtitle, style: TextStyle(color: YalinColors.textSecondary)),
              onTap: () => Navigator.of(dialogContext).pop('both'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
  }

  /// Échap : ferme Yalın.
  Future<void> _onEscape() async {
    exit(0);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onHardwareKeyEvent);
    appLocale.removeListener(_onLocaleChanged);
    GamepadNav.isLauncherCurrent = null;
    GamepadNav.onLauncherMove = null;
    GamepadNav.onLauncherConfirm = null;
    GamepadNav.onLauncherBack = null;
    _windowChannel.setMethodCallHandler(null);
    _searchController.dispose();
    _searchFocusNode.dispose();
    _scrollController.dispose();
    AppDatabase.instance.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: windowStyle,
      builder: (context, style, _) {
        final frameless = style == 'frameless';
        return Scaffold(
          backgroundColor: frameless ? Colors.transparent : YalinColors.background,
          body: SizedBox.expand(
            child: Container(
              decoration: BoxDecoration(
                color: YalinColors.background,
                // Coins arrondis seulement sans bordure ; en fenêtre
                // normale, l'interface remplit toute la fenêtre.
                borderRadius: frameless ? BorderRadius.circular(16) : null,
              ),
              clipBehavior: Clip.antiAlias,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _isIndexing ? _buildSplash() : _buildMainContent(),
              ),
            ),
          ),
        );
      },
    );
  }

  /// Écran affiché brièvement pendant le scan des .desktop / l'indexation
  /// SQLite (généralement quelques dizaines à quelques centaines de ms).
  Widget _buildSplash() {
    // L'image contient déjà l'emblème centré sur le dégradé : aucun
    // texte ni icône par-dessus.
    return Container(
      key: const ValueKey('splash'),
      decoration: BoxDecoration(
        // Couleur de repli visible si l'image ne charge pas (fichier
        // absent/corrompu) : évite un écran cassé au démarrage.
        color: YalinColors.background,
        image: const DecorationImage(
          image: AssetImage('assets/images/splash_background.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return Stack(
      key: const ValueKey('main'),
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.85, -1.05),
                  radius: 1.1,
                  colors: [
                    YalinColors.accent.withValues(alpha: 0.12),
                    YalinColors.background.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
        ),
        Column(
          children: [
            _buildHeader(),
            _buildSearchField(),
            Divider(height: 1, thickness: 1, color: YalinColors.divider),
            Expanded(child: _buildResultsList()),
          ],
        ),
      ],
    );
  }

  Widget _buildHeader() {
    final l = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: YalinColors.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: YalinColors.accent.withValues(alpha: 0.25),
              ),
            ),
            child: Image.asset(
              'assets/icons/app_icon.png',
              width: 22,
              height: 22,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.rocket_launch,
                color: YalinColors.accent,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 11),
          ValueListenableBuilder<String>(
            valueListenable: appName,
            builder: (context, name, _) => Text(
              name,
              style: TextStyle(
                color: YalinColors.accent,
                fontSize: 21,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: _showSettingsDialog,
            style: IconButton.styleFrom(
              backgroundColor: YalinColors.container,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(color: YalinColors.divider),
              ),
              padding: const EdgeInsets.all(8),
              minimumSize: const Size(36, 36),
            ),
            icon: Icon(
              Icons.settings_outlined,
              color: YalinColors.textSecondary,
              size: 19,
            ),
            tooltip: l.settingsTooltip,
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: _showImportChoiceDialog,
            style: IconButton.styleFrom(
              backgroundColor: YalinColors.accent,
              foregroundColor: YalinColors.onAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(8),
              minimumSize: const Size(36, 36),
            ),
            icon: Icon(Icons.add_rounded, color: YalinColors.onAccent, size: 21),
            tooltip: l.addAppTooltip,
          ),
          ValueListenableBuilder<String>(
            valueListenable: windowStyle,
            builder: (context, style, _) {
              // Sans bordure : pas de barre de titre système, donc les
              // boutons réduire / agrandir / fermer sont dessinés ici.
              if (style != 'frameless') return const SizedBox.shrink();
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(width: 4),
                  IconButton(
                    onPressed: WindowController.minimize,
                    icon: Icon(Icons.remove, size: 18, color: YalinColors.textSecondary),
                    tooltip: l.windowMinimize,
                    splashRadius: 16,
                  ),
                  IconButton(
                    onPressed: WindowController.toggleMaximize,
                    icon: Icon(Icons.crop_square, size: 16, color: YalinColors.textSecondary),
                    tooltip: l.windowMaximize,
                    splashRadius: 16,
                  ),
                  IconButton(
                    onPressed: WindowController.close,
                    icon: Icon(Icons.close, size: 18, color: YalinColors.textSecondary),
                    tooltip: l.close,
                    splashRadius: 16,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    final l = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: TextField(
        controller: _searchController,
        focusNode: _searchFocusNode,
        autofocus: true,
        cursorColor: YalinColors.accent,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
        onChanged: (v) {
          setState(() {});
          _onQueryChanged(v);
        },
        decoration: InputDecoration(
          hintText: l.searchHint,
          hintStyle: TextStyle(color: YalinColors.textSecondary),
          filled: true,
          fillColor: YalinColors.container,
          prefixIcon: Icon(
            Icons.search_rounded,
            color: YalinColors.textSecondary,
          ),
          suffixIcon: _searchController.text.isEmpty
              ? null
              : IconButton(
                  tooltip: l.clearSearch,
                  icon: Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: YalinColors.textSecondary,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {});
                    _onQueryChanged('');
                    _searchFocusNode.requestFocus();
                  },
                ),
          contentPadding:
              const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: YalinColors.divider),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: YalinColors.divider),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: YalinColors.accent, width: 1.6),
          ),
        ),
      ),
    );
  }

  Widget _buildResultsList() {
    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: SelectableText(
              AppLocalizations.of(context)!.indexingError(_errorMessage!),
              style: TextStyle(color: YalinColors.danger, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    if (_results.isEmpty && _lutrisResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: YalinColors.container,
                shape: BoxShape.circle,
                border: Border.all(color: YalinColors.divider),
              ),
              child: Icon(
                Icons.search_rounded,
                color: YalinColors.textSecondary,
                size: 28,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              AppLocalizations.of(context)!.noResults,
              style: TextStyle(
                color: YalinColors.textSecondary,
                fontSize: 13.5,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      itemCount: _displayRows.length,
      itemExtent: _itemHeight,
      itemBuilder: (context, position) {
        final row = _displayRows[position];
        if (row is _HeaderRow) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(6, 14, 6, 4),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                row.label.toUpperCase(),
                style: TextStyle(
                  color: YalinColors.turquoise,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          );
        }

        if (row is _LutrisRow) {
          final game = row.game;
          final l = AppLocalizations.of(context)!;
          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => _installLutrisGame(game),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 3),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Icon(Icons.sports_esports, color: YalinColors.turquoise, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            game.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: YalinColors.textPrimary,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            game.stores.isEmpty
                                ? l.lutrisOnlineSubtitle
                                : '${l.lutrisOnlineSubtitle} · ${game.stores.join(' · ')}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: YalinColors.textSecondary,
                              fontSize: 11.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.download_outlined, color: YalinColors.textSecondary, size: 18),
                  ],
                ),
              ),
            ),
          );
        }

        final entryRow = row as _EntryRow;
        final app = entryRow.entry;
        final index = entryRow.resultIndex;
        final isSelected = index == _selectedIndex;
        final iconPath = IconResolver.resolve(app.icon);

        return Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            // Clic simple : sélectionner seulement (évite un lancement
            // accidentel). Double-clic, touche Entrée ou bouton Lancer
            // pour démarrer l'application.
            onTap: () {
              SoundHelper.play(SoundCue.click);
              setState(() => _selectedIndex = index);
            },
            onDoubleTap: () {
              setState(() => _selectedIndex = index);
              _launchSelected();
            },
            // Clic droit : menu Modifier / Ouvrir le dossier / Supprimer.
            onSecondaryTapUp: (details) {
              setState(() => _selectedIndex = index);
              _showRowMenu(app, details.globalPosition);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 3),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? YalinColors.turquoise.withValues(alpha: 0.12)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: isSelected
                    ? Border.all(
                        color: YalinColors.turquoise.withValues(alpha: 0.4),
                      )
                    : null,
              ),
              child: Row(
                children: [
                  _buildLeading(app, iconPath),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          app.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: isSelected
                                ? YalinColors.turquoise
                                : YalinColors.textPrimary,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (app.comment != null && app.comment!.isNotEmpty)
                          Text(
                            app.comment!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: YalinColors.textSecondary,
                              fontSize: 11.5,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (GameUpdateChecker.hasUpdate(app.path))
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Tooltip(
                        message: AppLocalizations.of(context)!.gameUpdateBadge,
                        child: Icon(
                          Icons.system_update_alt,
                          size: 17,
                          color: YalinColors.warning,
                        ),
                      ),
                    ),
                  if (isSelected) ...[
                    IconButton(
                      onPressed: _launchSelected,
                      icon: Icon(
                        Icons.play_arrow_rounded,
                        size: 20,
                        color: YalinColors.turquoise,
                      ),
                      tooltip: AppLocalizations.of(context)!.launchTooltip,
                      splashRadius: 16,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    if (app.path != null)
                      IconButton(
                        onPressed: () => _showEditEntryDialog(app),
                        icon: Icon(Icons.tune, size: 18, color: YalinColors.textSecondary),
                        tooltip: AppLocalizations.of(context)!.editEntryTooltip,
                        splashRadius: 16,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
