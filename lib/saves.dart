part of 'main.dart';

// ---------------------------------------------------------------------------
// Sauvegardes des jeux Windows installés dans un préfixe Wine : détecte
// les dossiers de sauvegarde courants, les copie dans les données de
// Yalın (~/.local/share/yalin/saves/<jeu>/<date>/) et permet de les
// restaurer. Fonction désactivée par défaut (réglage `feature_saves`).
// ---------------------------------------------------------------------------

class SaveBackup {
  final String dir;
  final DateTime date;
  final String dateLabel;

  const SaveBackup({
    required this.dir,
    required this.date,
    required this.dateLabel,
  });
}

class SaveHelper {
  /// Racine des sauvegardes (surchargée par les tests).
  static String? rootOverride;

  static String get _home => Platform.environment['HOME'] ?? '';

  static String get savesRoot =>
      rootOverride ?? p.join(_home, '.local', 'share', 'yalin', 'saves');

  static String get prefixesRoot =>
      p.join(_home, '.local', 'share', 'yalin', 'prefixes');

  /// Nom de dossier sûr dérivé du nom du jeu.
  static String safeName(String name) {
    var safe = name.trim().replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    safe = safe.replaceAll(RegExp(r'^_+|_+$'), '');
    if (safe.isEmpty || safe == '.' || safe == '..') safe = 'game';
    return safe;
  }

  /// Dossier contenant les sauvegardes d'une entrée.
  static String backupsDirFor(AppEntry e) =>
      p.join(savesRoot, safeName(e.name));

  /// Extrait le préfixe Wine d'une entrée, ou null si introuvable.
  static String? prefixForEntry(AppEntry e) {
    final exec = e.exec;
    final m = RegExp(
      r'''WINEPREFIX=(?:'([^']*)'|"([^"]*)"|([^\s]+))''',
    ).firstMatch(exec);
    final raw = m?.group(1) ?? m?.group(2) ?? m?.group(3);
    if (raw != null && raw.isNotEmpty) {
      final decoded = _unquote(raw);
      if (Directory(decoded).existsSync()) return decoded;
    }

    // Chemin de l'entrée dans les préfixes gérés par Yalın.
    final path = e.path;
    if (path != null && path.isNotEmpty) {
      final root = p.normalize(prefixesRoot);
      final np = p.normalize(path);
      if (p.isWithin(root, np)) {
        final rel = p.relative(np, from: root);
        final parts = p.split(rel);
        if (parts.isNotEmpty && parts.first != '..') {
          final candidate = parts.first == 'apps' && parts.length > 1
              ? p.join(root, 'apps', parts[1])
              : p.join(root, parts.first);
          if (Directory(candidate).existsSync()) return candidate;
        }
      }
    }

    // Commande contenant un chemin .../yalin/prefixes/<dossier>.
    final pm = RegExp(
      r'''([^\s'"]*/prefixes/(?:apps/)?[^/\s'"]+)''',
    ).firstMatch(exec);
    if (pm != null) {
      final candidate = _unquote(pm.group(1)!);
      if (Directory(candidate).existsSync()) return candidate;
    }
    return null;
  }

  static String _unquote(String s) {
    var v = s.trim();
    if (v.length >= 2 &&
        ((v.startsWith("'") && v.endsWith("'")) ||
            (v.startsWith('"') && v.endsWith('"')))) {
      v = v.substring(1, v.length - 1);
    }
    return v;
  }

  /// Dossiers de sauvegarde probables dans un préfixe Wine.
  static Future<List<String>> candidateDirs(String prefix) async {
    final out = <String>[];
    final usersDir = Directory(p.join(prefix, 'drive_c', 'users'));
    if (!await usersDir.exists()) return out;
    final users = <String>[];
    try {
      await for (final ent in usersDir.list(followLinks: false)) {
        if (ent is! Directory) continue;
        final name = p.basename(ent.path);
        if (name == 'Public' || name == 'All Users' || name == 'Default') {
          continue;
        }
        users.add(ent.path);
      }
    } catch (_) {}
    users.sort();

    Future<void> addIfExists(String path) async {
      if (out.contains(path)) return;
      try {
        if (await Directory(path).exists()) out.add(path);
      } catch (_) {}
    }

    // Sous-dossiers directs d'un dossier (triés).
    Future<List<String>> subdirsOf(String path) async {
      final subs = <String>[];
      final dir = Directory(path);
      try {
        if (!await dir.exists()) return subs;
        await for (final ent in dir.list(followLinks: false)) {
          if (ent is Directory) subs.add(ent.path);
        }
      } catch (_) {}
      subs.sort();
      return subs;
    }

    var added = 0;
    for (final user in users) {
      // Dossiers de sauvegarde classiques : on propose les sous-dossiers
      // (un par jeu) s'il y en a, sinon le dossier lui-même.
      for (final rel in const [
        'Documents/My Games',
        'Documents/Saved Games',
        'Saved Games',
      ]) {
        final base = p.join(user, rel);
        final subs = await subdirsOf(base);
        if (subs.isEmpty) {
          await addIfExists(base);
        } else {
          for (final sub in subs) {
            if (added >= 40 || out.contains(sub)) continue;
            out.add(sub);
            added++;
          }
        }
      }

      // AppData : uniquement les sous-dossiers par jeu (jamais tout
      // AppData, trop volumineux), avec une limite pour rester lisible.
      for (final rel in const ['AppData/Roaming', 'AppData/LocalLow']) {
        final subs = await subdirsOf(p.join(user, rel));
        for (final sub in subs) {
          if (added >= 40) break;
          if (out.contains(sub)) continue;
          out.add(sub);
          added++;
        }
      }
    }
    return out;
  }

  static Future<List<SaveBackup>> backupsForEntry(AppEntry e) async {
    final root = Directory(backupsDirFor(e));
    final list = <SaveBackup>[];
    if (!await root.exists()) return list;
    try {
      await for (final ent in root.list(followLinks: false)) {
        if (ent is! Directory) continue;
        final manifest = File(p.join(ent.path, 'manifest.json'));
        DateTime? saved;
        if (await manifest.exists()) {
          try {
            final decoded = jsonDecode(await manifest.readAsString());
            if (decoded is Map && decoded['saved_at'] is String) {
              saved = DateTime.tryParse(decoded['saved_at'] as String);
            }
          } catch (_) {}
        }
        if (saved == null) {
          try {
            saved = (await ent.stat()).modified;
          } catch (_) {
            saved = DateTime.fromMillisecondsSinceEpoch(0);
          }
        }
        list.add(
          SaveBackup(
            dir: ent.path,
            date: saved,
            dateLabel: _formatDate(saved),
          ),
        );
      }
    } catch (_) {}
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  static String _formatDate(DateTime dt) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(dt.day)}/${two(dt.month)}/${dt.year} '
        '${two(dt.hour)}:${two(dt.minute)}';
  }

  static String _stamp(DateTime t) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${t.year.toString().padLeft(4, '0')}${two(t.month)}${two(t.day)}'
        '-${two(t.hour)}${two(t.minute)}${two(t.second)}';
  }

  static Future<bool> _copyDir(String src, String dest) async {
    try {
      await Directory(p.dirname(dest)).create(recursive: true);
      // `cp -a src dest` copie src DANS dest s'il existe déjà : on retire
      // d'abord une destination existante pour un résultat prévisible.
      final type = await FileSystemEntity.type(dest, followLinks: false);
      if (type == FileSystemEntityType.directory) {
        await Directory(dest).delete(recursive: true);
      } else if (type != FileSystemEntityType.notFound) {
        await File(dest).delete();
      }
      final res = await SystemHelper.hostRun('cp', ['-a', src, dest]);
      return res.exitCode == 0;
    } catch (_) {
      return false;
    }
  }

  /// Crée une sauvegarde des dossiers [dirs] (chemins absolus dans le
  /// préfixe) pour l'entrée [e].
  static Future<bool> backup(AppEntry e, List<String> dirs) async {
    final prefix = prefixForEntry(e);
    if (prefix == null || dirs.isEmpty) return false;
    final now = DateTime.now();
    var stamp = _stamp(now);
    var backupDir = p.join(backupsDirFor(e), stamp);
    var suffix = 1;
    while (await Directory(backupDir).exists()) {
      backupDir = p.join(backupsDirFor(e), '$stamp-$suffix');
      suffix++;
    }
    final relDirs = <String>[];
    try {
      await Directory(backupDir).create(recursive: true);
      for (final dir in dirs) {
        final np = p.normalize(dir);
        if (!p.isWithin(prefix, np)) continue;
        if (!await Directory(np).exists()) continue;
        final rel = p.relative(np, from: prefix);
        final dest = p.join(backupDir, 'files', rel);
        if (!await _copyDir(np, dest)) {
          await Directory(backupDir).delete(recursive: true);
          return false;
        }
        relDirs.add(rel);
      }
      if (relDirs.isEmpty) {
        await Directory(backupDir).delete(recursive: true);
        return false;
      }
      final manifest = <String, Object?>{
        'saved_at': now.toIso8601String(),
        'prefix': prefix,
        'name': e.name,
        'dirs': relDirs,
      };
      await File(p.join(backupDir, 'manifest.json')).writeAsString(
        const JsonEncoder.withIndent('  ').convert(manifest),
      );
      return true;
    } catch (_) {
      try {
        if (await Directory(backupDir).exists()) {
          await Directory(backupDir).delete(recursive: true);
        }
      } catch (_) {}
      return false;
    }
  }

  /// Remet les fichiers de la sauvegarde [b] à leur place dans le préfixe.
  /// Seuls les dossiers listés dans son manifeste sont remplacés.
  static Future<bool> restore(AppEntry e, SaveBackup b) async {
    final prefix = prefixForEntry(e);
    if (prefix == null) return false;
    try {
      final manifestFile = File(p.join(b.dir, 'manifest.json'));
      if (!await manifestFile.exists()) return false;
      final decoded = jsonDecode(await manifestFile.readAsString());
      if (decoded is! Map) return false;
      final dirs = (decoded['dirs'] as List<dynamic>? ?? const [])
          .whereType<String>()
          .toList();
      if (dirs.isEmpty) return false;
      var allOk = true;
      for (final rel in dirs) {
        if (rel.isEmpty || rel.startsWith('/') || rel.contains('..')) {
          allOk = false;
          continue;
        }
        final src = p.join(b.dir, 'files', rel);
        if (!await Directory(src).exists()) {
          allOk = false;
          continue;
        }
        final dest = p.join(prefix, rel);
        if (!p.isWithin(prefix, dest)) {
          allOk = false;
          continue;
        }
        if (!await _copyDir(src, dest)) allOk = false;
      }
      return allOk;
    } catch (_) {
      return false;
    }
  }

  static Future<void> deleteBackup(SaveBackup b) async {
    try {
      final dir = Directory(b.dir);
      if (await dir.exists()) await dir.delete(recursive: true);
    } catch (_) {}
  }
}

/// Dialogue « Sauvegardes » d'une entrée : dossiers détectés, création
/// d'une sauvegarde, restauration et suppression des sauvegardes.
Future<void> showSavesDialog(BuildContext context, AppEntry entry) {
  return showDialog<void>(
    context: context,
    builder: (_) => _SavesDialog(entry: entry),
  );
}

class _SavesDialog extends StatefulWidget {
  final AppEntry entry;
  const _SavesDialog({required this.entry});

  @override
  State<_SavesDialog> createState() => _SavesDialogState();
}

class _SavesDialogState extends State<_SavesDialog> {
  bool _loading = true;
  bool _busy = false;
  String? _prefix;
  List<String> _candidates = const [];
  final Set<String> _selected = {};
  List<SaveBackup> _backups = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefix = SaveHelper.prefixForEntry(widget.entry);
    List<String> candidates = const [];
    if (prefix != null) {
      candidates = await SaveHelper.candidateDirs(prefix);
    }
    final backups = await SaveHelper.backupsForEntry(widget.entry);
    if (!mounted) return;
    setState(() {
      _prefix = prefix;
      _candidates = candidates;
      _selected
        ..clear()
        ..addAll(candidates);
      _backups = backups;
      _loading = false;
    });
  }

  void _toast(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        backgroundColor: YalinColors.container,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  String _shortPath(String dir) {
    final prefix = _prefix;
    if (prefix != null && p.isWithin(prefix, dir)) {
      final rel = p.relative(dir, from: prefix);
      return rel.replaceAll('\\', '/');
    }
    return dir;
  }

  Future<void> _createBackup() async {
    if (_busy) return;
    final l = AppLocalizations.of(context)!;
    final dirs = _candidates.where(_selected.contains).toList();
    setState(() => _busy = true);
    final ok = await SaveHelper.backup(widget.entry, dirs);
    final backups = await SaveHelper.backupsForEntry(widget.entry);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _backups = backups;
    });
    _toast(ok ? l.savesBackupCreated : l.savesBackupFailed);
  }

  Future<void> _restore(SaveBackup b) async {
    if (_busy) return;
    final l = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        title: Text(
          l.savesRestoreConfirmTitle,
          style: TextStyle(color: YalinColors.textPrimary, fontSize: 15),
        ),
        content: Text(
          l.savesRestoreConfirmBody(b.dateLabel),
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
              l.savesRestore,
              style: TextStyle(color: YalinColors.turquoise),
            ),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    final done = await SaveHelper.restore(widget.entry, b);
    if (!mounted) return;
    setState(() => _busy = false);
    _toast(done ? l.savesRestored : l.savesRestoreFailed);
  }

  Future<void> _delete(SaveBackup b) async {
    if (_busy) return;
    final l = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        title: Text(
          l.savesDeleteConfirm,
          style: TextStyle(color: YalinColors.textPrimary, fontSize: 15),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              l.savesDelete,
              style: TextStyle(color: YalinColors.danger),
            ),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await SaveHelper.deleteBackup(b);
    final backups = await SaveHelper.backupsForEntry(widget.entry);
    if (!mounted) return;
    setState(() => _backups = backups);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final grey = TextStyle(color: YalinColors.textSecondary, fontSize: 12.5);
    Widget body;
    if (_loading) {
      body = Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: CircularProgressIndicator(color: YalinColors.turquoise),
        ),
      );
    } else if (_prefix == null) {
      body = Text(l.savesNoPrefix, style: grey);
    } else {
      body = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.savesIntro, style: grey),
          const SizedBox(height: 14),
          Text(
            l.savesSelectFolders,
            style: TextStyle(
              color: YalinColors.turquoise,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 4),
          if (_candidates.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(l.savesNoCandidates, style: grey),
            )
          else
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 180),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final dir in _candidates)
                      CheckboxListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        activeColor: YalinColors.turquoise,
                        title: Text(
                          _shortPath(dir),
                          style: TextStyle(
                            color: YalinColors.textPrimary,
                            fontSize: 12.5,
                          ),
                        ),
                        value: _selected.contains(dir),
                        onChanged: _busy
                            ? null
                            : (v) => setState(() {
                                  if (v == true) {
                                    _selected.add(dir);
                                  } else {
                                    _selected.remove(dir);
                                  }
                                }),
                      ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 6),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: YalinColors.turquoise,
              foregroundColor: YalinColors.onAccent,
            ),
            onPressed: _busy || _selected.isEmpty ? null : _createBackup,
            icon: const Icon(Icons.save_outlined, size: 17),
            label: Text(l.savesCreateBackup),
          ),
          const SizedBox(height: 16),
          Divider(height: 1, color: YalinColors.divider),
          const SizedBox(height: 8),
          if (_backups.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(l.savesNoBackups, style: grey),
            )
          else
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 170),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _backups.length,
                itemBuilder: (_, i) {
                  final b = _backups[i];
                  return ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.history,
                      size: 19,
                      color: YalinColors.textSecondary,
                    ),
                    title: Text(
                      l.savesBackupLabel(b.dateLabel),
                      style: TextStyle(
                        color: YalinColors.textPrimary,
                        fontSize: 13,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextButton(
                          onPressed: _busy ? null : () => _restore(b),
                          child: Text(
                            l.savesRestore,
                            style: TextStyle(
                              color: YalinColors.turquoise,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: l.savesDelete,
                          onPressed: _busy ? null : () => _delete(b),
                          icon: Icon(
                            Icons.delete_outline,
                            size: 18,
                            color: YalinColors.danger,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      );
    }

    return AlertDialog(
      backgroundColor: YalinColors.container,
      scrollable: true,
      title: Row(
        children: [
          Icon(Icons.save_outlined, color: YalinColors.turquoise, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l.savesTitle(widget.entry.name),
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
            ),
          ),
        ],
      ),
      content: SizedBox(width: 520, child: body),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.close),
        ),
      ],
    );
  }
}
