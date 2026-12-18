part of 'main.dart';

// ---------------------------------------------------------------------------
// Suivi du temps de jeu : enregistre la date du dernier lancement et la
// durée d'utilisation de chaque entrée de la bibliothèque. Fonction
// désactivée par défaut (réglage `feature_playtime`).
// ---------------------------------------------------------------------------

class PlaytimeTracker {
  static const String settingKey = 'feature_playtime';

  static Timer? _timer;
  static bool _ticking = false;

  /// true si l'utilisateur a activé le suivi du temps de jeu.
  static Future<bool> enabled() async =>
      (await AppDatabase.instance.getSetting(settingKey)) == 'true';

  /// Démarre la surveillance des jeux en cours. Sans effet si le suivi
  /// est désactivé. Ne lève jamais d'exception.
  static Future<void> init() async {
    try {
      await tick();
    } catch (_) {}
    _timer ??= Timer.periodic(const Duration(seconds: 20), (_) {
      // ignore: discarded_futures
      tick();
    });
  }

  /// Mémorise le début d'un lancement (PID + heure). Sans effet si le
  /// suivi est désactivé ou si l'entrée n'a pas de chemin.
  static Future<void> onLaunch(AppEntry entry, int? pid) async {
    final path = entry.path;
    if (path == null || path.isEmpty || pid == null) return;
    try {
      if (!await enabled()) return;
      final now = DateTime.now().millisecondsSinceEpoch;
      await AppDatabase.instance.setLaunchState(
        path,
        pid: pid,
        sinceMs: now,
        heartbeatMs: now,
        lastLaunchedIso: DateTime.now().toIso8601String(),
      );
    } catch (_) {}
  }

  /// Vérifie les jeux en cours : met à jour leur signe de vie s'ils
  /// tournent encore, sinon ajoute la durée mesurée au temps de jeu.
  static Future<void> tick() async {
    if (_ticking) return;
    _ticking = true;
    try {
      final entries = await AppDatabase.instance.listLibrary();
      for (final e in entries) {
        final path = e.path;
        if (path == null || path.isEmpty) continue;
        final pid = e.runningPid;
        final since = e.runningSince;
        if (pid == null && since == null) continue;
        final nowMs = DateTime.now().millisecondsSinceEpoch;
        if (pid != null && await isProcessAlive(pid)) {
          await AppDatabase.instance.touchLaunchHeartbeat(path, nowMs);
          continue;
        }
        // Processus terminé (ou état incomplet) : on finalise la durée
        // écoulée entre le lancement et le dernier signe de vie.
        if (since != null) {
          final heartbeat = e.runningHeartbeat ?? nowMs;
          final add = elapsedSeconds(since, heartbeat);
          await AppDatabase.instance.finishLaunch(path, add);
        } else {
          await AppDatabase.instance.clearLaunchState(path);
        }
      }
    } catch (_) {
      // Ne jamais bloquer l'interface à cause du suivi.
    } finally {
      _ticking = false;
    }
  }

  /// true si le processus [pid] existe encore (Linux : /proc/<pid>).
  static Future<bool> isProcessAlive(int pid) async {
    if (pid <= 1) return false;
    try {
      return await Directory('/proc/$pid').exists();
    } catch (_) {
      return false;
    }
  }

  /// Durée en secondes entre [sinceMs] et [heartbeatMs] (jamais négative).
  static int elapsedSeconds(int sinceMs, int heartbeatMs) {
    final diff = heartbeatMs - sinceMs;
    if (diff <= 0) return 0;
    return (diff / 1000).round();
  }

  /// Formate une durée en « X h Y min » (ou « 0 h 1 min » pour moins
  /// d'une minute non nulle) dans la langue de l'interface.
  static String formatDuration(int seconds, AppLocalizations l) {
    if (seconds < 0) seconds = 0;
    var hours = seconds ~/ 3600;
    var minutes = (seconds % 3600) ~/ 60;
    if (seconds > 0 && hours == 0 && minutes == 0) minutes = 1;
    return l.playtimeDuration(hours, minutes);
  }

  /// Résumé affiché dans la bibliothèque : temps de jeu et dernier
  /// lancement. Retourne null si le suivi est désactivé ou sans donnée.
  static String? summary(AppEntry e, AppLocalizations l) {
    final parts = <String>[];
    if (e.playtimeSeconds > 0) {
      parts.add(
        '${l.playtimeLabel}: ${formatDuration(e.playtimeSeconds, l)}',
      );
    }
    final raw = e.lastLaunched;
    if (raw != null && raw.isNotEmpty) {
      final dt = DateTime.tryParse(raw);
      final date = dt == null ? raw : _formatDate(dt);
      parts.add(l.playtimeLastLaunch(date));
    }
    if (parts.isEmpty) return null;
    return parts.join(' · ');
  }

  /// Résumé quand seul le suivi est activé mais qu'aucun lancement n'a
  /// encore été enregistré pour cette entrée.
  static String noLaunchSummary(AppLocalizations l) =>
      '${l.playtimeLabel}: ${l.playtimeNever}';

  static String _formatDate(DateTime dt) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(dt.day)}/${two(dt.month)}/${dt.year} '
        '${two(dt.hour)}:${two(dt.minute)}';
  }

  /// Arrête le minuteur (tests, fermeture).
  static void dispose() {
    _timer?.cancel();
    _timer = null;
  }
}
