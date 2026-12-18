part of 'main.dart';

// ---------------------------------------------------------------------------
// Manettes : profil de manette par jeu (variable SDL au lancement) et test
// simple des boutons/sticks d'une manette Linux (/dev/input/js*).
// ---------------------------------------------------------------------------

/// Profils de manette proposés par jeu. Ils changent les libellés des
/// boutons pour les manettes Nintendo (SDL).
class GamepadProfile {
  static const List<String> values = ['auto', 'xbox', 'playstation', 'nintendo'];

  static String label(String? profile, AppLocalizations l) {
    switch (profile) {
      case 'xbox':
        return l.gamepadProfileXbox;
      case 'playstation':
        return l.gamepadProfilePlaystation;
      case 'nintendo':
        return l.gamepadProfileNintendo;
      default:
        return l.gamepadProfileAuto;
    }
  }

  /// Préfixe d'environnement à ajouter à la commande de lancement.
  static String envPrefix(String? profile) {
    switch (profile) {
      case 'nintendo':
        return 'SDL_GAMECONTROLLER_USE_BUTTON_LABELS=1';
      case 'xbox':
      case 'playstation':
        return 'SDL_GAMECONTROLLER_USE_BUTTON_LABELS=0';
      default:
        return '';
    }
  }
}

/// Événement de l'API joystick Linux (structure de 8 octets).
class GamepadEvent {
  final int type; // 1 = bouton, 2 = axe
  final int number;
  final int value;
  const GamepadEvent({required this.type, required this.number, required this.value});
}

/// Décode un événement joystick Linux : horodatage 32 bits, valeur 16 bits
/// signée, type (1 bouton / 2 axe), numéro.
GamepadEvent? parseJsEvent(List<int> bytes) {
  if (bytes.length < 8) return null;
  var v = bytes[4] | (bytes[5] << 8);
  if (v >= 0x8000) v -= 0x10000;
  return GamepadEvent(type: bytes[6], number: bytes[7], value: v);
}

/// État courant d'une manette : boutons enfoncés et position des axes.
class GamepadState {
  final Set<int> buttons = <int>{};
  final Map<int, int> axes = <int, int>{};

  void apply(GamepadEvent e) {
    if (e.type == 1) {
      if (e.value != 0) {
        buttons.add(e.number);
      } else {
        buttons.remove(e.number);
      }
    } else if (e.type == 2) {
      axes[e.number] = e.value;
    }
  }
}

class GamepadHelper {
  /// Manettes détectées (/dev/input/js*).
  static Future<List<String>> devices() async {
    try {
      final dir = Directory('/dev/input');
      if (!await dir.exists()) return const [];
      final out = <String>[];
      await for (final e in dir.list(followLinks: false)) {
        final name = p.basename(e.path);
        if (name.startsWith('js') &&
            RegExp(r'^js\d+$').hasMatch(name) &&
            await File(e.path).exists()) {
          out.add(e.path);
        }
      }
      out.sort();
      return out;
    } catch (_) {
      return const [];
    }
  }
}

/// Test simple d'une manette : boutons enfoncés et valeurs des axes.
Future<void> showGamepadTestDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _GamepadTestDialog(),
  );
}

class _GamepadTestDialog extends StatefulWidget {
  const _GamepadTestDialog();

  @override
  State<_GamepadTestDialog> createState() => _GamepadTestDialogState();
}

class _GamepadTestDialogState extends State<_GamepadTestDialog> {
  bool _loading = true;
  String? _device;
  bool _failed = false;
  final GamepadState _state = GamepadState();
  RandomAccessFile? _file;
  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    final devices = await GamepadHelper.devices();
    if (!mounted) return;
    if (devices.isEmpty) {
      setState(() {
        _loading = false;
        _failed = true;
      });
      return;
    }
    final device = devices.first;
    try {
      final raf = await File(device).open(mode: FileMode.read);
      if (!mounted || _disposed) {
        await raf.close();
        return;
      }
      setState(() {
        _device = device;
        _loading = false;
        _file = raf;
      });
      // Lecture en continu : un événement = 8 octets.
      while (!_disposed) {
        final bytes = await raf.read(8);
        if (bytes.length < 8) break;
        final event = parseJsEvent(bytes);
        if (event == null) continue;
        if (!mounted || _disposed) break;
        setState(() => _state.apply(event));
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  @override
  void dispose() {
    _disposed = true;
    final f = _file;
    _file = null;
    try {
      f?.close();
    } catch (_) {}
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final buttons = _state.buttons.toList()..sort();
    final axes = _state.axes.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    Widget body;
    if (_loading) {
      body = Center(
        child: CircularProgressIndicator(color: YalinColors.accent),
      );
    } else if (_failed || _device == null) {
      body = Text(
        l.gamepadNoDevice,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
      );
    } else {
      body = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.gamepadPressButton,
            style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5),
          ),
          const SizedBox(height: 8),
          Text(
            '$_device',
            style: TextStyle(
              color: YalinColors.textSecondary,
              fontSize: 11,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(height: 14),
          Text(
            l.gamepadButtons,
            style: TextStyle(
              color: YalinColors.accent,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            buttons.isEmpty
                ? '—'
                : buttons.map((b) => 'B$b').join(', '),
            style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
          ),
          const SizedBox(height: 14),
          Text(
            l.gamepadAxes,
            style: TextStyle(
              color: YalinColors.accent,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6),
          if (axes.isEmpty)
            Text(
              '—',
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
            )
          else
            Wrap(
              spacing: 12,
              runSpacing: 4,
              children: [
                for (final a in axes.take(12))
                  Text(
                    'A${a.key}: ${a.value}',
                    style: TextStyle(
                      color: YalinColors.textPrimary,
                      fontSize: 12.5,
                      fontFamily: 'monospace',
                    ),
                  ),
              ],
            ),
        ],
      );
    }

    return AlertDialog(
      backgroundColor: YalinColors.container,
      scrollable: true,
      title: Row(
        children: [
          Icon(Icons.videogame_asset_outlined, color: YalinColors.accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l.gamepadTestTitle,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
            ),
          ),
        ],
      ),
      content: SizedBox(width: 420, child: body),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.close),
        ),
      ],
    );
  }
}
