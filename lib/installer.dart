part of 'main.dart';

// ---------------------------------------------------------------------------
// Installation de programmes Windows (.msi, et .exe d'installation) avec
// Wine. Yalın crée un environnement Wine (préfixe) dédié au programme, lance
// l'installeur, attend sa fin, puis retrouve les nouveaux .exe installés et
// propose de les ajouter à la bibliothèque.
// ---------------------------------------------------------------------------
class InstallerHelper {
  static String get _home => Platform.environment['HOME'] ?? '';

  /// Dossier par défaut des environnements Wine des programmes installés.
  static String get prefixesRoot =>
      p.join(_home, '.local', 'share', 'yalin', 'prefixes', 'apps');

  static String safeName(String s) {
    final cleaned = s.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    return cleaned.isEmpty ? 'programme' : cleaned;
  }

  /// Nom de fichier qui ressemble à un programme d'installation.
  static bool looksLikeInstaller(String fileName) {
    final n = fileName.toLowerCase();
    return (n.contains('setup') || n.contains('install')) && !n.contains('uninstall');
  }

  /// Préfixe par défaut : un dossier par programme (jamais un dossier déjà
  /// utilisé).
  static String defaultPrefixFor(String installerPath) {
    final base = safeName(p.basenameWithoutExtension(installerPath));
    var candidate = p.join(prefixesRoot, base);
    var i = 2;
    while (Directory(candidate).existsSync()) {
      candidate = p.join(prefixesRoot, '$base-$i');
      i++;
    }
    return candidate;
  }

  static const List<String> _programRoots = ['Program Files', 'Program Files (x86)'];

  // Programmes fournis par Wine lui-même à la création d'un préfixe.
  static const Set<String> _builtinDirs = {
    'internet explorer',
    'windows media player',
    'windows nt',
    'common files',
    'windows defender',
    'windows mail',
    'windows photo viewer',
    'windows portable devices',
    'microsoft.net',
    'windowspowershell',
    'windows sidebar',
    'windows journal',
    'wine',
    'wine-gecko',
    'wine-mono',
  };

  // Utilitaires qui ne sont pas "le" programme à lancer.
  static const List<String> _noisyNames = [
    'unins',
    'uninstall',
    'redist',
    'vcredist',
    'vc_redist',
    'dxsetup',
    'dxwebsetup',
    'dotnet',
    'crashreport',
    'crashpad',
    'crashhandler',
  ];

  /// Tous les .exe sous "Program Files" et "Program Files (x86)" du
  /// préfixe (ensemble vide si le préfixe n'existe pas encore).
  static Future<Set<String>> snapshotExecutables(String prefix) async {
    final result = <String>{};
    var scanned = 0;
    for (final root in _programRoots) {
      final dir = Directory(p.join(prefix, 'drive_c', root));
      if (!await dir.exists()) continue;
      try {
        await for (final e in dir.list(recursive: true, followLinks: false)) {
          if (e is! File) continue;
          if (++scanned > 40000) return result;
          if (e.path.toLowerCase().endsWith('.exe')) result.add(e.path);
        }
      } catch (_) {}
    }
    return result;
  }

  /// Nouveaux .exe apparus pendant l'installation, sans les programmes de
  /// Wine ni les utilitaires (désinstalleur, redistribuables...). Les
  /// plus proches de la racine du programme d'abord.
  static List<String> candidates(Set<String> before, Set<String> after, String prefix) {
    final root = p.join(prefix, 'drive_c');
    final out = <String>[];
    for (final path in after.difference(before)) {
      final parts = p.split(p.relative(path, from: root));
      // Program Files / <dossier du programme> / fichier.exe
      if (parts.length != 3) continue;
      if (_builtinDirs.contains(parts[1].toLowerCase())) continue;
      final name = p.basename(path).toLowerCase();
      if (_noisyNames.any(name.contains)) continue;
      out.add(path);
    }
    out.sort((a, b) {
      final da = p.split(a).length;
      final db = p.split(b).length;
      return da != db ? da.compareTo(db) : a.compareTo(b);
    });
    return out;
  }

  /// Lance l'installeur avec Wine dans [prefix] et attend sa fin. Retourne
  /// le code de sortie, ou null en cas d'échec au lancement.
  static Future<int?> run({
    required String wineBin,
    required String prefix,
    required String path,
    required bool isMsi,
  }) async {
    try {
      await Directory(prefix).create(recursive: true);
      final args = <String>[
        'WINEPREFIX=$prefix',
        'WINEDEBUG=-all',
        wineBin,
        if (isMsi) ...['msiexec', '/i', path] else path,
      ];
      final proc = await SystemHelper.hostStart(
        'env',
        args,
        workingDirectory: p.dirname(path),
      );
      // Les sorties sont vidées pour que le programme ne se bloque jamais
      // sur un tampon plein.
      // ignore: unawaited_futures
      proc.stdout.drain<void>();
      // ignore: unawaited_futures
      proc.stderr.drain<void>();
      return await proc.exitCode;
    } catch (_) {
      return null;
    }
  }
}

/// Choix des programmes à ajouter à la bibliothèque après une installation.
class _InstalledProgramsDialog extends StatefulWidget {
  final List<String> paths;
  final String prefix;
  const _InstalledProgramsDialog({required this.paths, required this.prefix});

  @override
  State<_InstalledProgramsDialog> createState() => _InstalledProgramsDialogState();
}

class _InstalledProgramsDialogState extends State<_InstalledProgramsDialog> {
  late final Set<String> _selected;

  @override
  void initState() {
    super.initState();
    // Un seul candidat : il est déjà coché.
    _selected = widget.paths.length == 1 ? {widget.paths.first} : <String>{};
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final root = p.join(widget.prefix, 'drive_c');
    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(l.installerFoundTitle, style: const TextStyle(color: Colors.white)),
      content: SizedBox(
        width: 460,
        height: 320,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.installerFoundBody,
              style: const TextStyle(color: YalinColors.textSecondary, fontSize: 12.5),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: [
                  for (final path in widget.paths)
                    CheckboxListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      activeColor: YalinColors.turquoise,
                      title: Text(p.basename(path), style: const TextStyle(color: Colors.white)),
                      subtitle: Text(
                        p.relative(p.dirname(path), from: root),
                        style: const TextStyle(color: YalinColors.textSecondary, fontSize: 11),
                      ),
                      value: _selected.contains(path),
                      onChanged: (v) => setState(() {
                        if (v == true) {
                          _selected.add(path);
                        } else {
                          _selected.remove(path);
                        }
                      }),
                    ),
                ],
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
        TextButton(
          onPressed: _selected.isEmpty
              ? null
              : () => Navigator.of(context).pop(_selected.toList()),
          child: Text(
            l.installerAddSelected,
            style: TextStyle(
              color: _selected.isEmpty ? YalinColors.textSecondary : YalinColors.turquoise,
            ),
          ),
        ),
      ],
    );
  }
}

/// Étapes de l'installation, attachées à l'écran principal (elles utilisent
/// ses boîtes de dialogue : choix de Wine, catégorie, messages...).
extension _InstallerFlow on _LauncherScreenState {
  /// Entrée du menu "+" : choisir un .exe ou un .msi d'installation.
  Future<void> pickInstaller() async {
    final l = AppLocalizations.of(context)!;
    final path = await nativePick(context, folder: false);
    if (path == null || path.isEmpty) return;
    final ext = p.extension(path).toLowerCase();
    if (ext != '.exe' && ext != '.msi') {
      if (mounted) _showSimpleMessage(l.unsupportedFileType(ext.replaceFirst('.', '')));
      return;
    }
    await runInstallerFlow(path);
  }

  /// Installeur hors ligne (GOG, etc.) : le .exe et ses fichiers .bin sont
  /// dans le même dossier. Wine est lancé avec ce dossier comme dossier de
  /// travail, donc l'installateur trouve les .bin tout seul.
  Future<void> importOfflineInstaller() async {
    final l = AppLocalizations.of(context)!;
    final path = await nativePick(context, folder: false);
    if (path == null || path.isEmpty) return;
    final ext = p.extension(path).toLowerCase();
    if (ext != '.exe' && ext != '.msi') {
      if (mounted) _showSimpleMessage(l.unsupportedFileType(ext.replaceFirst('.', '')));
      return;
    }
    var binCount = 0;
    if (ext == '.exe') {
      try {
        await for (final e in Directory(p.dirname(path)).list(followLinks: false)) {
          if (e is File && p.extension(e.path).toLowerCase() == '.bin') binCount++;
        }
      } catch (_) {}
    }
    if (!mounted) return;
    final message = binCount > 0
        ? l.offlineImportFound('$binCount')
        : l.offlineImportNoBin;
    final go = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.offlineImportTitle, style: const TextStyle(color: Colors.white)),
        content: Text(
          message,
          style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.install, style: const TextStyle(color: YalinColors.turquoise)),
          ),
        ],
      ),
    );
    if (go != true || !mounted) return;
    await runInstallerFlow(path);
  }

  /// Un .exe dont le nom ressemble à un installeur : l'installer, ou le
  /// lancer tel quel ? Retourne 'install', 'run' ou null (annulé).
  Future<String?> askInstallOrRun(String fileName) async {
    final l = AppLocalizations.of(context)!;
    return showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.installerLooksTitle, style: const TextStyle(color: Colors.white)),
        content: Text(
          l.installerLooksBody(fileName),
          style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop('run'),
            child: Text(l.installerRunAsIs),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop('install'),
            child: Text(l.install, style: const TextStyle(color: YalinColors.turquoise)),
          ),
        ],
      ),
    );
  }

  /// Où créer l'environnement Wine du programme : dossier par défaut de
  /// Yalın, ou un autre dossier (autre disque). Retourne null si annulé.
  Future<String?> askInstallPrefix(String installerPath) async {
    final l = AppLocalizations.of(context)!;
    final defaultPath = InstallerHelper.defaultPrefixFor(installerPath);
    final choice = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.installerPrefixTitle, style: const TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.installerPrefixBody,
              style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 10),
            Text(
              defaultPath,
              style: const TextStyle(
                color: YalinColors.textSecondary,
                fontSize: 11,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop('choose'),
            child: Text(l.installerPrefixChoose),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop('default'),
            child: Text(
              l.installerPrefixDefault,
              style: const TextStyle(color: YalinColors.turquoise),
            ),
          ),
        ],
      ),
    );
    if (choice == null) return null;
    if (choice == 'default') return defaultPath;
    if (!mounted) return null;
    final folder = await nativePick(context, folder: true);
    if (folder == null || folder.isEmpty) return null;
    if (await SystemHelper.isOnWindowsFilesystem(folder)) {
      if (mounted) _showSimpleMessage(l.windowsFilesystemBlockedFolder);
      return null;
    }
    final name = InstallerHelper.safeName(p.basenameWithoutExtension(installerPath));
    return p.join(folder, 'wineprefix-$name');
  }

  /// Installe un programme Windows (.exe d'installation ou .msi) avec Wine,
  /// puis ajoute le programme installé à la bibliothèque.
  Future<void> runInstallerFlow(String path) async {
    final l = AppLocalizations.of(context)!;
    final isMsi = path.toLowerCase().endsWith('.msi');

    // 1. Quelle Wine ? (celle du système et/ou une version privée)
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
          title: Text(l.wineRequiredTitle, style: const TextStyle(color: Colors.white)),
          content: Text(
            l.wineRequiredBody,
            style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13),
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
                style: const TextStyle(color: YalinColors.turquoise),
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

    // 2. Où créer l'environnement Wine du programme.
    if (!mounted) return;
    final prefix = await askInstallPrefix(path);
    if (prefix == null) return;

    // 3. Installation : on attend la fin de l'installeur (ou l'utilisateur
    // choisit de ne plus attendre).
    final before = await InstallerHelper.snapshotExecutables(prefix);
    if (!mounted) return;
    final stop = Completer<void>();
    // ignore: unawaited_futures
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(l.installerWaitTitle, style: const TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const LinearProgressIndicator(color: YalinColors.turquoise, minHeight: 3),
            const SizedBox(height: 14),
            Text(
              l.installerWaitBody,
              style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (!stop.isCompleted) stop.complete();
            },
            child: Text(l.installerStopWaiting),
          ),
        ],
      ),
    );
    await Future.any<void>([
      InstallerHelper.run(wineBin: wineBin, prefix: prefix, path: path, isMsi: isMsi)
          .then((_) {}),
      stop.future,
    ]);
    if (mounted) Navigator.of(context, rootNavigator: true).pop();

    // 4. Nouveaux programmes installés.
    final after = await InstallerHelper.snapshotExecutables(prefix);
    final found = InstallerHelper.candidates(before, after, prefix);
    if (!mounted) return;
    if (found.isEmpty) {
      _showSimpleMessage(l.installerNothingFound(prefix));
      return;
    }

    final selected = await showDialog<List<String>>(
      context: context,
      builder: (_) => _InstalledProgramsDialog(paths: found, prefix: prefix),
    );
    if (selected == null || selected.isEmpty || !mounted) return;

    // 5. Catégorie (la même pour tous les programmes choisis), puis ajout.
    final firstName = p.basenameWithoutExtension(selected.first);
    final info = await _showCategorizeDialog(
      l.categorizeQuestion(firstName),
      itemName: firstName,
    );
    if (info == null) return;
    final category = info['category'] as String;
    final subcategory = (info['subcategory'] as String?) ?? '';
    final comment = subcategory.isNotEmpty ? '$category · $subcategory' : category;

    for (final exe in selected) {
      final name = p.basenameWithoutExtension(exe);
      final exec = runner != null
          ? WineRunnerHelper.execFor(
              runner: runner,
              path: exe,
              isolated: false,
              prefix: prefix,
            )
          : WineRunnerHelper.systemExec(exe, isolated: false, prefix: prefix);
      await AppDatabase.instance.saveCategorizedFile(
        path: exe,
        name: name,
        exec: exec,
        comment: comment,
        keywords: '$category $subcategory exe wine',
        extension: 'exe',
        category: category,
        subcategory: subcategory,
        handler: 'wine',
        runner: runner?.folder,
      );
      if (category == 'Jeux') {
        // ignore: unawaited_futures
        _autoBannerFor(exe, name);
      }
    }
    await _onQueryChanged(_searchController.text);
    if (mounted) _toast(l.installerAdded(selected.length));
  }
}
