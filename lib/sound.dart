part of 'main.dart';

// ---------------------------------------------------------------------------
// Sons d'interface : courts, doux et neutres. Chaque son correspond à une
// action précise (clic, ouverture, retour, bascule, lancement, validation,
// erreur, suppression, notification). Pas de jingles de victoire ou de défaite.
// Lus avec pw-play, paplay ou aplay selon ce qui est installé.
// ---------------------------------------------------------------------------
enum SoundCue {
  click,
  open,
  back,
  toggleOn,
  toggleOff,
  launch,
  success,
  error,
  delete,
  notify,
}

extension SoundCueFile on SoundCue {
  String get file {
    switch (this) {
      case SoundCue.click:
        return 'click.wav';
      case SoundCue.open:
        return 'open.wav';
      case SoundCue.back:
        return 'back.wav';
      case SoundCue.toggleOn:
        return 'toggle_on.wav';
      case SoundCue.toggleOff:
        return 'toggle_off.wav';
      case SoundCue.launch:
        return 'launch.wav';
      case SoundCue.success:
        return 'success.wav';
      case SoundCue.error:
        return 'error.wav';
      case SoundCue.delete:
        return 'delete.wav';
      case SoundCue.notify:
        return 'notify.wav';
    }
  }
}

class SoundHelper {
  static final ValueNotifier<bool> enabled = ValueNotifier<bool>(true);
  static bool _initialized = false;
  static bool _playerChecked = false;
  static String? _player;
  static String? _cacheDir;
  static final Map<SoundCue, DateTime> _lastPlayed = {};
  static DateTime? _lastAny;

  /// Charge le réglage « Sons de l'interface » (activé par défaut).
  static Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    try {
      final v = await AppDatabase.instance.getSetting('ui_sounds');
      enabled.value = v != 'false';
    } catch (_) {}
  }

  static Future<void> setEnabled(bool value) async {
    enabled.value = value;
    try {
      await AppDatabase.instance
          .setSetting('ui_sounds', value ? 'true' : 'false');
    } catch (_) {}
    if (value) play(SoundCue.toggleOn);
  }

  static Future<String?> _findPlayer() async {
    if (_playerChecked) return _player;
    _playerChecked = true;
    for (final p in ['pw-play', 'paplay', 'aplay']) {
      if (await SystemHelper.commandExists(p)) {
        _player = p;
        break;
      }
    }
    return _player;
  }

  /// Extrait le WAV dans ~/.cache/yalin/sounds (accessible aussi depuis
  /// l'hôte en Flatpak) et retourne son chemin.
  static Future<String?> _assetPath(SoundCue cue) async {
    final home = Platform.environment['HOME'] ?? '';
    final dir = _cacheDir ??=
        p.join(home.isNotEmpty ? home : Directory.systemTemp.path,
            '.cache', 'yalin', 'sounds');
    final f = File(p.join(dir, cue.file));
    try {
      final data = await rootBundle.load('assets/sounds/${cue.file}');
      final bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
      if (!await f.exists() || await f.length() != bytes.length) {
        await Directory(dir).create(recursive: true);
        final tmp = File('${f.path}.tmp');
        await tmp.writeAsBytes(bytes, flush: true);
        await tmp.rename(f.path);
      }
      return f.path;
    } catch (_) {
      return null;
    }
  }

  /// Joue un son d'interface. Sans lecteur audio disponible, ne fait rien.
  static Future<void> play(SoundCue cue) async {
    if (!enabled.value) return;
    try {
      final now = DateTime.now();
      final lastCue = _lastPlayed[cue];
      if (lastCue != null &&
          now.difference(lastCue).inMilliseconds < 50) {
        return;
      }
      final lastAny = _lastAny;
      if (lastAny != null &&
          now.difference(lastAny).inMilliseconds < 20) {
        return;
      }
      _lastPlayed[cue] = now;
      _lastAny = now;
      final player = await _findPlayer();
      if (player == null) return;
      final path = await _assetPath(cue);
      if (path == null) return;
      final args = player == 'aplay' ? ['-q', path] : [path];
      final proc = await SystemHelper.hostStart(
        player,
        args,
        mode: ProcessStartMode.detached,
      );
      unawaited(proc.exitCode.catchError((_) => -1));
    } catch (_) {}
  }
}

/// Sons automatiques à la navigation : ouverture d'un écran ou d'un dialogue,
/// retour sur un écran précédent, fermeture d'un dialogue (clic discret).
class SoundNavigatorObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (previousRoute == null && route.isFirst) return;
    SoundHelper.play(SoundCue.open);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // Seul le retour entre écrans (PageRoute) joue « retour ». La fermeture
    // d'un dialogue, d'un menu ou d'une feuille joue un clic discret.
    if (route is PageRoute<dynamic>) {
      SoundHelper.play(SoundCue.back);
    } else {
      SoundHelper.play(SoundCue.click);
    }
  }
}
