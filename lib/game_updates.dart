part of 'main.dart';

// ---------------------------------------------------------------------------
// Vérification des mises à jour des jeux : pour les jeux Steam suivis par
// Yalın, lit le manifeste Steam (StateFlags) afin de savoir si une mise à
// jour est en attente. Les chemins concernés sont exposés via [updates]
// pour afficher un badge dans la bibliothèque. Aucune requête réseau.
// ---------------------------------------------------------------------------

class GameUpdateChecker {
  /// Chemins des entrées de la bibliothèque qui ont une mise à jour.
  static final ValueNotifier<Set<String>> updates =
      ValueNotifier<Set<String>>(<String>{});

  static bool hasUpdate(String? path) =>
      path != null && updates.value.contains(path);

  /// Vérifie les mises à jour pour les entrées de [entries] et met à jour
  /// [updates]. Ne lève jamais d'exception.
  static Future<Set<String>> checkNow(List<AppEntry> entries) async {
    final result = <String>{};
    try {
      final steamPaths = <String>{
        for (final e in entries)
          if ((e.path ?? '').startsWith('steam:')) e.path!,
      };
      if (steamPaths.isNotEmpty && await SteamHelper.isPresent()) {
        final byId = await SteamHelper.installedById();
        for (final path in steamPaths) {
          final id = path.substring('steam:'.length);
          final game = byId[id];
          if (game != null && game.updateRequired) result.add(path);
        }
      }
    } catch (_) {}
    updates.value = result;
    return result;
  }

  /// Vérifie en arrière-plan uniquement si l'utilisateur a activé
  /// l'option dans Paramètres (check_game_updates == 'true').
  static Future<void> checkInBackground(List<AppEntry> entries) async {
    try {
      final enabled =
          await AppDatabase.instance.getSetting('check_game_updates') == 'true';
      if (!enabled) return;
      await checkNow(entries);
    } catch (_) {}
  }
}
