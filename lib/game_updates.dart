part of 'main.dart';

// ---------------------------------------------------------------------------
// Vérification et installation des mises à jour des jeux de la bibliothèque.
// - Steam : lit StateFlags dans les manifestes (signal non bloquant).
// - Epic : `legendary list-installed --check-updates --csv` (compte requis).
// - GOG  : mise à jour à la demande via gogdl (pas de badge automatique).
// ---------------------------------------------------------------------------

enum GameUpdateResult { ok, steamOpened, failed, unsupported }

class GameUpdateChecker {
  /// Chemins des entrées de la bibliothèque qui ont une mise à jour.
  static final ValueNotifier<Set<String>> updates =
      ValueNotifier<Set<String>>(<String>{});

  static bool hasUpdate(String? path) =>
      path != null && updates.value.contains(path);

  static bool isSteamEntry(AppEntry e) => (e.path ?? '').startsWith('steam:');

  static bool isEpicEntry(AppEntry e) => (e.path ?? '').startsWith('epic:');

  /// Identifiant GOG d'une entrée ajoutée depuis GOG (dernier nombre des
  /// mots-clés, ex. « Jeux gog Nom du jeu 123456 »).
  static int? gogId(AppEntry e) {
    final key = (e.keywords ?? '').toLowerCase();
    if (!key.contains('gog')) return null;
    final m = RegExp(r'(\d+)\s*$').firstMatch(key.trim());
    return m == null ? null : int.tryParse(m.group(1)!);
  }

  static List<AppEntry> gogEntries(List<AppEntry> entries) =>
      entries.where((e) => gogId(e) != null).toList();

  /// Entrées ayant une mise à jour en attente (Steam et Epic).
  static List<AppEntry> pendingEntries(List<AppEntry> entries) =>
      entries.where((e) => hasUpdate(e.path)).toList();

  static Future<Set<String>> checkNow(List<AppEntry> entries) async {
    final result = <String>{};
    try {
      // --- Steam ---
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

      // --- Epic (via Legendary) ---
      try {
        final hasEpic = entries.any(isEpicEntry);
        if (hasEpic && await File(EpicHelper.binaryPath).exists()) {
          final names = await EpicHelper.availableUpdates();
          for (final e in entries) {
            if (!isEpicEntry(e)) continue;
            final appName = e.path!.substring('epic:'.length);
            if (names.contains(appName)) result.add(e.path!);
          }
        }
      } catch (_) {}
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

  /// Installe la mise à jour de [entry] si possible (Epic, GOG, ou ouvre
  /// Steam pour un jeu Steam). [onOutput] reçoit la sortie de l'outil.
  static Future<GameUpdateResult> applyUpdate(
    AppEntry entry, {
    void Function(String line)? onOutput,
  }) async {
    try {
      if (isSteamEntry(entry)) {
        final id = entry.path!.substring('steam:'.length);
        await SystemHelper.openUrl('steam://install/$id');
        return GameUpdateResult.steamOpened;
      }
      if (isEpicEntry(entry)) {
        final appName = entry.path!.substring('epic:'.length);
        final ok = await EpicHelper.updateGame(appName, onOutput: onOutput);
        if (ok) _clearUpdate(entry.path);
        return ok ? GameUpdateResult.ok : GameUpdateResult.failed;
      }
      final gogId = GameUpdateChecker.gogId(entry);
      if (gogId != null) {
        final exe = entry.path ?? '';
        final gameDir = await GogHelper.findGameDir(exe);
        if (gameDir == null) return GameUpdateResult.failed;
        final platform = entry.extension == 'bin' ? 'linux' : 'windows';
        final ok = await GogHelper.updateGame(
          id: gogId,
          gameDir: gameDir,
          platform: platform,
          onOutput: onOutput,
        );
        return ok ? GameUpdateResult.ok : GameUpdateResult.failed;
      }
      return GameUpdateResult.unsupported;
    } catch (_) {
      return GameUpdateResult.failed;
    }
  }

  static void _clearUpdate(String? path) {
    if (path == null) return;
    if (updates.value.contains(path)) {
      updates.value = {...updates.value}..remove(path);
    }
  }
}
