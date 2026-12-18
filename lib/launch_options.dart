part of 'main.dart';

// ---------------------------------------------------------------------------
// Réglages de lancement propres à chaque élément de la bibliothèque :
//  - scripts .sh : terminal affiché ou non, ouvert dans le dossier du
//    programme ou non ;
//  - Flash (.swf) : réglages de Ruffle (qualité, plein écran, rendu
//    graphique, vitesse...).
// Ils sont enregistrés (JSON) avec l'élément, puis la commande de lancement
// est reconstruite à partir d'eux.
// ---------------------------------------------------------------------------

extension AppEntryLaunchOptions on AppEntry {
  /// Réglages de lancement enregistrés (vide si aucun).
  Map<String, Object?> get launchOptions {
    final raw = optionsJson;
    if (raw == null || raw.isEmpty) return <String, Object?>{};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) return Map<String, Object?>.from(decoded);
    } catch (_) {}
    return <String, Object?>{};
  }
}

/// Commande de lancement d'un .swf avec Ruffle (options de la ligne de
/// commande de Ruffle : --quality, --fullscreen, --no-gui, --graphics,
/// --frame-rate).
class RuffleLaunch {
  /// Ruffle à utiliser : celui du système s'il existe, sinon la copie de
  /// Yalın (null si aucun).
  static Future<String?> resolveCommand() async {
    if (await SystemHelper.commandExists('ruffle')) return 'ruffle';
    if (await RuffleUpdater.isManagedInstalled()) {
      return await RuffleUpdater.managedBinaryPath();
    }
    return null;
  }

  static String buildExec(
    String ruffleCmd,
    String swfPath,
    Map<String, Object?> options,
  ) {
    final args = <String>[];
    final quality = options['quality'];
    if (quality is String && quality.isNotEmpty) {
      args.addAll(['--quality', quality]);
    }
    if (options['fullscreen'] == true) args.add('--fullscreen');
    if (options['noGui'] == true) args.add('--no-gui');
    final graphics = options['graphics'];
    if (graphics is String && graphics.isNotEmpty) {
      args.addAll(['--graphics', graphics]);
    }
    final frameRate = options['frameRate'];
    if (frameRate is num && frameRate > 0) {
      args.addAll(['--frame-rate', '$frameRate']);
    }
    return [shellQuote(ruffleCmd), ...args, shellQuote(swfPath)].join(' ');
  }
}

/// Commande de lancement d'un script .sh : en arrière-plan (sans terminal)
/// ou dans un terminal visible, ouvert ou non dans le dossier du programme.
class ShellLaunch {
  /// Réglages par défaut (Paramètres → Lancement des programmes). Par
  /// défaut : pas de terminal, et s'il est affiché, ouvert dans le dossier
  /// du programme.
  static Future<Map<String, Object?>> defaultOptions() async {
    final db = AppDatabase.instance;
    return <String, Object?>{
      'terminal': (await db.getSetting('sh_terminal')) == 'true',
      'runInDir': (await db.getSetting('sh_term_in_dir')) != 'false',
    };
  }

  /// Devine les réglages d'un élément ancien (sans réglages enregistrés) à
  /// partir de sa commande.
  static Map<String, Object?> guess(String exec) {
    const terminals = [
      'gnome-terminal',
      'konsole',
      'xfce4-terminal',
      'xterm',
      'mate-terminal',
      'tilix',
      'alacritty',
      'kitty',
    ];
    final inDir = exec.contains('--working-directory') ||
        exec.contains('--workdir') ||
        exec.contains('cd ');
    return <String, Object?>{
      'terminal': terminals.any(exec.contains),
      'runInDir': inDir,
      'terminalInDir': inDir,
    };
  }

  /// Dossier du programme pour le lancement. Les anciens réglages
  /// n'avaient que « terminalInDir » : il sert de repli.
  static bool runInDir(Map<String, Object?> options) {
    if (options.containsKey('runInDir')) return options['runInDir'] != false;
    return options['terminalInDir'] != false;
  }

  /// Dossier de travail dédié à un script .sh, dans les données de Yalın :
  /// ~/.local/share/yalin/scripts/<nom-du-script>/
  static String scriptsRoot({String? home}) => p.join(
        home ?? Platform.environment['HOME'] ?? '',
        '.local',
        'share',
        'yalin',
        'scripts',
      );

  static String workDirFor(String scriptPath, {String? home}) {
    final base = p.basenameWithoutExtension(scriptPath).trim();
    var safe = base.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    if (safe.isEmpty || safe == '.' || safe == '..') safe = 'script';
    return p.join(scriptsRoot(home: home), safe);
  }

  /// Crée le dossier dédié du script s'il n'existe pas et retourne son chemin.
  static String ensureWorkDir(String scriptPath, {String? home}) {
    final dir = workDirFor(scriptPath, home: home);
    try {
      Directory(dir).createSync(recursive: true);
    } catch (_) {}
    return dir;
  }

  static String buildExec(
    String script,
    Map<String, Object?> options,
    String? terminal, {
    String? workDir, // Dossier du programme (si le script lancé est une enveloppe)
  }) {
    final s = shellQuote(script);
    final d = shellQuote(workDir ?? p.dirname(script));
    final show = options['terminal'] == true && terminal != null;
    final inDir = runInDir(options);
    const home = r'"$HOME"';
    // Sans terminal : lancé en arrière-plan, dans le dossier du programme
    // ou dans le dossier personnel.
    if (!show) return inDir ? 'cd $d && $s' : 'cd $home && $s';
    switch (terminal) {
      case 'gnome-terminal':
        return inDir ? 'gnome-terminal --working-directory=$d -- $s' : 'gnome-terminal -- $s';
      case 'konsole':
        return inDir ? 'konsole --workdir $d -e $s' : 'konsole -e $s';
      case 'xfce4-terminal':
        return inDir ? 'xfce4-terminal --working-directory=$d -x $s' : 'xfce4-terminal -x $s';
      default:
        final inner = inDir ? 'cd $d && exec $s' : 'cd $home && exec $s';
        return '$terminal -e sh -c ${shellQuote(inner)}';
    }
  }
}

/// Journal de lancement : les 64 premiers Ko de messages d'un programme et
/// son code de sortie sont gardés, pour pouvoir expliquer pourquoi un
/// programme s'arrête juste après son lancement (au lieu de ne rien dire).
class LaunchDiagnostics {
  static String get dir => p.join(
        Platform.environment['HOME'] ?? '',
        '.local',
        'share',
        'yalin',
        'logs',
      );

  // La sortie est bornée à 64 Ko : "head" s'arrête puis "cat" vide le reste,
  // pour que le programme ne soit jamais interrompu ni ne remplisse le disque.
  static const String _script = r'''#!/bin/sh
# Généré par Yalın : lance une commande en gardant ses premiers messages
# et son code de sortie.
LOG="$1"; EXITF="$2"; CMD="$3"
rm -f "$EXITF"
{ sh -c "$CMD"; echo $? > "$EXITF"; } 2>&1 | { head -c 65536 > "$LOG"; cat > /dev/null; }
''';

  /// Prépare le script et les fichiers d'un nouveau lancement.
  static Future<({String script, String log, String exit})?> prepare() async {
    try {
      final d = Directory(dir);
      await d.create(recursive: true);
      final scriptFile = File(p.join(dir, 'run.sh'));
      await scriptFile.writeAsString(_script);
      await _cleanup(d);
      final id = DateTime.now().millisecondsSinceEpoch;
      return (
        script: scriptFile.path,
        log: p.join(dir, 'launch-$id.log'),
        exit: p.join(dir, 'launch-$id.exit'),
      );
    } catch (_) {
      return null;
    }
  }

  // Garde les 40 derniers fichiers de journal.
  static Future<void> _cleanup(Directory d) async {
    try {
      final files = <File>[];
      await for (final e in d.list()) {
        if (e is File && p.basename(e.path).startsWith('launch-')) files.add(e);
      }
      if (files.length <= 40) return;
      files.sort((a, b) => a.path.compareTo(b.path));
      for (final f in files.take(files.length - 40)) {
        try {
          await f.delete();
        } catch (_) {}
      }
    } catch (_) {}
  }

  /// Dernières lignes du journal (vide si rien).
  static Future<String> tail(String logPath, {int lines = 25}) async {
    try {
      final bytes = await File(logPath).readAsBytes();
      final text = utf8.decode(bytes, allowMalformed: true).trim();
      if (text.isEmpty) return '';
      final all = text.split('\n');
      return all.skip(all.length > lines ? all.length - lines : 0).join('\n');
    } catch (_) {
      return '';
    }
  }
}

/// Éditeur des réglages de lancement ('sh' ou 'swf'), utilisé à l'ajout
/// (dialogue de catégorie) et dans "Modifier". Appelle [onChanged] à chaque
/// changement avec l'ensemble des réglages.
class LaunchOptionsEditor extends StatefulWidget {
  final String kind; // 'sh' ou 'swf'
  final Map<String, Object?> initial;
  final ValueChanged<Map<String, Object?>> onChanged;
  const LaunchOptionsEditor({
    super.key,
    required this.kind,
    required this.initial,
    required this.onChanged,
  });

  @override
  State<LaunchOptionsEditor> createState() => _LaunchOptionsEditorState();
}

class _LaunchOptionsEditorState extends State<LaunchOptionsEditor> {
  late Map<String, Object?> _o;
  late final TextEditingController _frameRate;

  @override
  void initState() {
    super.initState();
    _o = Map<String, Object?>.of(widget.initial);
    final fr = _o['frameRate'];
    _frameRate = TextEditingController(text: fr is num ? '$fr' : '');
  }

  @override
  void dispose() {
    _frameRate.dispose();
    super.dispose();
  }

  void _set(String key, Object? value) {
    setState(() {
      if (value == null) {
        _o.remove(key);
      } else {
        _o[key] = value;
      }
    });
    widget.onChanged(Map<String, Object?>.of(_o));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    const sectionStyle = TextStyle(
      color: YalinColors.turquoise,
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.8,
    );
    const greyStyle = TextStyle(color: YalinColors.textSecondary, fontSize: 11.5);

    Widget toggle(
      String title,
      bool value,
      ValueChanged<bool> onChanged, {
      bool enabled = true,
    }) {
      return SwitchListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        activeThumbColor: YalinColors.turquoise,
        title: Text(
          title,
          style: TextStyle(
            color: enabled ? Colors.white : YalinColors.textSecondary,
            fontSize: 13.5,
          ),
        ),
        value: value,
        onChanged: enabled ? onChanged : null,
      );
    }

    Widget chips(
      List<(String?, String)> options,
      Object? current,
      ValueChanged<String?> onSelect,
    ) {
      return Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          for (final o in options)
            ChoiceChip(
              label: Text(o.$2, style: const TextStyle(fontSize: 12)),
              selected: current == o.$1,
              onSelected: (_) => onSelect(o.$1),
            ),
        ],
      );
    }

    if (widget.kind == 'sh') {
      final show = _o['terminal'] == true;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.optShellSection, style: sectionStyle),
          const SizedBox(height: 4),
          toggle(l.optTerminalShow, show, (v) => _set('terminal', v)),
          toggle(
            l.optRunInDir,
            ShellLaunch.runInDir(_o),
            (v) => _set('runInDir', v),
          ),
        ],
      );
    }

    // Flash (.swf) : réglages Ruffle
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.optRuffleSection, style: sectionStyle),
        const SizedBox(height: 8),
        Text(l.optQuality, style: const TextStyle(color: YalinColors.textSecondary, fontSize: 12.5)),
        const SizedBox(height: 4),
        chips(
          [
            (null, l.dosSpeedAuto),
            ('low', l.optQualityLow),
            ('medium', l.optQualityMedium),
            ('high', l.optQualityHigh),
            ('best', l.optQualityBest),
          ],
          _o['quality'],
          (v) => _set('quality', v),
        ),
        const SizedBox(height: 6),
        toggle(l.optFullscreen, _o['fullscreen'] == true, (v) => _set('fullscreen', v ? true : null)),
        toggle(l.optNoGui, _o['noGui'] == true, (v) => _set('noGui', v ? true : null)),
        const SizedBox(height: 4),
        Text(l.optGraphics, style: const TextStyle(color: YalinColors.textSecondary, fontSize: 12.5)),
        const SizedBox(height: 4),
        chips(
          [
            (null, l.dosSpeedAuto),
            ('vulkan', 'Vulkan'),
            ('gl', 'OpenGL'),
          ],
          _o['graphics'],
          (v) => _set('graphics', v),
        ),
        const SizedBox(height: 2),
        Text(l.optGraphicsHint, style: greyStyle),
        const SizedBox(height: 10),
        TextField(
          controller: _frameRate,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: l.optFrameRate,
            labelStyle: const TextStyle(color: YalinColors.textSecondary),
          ),
          onChanged: (text) {
            final v = double.tryParse(text.trim().replaceAll(',', '.'));
            _set(
              'frameRate',
              (v != null && v > 0) ? (v == v.roundToDouble() ? v.toInt() : v) : null,
            );
          },
        ),
        const SizedBox(height: 4),
        Text(l.optFrameRateHint, style: greyStyle),
      ],
    );
  }
}
