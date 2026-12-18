part of 'main.dart';

// ---------------------------------------------------------------------------
// Navigation au gamepad : lit la manette (/dev/input/js*) et pilote
// l'interface sans souris ni clavier. Croix directionnelle ou stick pour
// se déplacer, A pour valider, B pour revenir en arrière.
// ---------------------------------------------------------------------------

class GamepadNav {
  static final ValueNotifier<bool> enabled = ValueNotifier<bool>(false);

  /// Callbacks enregistrés par l'écran principal quand il est au premier plan.
  static void Function(int dx, int dy)? onLauncherMove;
  static bool Function()? isLauncherCurrent;
  static void Function()? onLauncherConfirm;
  static void Function()? onLauncherBack;

  static void _move(int dx, int dy) {
    if (dx == 0 && dy == 0) return;
    final launcher = isLauncherCurrent?.call() ?? false;
    if (launcher && onLauncherMove != null) {
      onLauncherMove!(dx, dy);
      return;
    }
    final dir = dx < 0
        ? TraversalDirection.left
        : dx > 0
            ? TraversalDirection.right
            : dy < 0
                ? TraversalDirection.up
                : TraversalDirection.down;
    final focus = FocusManager.instance.primaryFocus;
    if (focus != null) {
      focus.focusInDirection(dir);
    } else {
      final ctx = appNavigatorKey.currentContext;
      if (ctx != null) FocusScope.of(ctx).nextFocus();
    }
  }

  static void _confirm() {
    final launcher = isLauncherCurrent?.call() ?? false;
    if (launcher && onLauncherConfirm != null) {
      onLauncherConfirm!();
      return;
    }
    final ctx = FocusManager.instance.primaryFocus?.context;
    if (ctx != null) {
      Actions.maybeInvoke(ctx, const ActivateIntent());
    }
  }

  static void _back() {
    final launcher = isLauncherCurrent?.call() ?? false;
    if (launcher && onLauncherBack != null) {
      onLauncherBack!();
      return;
    }
    appNavigatorKey.currentState?.maybePop();
  }
}

/// Enveloppe l'application et écoute la première manette détectée quand
/// la navigation au gamepad est activée.
class GamepadNavListener extends StatefulWidget {
  final Widget child;
  const GamepadNavListener({super.key, required this.child});

  @override
  State<GamepadNavListener> createState() => _GamepadNavListenerState();
}

class _GamepadNavListenerState extends State<GamepadNavListener> {
  RandomAccessFile? _file;
  bool _disposed = false;
  bool _running = false;
  DateTime _lastMove = DateTime.fromMillisecondsSinceEpoch(0);
  DateTime _lastButton = DateTime.fromMillisecondsSinceEpoch(0);
  final Set<String> _heldDirs = <String>{};

  @override
  void initState() {
    super.initState();
    GamepadNav.enabled.addListener(_onEnabledChanged);
    _onEnabledChanged();
  }

  void _onEnabledChanged() {
    if (GamepadNav.enabled.value) {
      _start();
    } else {
      _stop();
    }
  }

  Future<void> _start() async {
    if (_running || _disposed) return;
    _running = true;
    while (!_disposed && GamepadNav.enabled.value && mounted) {
      try {
        final devices = await GamepadHelper.devices();
        if (devices.isEmpty) {
          await Future<void>.delayed(const Duration(seconds: 2));
          continue;
        }
        final raf = await File(devices.first).open(mode: FileMode.read);
        if (_disposed || !GamepadNav.enabled.value) {
          await raf.close();
          break;
        }
        _file = raf;
        while (!_disposed && GamepadNav.enabled.value) {
          final bytes = await raf.read(8);
          if (bytes.length < 8) break;
          final ev = parseJsEvent(bytes);
          if (ev != null) _handleEvent(ev);
        }
      } catch (_) {
        try {
          await _file?.close();
        } catch (_) {}
        _file = null;
        await Future<void>.delayed(const Duration(seconds: 2));
      }
    }
    _running = false;
  }

  void _stop() {
    final f = _file;
    _file = null;
    try {
      f?.close();
    } catch (_) {}
  }

  void _handleEvent(GamepadEvent e) {
    final now = DateTime.now();
    if (e.type == 1) {
      if (e.value == 0) return;
      if (now.difference(_lastButton).inMilliseconds < 220) return;
      switch (e.number) {
        case 0: // A
          _lastButton = now;
          GamepadNav._confirm();
          break;
        case 1: // B
          _lastButton = now;
          GamepadNav._back();
          break;
        case 11: // Croix haut (selon pilote)
          _emitMove(0, -1, now);
          break;
        case 12: // Croix bas
          _emitMove(0, 1, now);
          break;
        case 13: // Croix gauche
          _emitMove(-1, 0, now);
          break;
        case 14: // Croix droite
          _emitMove(1, 0, now);
          break;
      }
      return;
    }
    if (e.type != 2) return;
    // Axes 0/1 : stick gauche. Axes 6/7 : croix directionnelle (hat).
    const threshold = 16000;
    String dir = '';
    int dx = 0;
    int dy = 0;
    if (e.number == 0 || e.number == 6) {
      if (e.value < -threshold) {
        dir = 'l';
        dx = -1;
      } else if (e.value > threshold) {
        dir = 'r';
        dx = 1;
      }
    } else if (e.number == 1 || e.number == 7) {
      if (e.value < -threshold) {
        dir = 'u';
        dy = -1;
      } else if (e.value > threshold) {
        dir = 'd';
        dy = 1;
      }
    }
    if (dir.isEmpty) {
      if (e.number == 0 || e.number == 6) {
        _heldDirs.remove('l');
        _heldDirs.remove('r');
      } else if (e.number == 1 || e.number == 7) {
        _heldDirs.remove('u');
        _heldDirs.remove('d');
      }
      return;
    }
    final changed = _heldDirs.add(dir);
    if (changed || now.difference(_lastMove).inMilliseconds >= 280) {
      _emitMove(dx, dy, now);
    }
  }

  void _emitMove(int dx, int dy, DateTime now) {
    if (now.difference(_lastMove).inMilliseconds < 260) return;
    _lastMove = now;
    GamepadNav._move(dx, dy);
  }

  @override
  void dispose() {
    _disposed = true;
    GamepadNav.enabled.removeListener(_onEnabledChanged);
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
