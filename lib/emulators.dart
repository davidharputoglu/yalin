part of 'main.dart';

// ---------------------------------------------------------------------------
// Émulateurs : détection des émulateurs installés, association des
// extensions de ROMs et ajout d'un dossier de jeux à la bibliothèque.
// ---------------------------------------------------------------------------

class EmulatorDef {
  final String name;
  final List<String> commands;
  final List<String> extensions;
  const EmulatorDef(this.name, this.commands, this.extensions);
}

class DetectedEmulator {
  final EmulatorDef def;
  final String binary;
  const DetectedEmulator(this.def, this.binary);
}

class EmulatorHelper {
  static const List<EmulatorDef> defs = [
    EmulatorDef(
      'mGBA',
      ['mgba-qt', 'mgba'],
      ['gba', 'gb', 'gbc', 'srl'],
    ),
    EmulatorDef('Snes9x', ['snes9x-gtk', 'snes9x'], ['sfc', 'smc']),
    EmulatorDef('FCEUX', ['fceux'], ['nes', 'fds', 'unf']),
    EmulatorDef('Mupen64Plus', ['mupen64plus'], ['n64', 'z64', 'v64']),
    EmulatorDef('melonDS', ['melonDS', 'melonds'], ['nds']),
    EmulatorDef('Azahar / Citra', ['azahar', 'citra-qt', 'citra'], ['3ds', 'cia', 'cci']),
    EmulatorDef('PPSSPP', ['ppsspp-qt', 'PPSSPPQt', 'ppsspp', 'ppsspp-sdl'], ['cso', 'pbp']),
    EmulatorDef('DuckStation', ['duckstation-qt', 'duckstation'], ['cue', 'm3u']),
    EmulatorDef('PCSX2', ['pcsx2-qt', 'pcsx2'], ['iso', 'chd']),
    EmulatorDef('Dolphin', ['dolphin-emu', 'dolphin'], ['rvz', 'wbfs', 'gcm', 'dol', 'wia']),
    EmulatorDef('Flycast', ['flycast'], ['cdi', 'gdi']),
    EmulatorDef('BlastEm', ['blastem', 'genesis-plus-gx'], ['md', 'gen', 'smd']),
    EmulatorDef('RetroArch', ['retroarch'], []),
  ];

  static Future<List<DetectedEmulator>> detect() async {
    final out = <DetectedEmulator>[];
    for (final def in defs) {
      for (final cmd in def.commands) {
        if (await SystemHelper.commandExists(cmd)) {
          out.add(DetectedEmulator(def, cmd));
          break;
        }
      }
    }
    return out;
  }

  static Future<String?> _emuForExt(String ext, List<DetectedEmulator>? list) async {
    final installed = list ?? await detect();
    for (final e in installed) {
      if (e.def.extensions.contains(ext)) return e.binary;
    }
    return null;
  }

  /// true si au moins un émulateur connu (même non installé) prend en
  /// charge cette extension.
  static bool isSupportedExtension(String ext) {
    final e = ext.toLowerCase();
    return defs.any((d) => d.extensions.contains(e));
  }

  static Future<String?> binaryForExtension(String ext) =>
      _emuForExt(ext.toLowerCase(), null);

  static String execFor(String binary, String path) =>
      '${shellQuote(binary)} ${shellQuote(path)}';

  static String? _emulatorNameForExt(String ext, List<DetectedEmulator> installed) {
    for (final e in installed) {
      if (e.def.extensions.contains(ext)) return e.def.name;
    }
    return null;
  }

  /// Ajoute à la bibliothèque les ROMs compatibles trouvées dans [folder]
  /// (récursif). Une ROM n'est ajoutée que si un émulateur installé la
  /// prend en charge. Retourne le nombre d'entrées ajoutées.
  static Future<int> importFolder(String folder) async {
    final installed = await detect();
    if (installed.isEmpty) return 0;
    var added = 0;
    try {
      final dir = Directory(folder);
      if (!await dir.exists()) return 0;
      await for (final e in dir.list(recursive: true, followLinks: false)) {
        if (e is! File) continue;
        final ext = p.extension(e.path).toLowerCase().replaceFirst('.', '');
        if (ext.isEmpty) continue;
        final binary = await _emuForExt(ext, installed);
        if (binary == null) continue;
        try {
          final existing = await AppDatabase.instance.getCategorization(e.path);
          if (existing != null) continue;
          await AppDatabase.instance.saveCategorizedFile(
            path: e.path,
            name: p.basenameWithoutExtension(e.path),
            exec: execFor(binary, e.path),
            comment: 'Jeux',
            keywords: 'Jeux emulator $ext ${_emulatorNameForExt(ext, installed) ?? ''}',
            extension: ext,
            category: 'Jeux',
            subcategory: '',
            handler: 'emulator',
          );
          added++;
        } catch (_) {}
      }
    } catch (_) {}
    return added;
  }
}

Future<void> showEmulatorsDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _EmulatorsDialog(),
  );
}

class _EmulatorsDialog extends StatefulWidget {
  const _EmulatorsDialog();

  @override
  State<_EmulatorsDialog> createState() => _EmulatorsDialogState();
}

class _EmulatorsDialogState extends State<_EmulatorsDialog> {
  bool _loading = true;
  bool _scanning = false;
  List<DetectedEmulator> _detected = const [];
  String? _message;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await EmulatorHelper.detect();
    if (!mounted) return;
    setState(() {
      _detected = list;
      _loading = false;
    });
  }

  Future<void> _addFolder() async {
    final l = AppLocalizations.of(context)!;
    final folder = await nativePick(context, folder: true);
    if (folder == null || folder.isEmpty || !mounted) return;
    setState(() {
      _scanning = true;
      _message = null;
    });
    final count = await EmulatorHelper.importFolder(folder);
    if (!mounted) return;
    setState(() {
      _scanning = false;
      _message = count == 0 ? l.emulatorsScanNone : l.emulatorsScanDone(count);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: YalinColors.container,
      scrollable: true,
      title: Row(
        children: [
          Icon(Icons.sports_esports_outlined, color: YalinColors.accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l.settingsSectionEmulators,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: 440,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.emulatorsHint,
              style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5),
            ),
            const SizedBox(height: 12),
            Text(
              l.emulatorsDetected,
              style: TextStyle(
                color: YalinColors.accent,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 6),
            if (_loading)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: YalinColors.accent,
                    ),
                  ),
                ),
              )
            else if (_detected.isEmpty)
              Text(
                l.emulatorsNone,
                style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
              )
            else
              for (final e in _detected)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Icon(Icons.check, size: 15, color: YalinColors.accent),
                      const SizedBox(width: 6),
                      Text(
                        '${e.def.name} (${e.binary})',
                        style: TextStyle(
                          color: YalinColors.textPrimary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: _scanning ? null : _addFolder,
              icon: _scanning
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.create_new_folder_outlined, size: 17),
              label: Text(l.emulatorsAddFolder),
            ),
            if (_message != null) ...[
              const SizedBox(height: 8),
              Text(
                _message!,
                style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5),
              ),
            ],
          ],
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
