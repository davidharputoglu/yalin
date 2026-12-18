part of 'main.dart';

// ---------------------------------------------------------------------------
// Suppression définitive : retire une entrée de la bibliothèque et efface
// aussi le dossier du jeu et son préfixe Wine dédié (créés par Yalın).
// Seuls les chemins gérés par Yalın ou clairement associés à l'entrée sont
// supprimés ; les dossiers partagés (Téléchargements, Documents, ~/.wine...)
// ne le sont jamais.
// ---------------------------------------------------------------------------

class DeleteTarget {
  final String path;
  final String kind; // game, prefix, data, file
  const DeleteTarget({required this.path, required this.kind});
}

class DeletePlan {
  final List<DeleteTarget> targets;
  const DeletePlan({this.targets = const []});
  bool get isEmpty => targets.isEmpty;
}

class UninstallHelper {
  static String _dataOf(String home) => p.join(home, '.local', 'share', 'yalin');

  static List<String> _execPrefixes(String exec) {
    final out = <String>[];
    final reWinePrefix =
        RegExp(r'''WINEPREFIX=(?:'([^']*)'|"([^"]*)"|([^\s]+))''');
    for (final m in reWinePrefix.allMatches(exec)) {
      final v = m.group(1) ?? m.group(2) ?? m.group(3);
      if (v != null && v.isNotEmpty) out.add(v);
    }
    final reArgPrefix = RegExp(
      r'''--wine-prefix(?:\s+|=)(?:'([^']*)'|"([^"]*)"|([^\s]+))''',
    );
    for (final m in reArgPrefix.allMatches(exec)) {
      final v = m.group(1) ?? m.group(2) ?? m.group(3);
      if (v != null && v.isNotEmpty) out.add(v);
    }
    return out;
  }

  /// Vrai si [path] est un préfixe Wine dédié créé par Yalın (et non un
  /// préfixe partagé par plusieurs applications).
  static bool _isAllowedPrefix(String path, String home) {
    final prefixesRoot = p.normalize(p.join(_dataOf(home), 'prefixes'));
    final n = p.normalize(path);
    if (!p.isWithin(prefixesRoot, n)) return false;
    final appsRoot = p.join(prefixesRoot, 'apps');
    if (!p.equals(n, appsRoot) && p.isWithin(appsRoot, n)) return true;
    if (p.equals(p.dirname(n), prefixesRoot) &&
        p.basename(n).startsWith('gog-')) {
      return true;
    }
    return false;
  }

  static String? _prefixFromInside(String src, String home) {
    final prefixesRoot = p.normalize(p.join(_dataOf(home), 'prefixes'));
    final n = p.normalize(src);
    if (!p.isWithin(prefixesRoot, n)) return null;
    final parts = p.split(p.relative(n, from: prefixesRoot));
    if (parts.isEmpty) return null;
    String candidate;
    if (parts[0] == 'apps') {
      if (parts.length < 2) return null;
      candidate = p.join(prefixesRoot, 'apps', parts[1]);
    } else {
      candidate = p.join(prefixesRoot, parts[0]);
    }
    return _isAllowedPrefix(candidate, home) ? candidate : null;
  }

  /// Garde-fou : refuse la racine, le dossier personnel, les dossiers
  /// partagés et les racines de données de Yalın.
  static bool isSafeTarget(String path, String homeDir) {
    if (homeDir.isEmpty) return false;
    final h = p.normalize(homeDir);
    final data = p.normalize(_dataOf(homeDir));
    final n = p.normalize(path);
    if (!p.isAbsolute(n)) return false;
    if (!p.isWithin(h, n)) return false; // jamais hors du dossier personnel
    if (p.equals(n, h) || p.equals(n, p.dirname(h)) || p.equals(n, '/')) {
      return false;
    }
    final protected = <String>{
      p.join(h, 'Desktop'),
      p.join(h, 'Bureau'),
      p.join(h, 'Downloads'),
      p.join(h, 'Téléchargements'),
      p.join(h, 'Documents'),
      p.join(h, 'Music'),
      p.join(h, 'Musique'),
      p.join(h, 'Pictures'),
      p.join(h, 'Images'),
      p.join(h, 'Videos'),
      p.join(h, 'Vidéos'),
      p.join(h, 'Public'),
      p.join(h, 'Templates'),
      p.join(h, 'Games'),
      p.join(h, 'Jeux'),
      p.join(h, 'games'),
      p.join(h, 'jeux'),
      p.join(h, '.wine'),
      p.join(h, '.local'),
      p.join(h, '.local', 'share'),
      p.join(h, '.config'),
      data,
      p.join(data, 'games'),
      p.join(data, 'prefixes'),
      p.join(data, 'prefixes', 'apps'),
      p.join(data, 'scripts'),
      p.join(data, 'gog'),
      p.join(data, 'gog', 'games'),
      p.join(data, 'epic'),
      p.join(data, 'epic', 'games'),
      p.join(data, 'wine'),
      p.join(data, 'tools'),
      p.join(data, 'banners'),
      p.join(data, 'launchers'),
      p.join(data, 'dos'),
      p.join(data, 'qbasic'),
      p.join(data, 'logs'),
      p.join(data, 'tmp'),
    }.map(p.normalize).toSet();
    if (protected.contains(n)) return false;
    return true;
  }

  static Future<bool> _isDir(String path) async {
    try {
      return await FileSystemEntity.type(path, followLinks: false) ==
          FileSystemEntityType.directory;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> _isFileOrLink(String path) async {
    try {
      final t = await FileSystemEntity.type(path, followLinks: false);
      return t == FileSystemEntityType.file || t == FileSystemEntityType.link;
    } catch (_) {
      return false;
    }
  }

  /// Cherche la racine d'un jeu GOG (dossier contenant goggame-*.info) en
  /// remontant depuis l'exécutable.
  static Future<String?> _findGogRoot(String src) async {
    var dir = p.dirname(p.normalize(src));
    for (var i = 0; i < 10; i++) {
      if (dir.isEmpty || p.equals(dir, p.dirname(dir))) break;
      if (await _isDir(dir)) {
        try {
          await for (final ent in Directory(dir).list(followLinks: false)) {
            if (ent is! File) continue;
            final name = p.basename(ent.path).toLowerCase();
            if (name.startsWith('goggame-') &&
                (name.endsWith('.info') ||
                    name.endsWith('.ico') ||
                    name.endsWith('.hashdb'))) {
              return dir;
            }
          }
        } catch (_) {}
      }
      final parent = p.dirname(dir);
      if (parent == dir) break;
      dir = parent;
    }
    return null;
  }

  /// Dossier d'installation d'un jeu Epic connu de Legendary (config
  /// installed.json), ou null.
  static Future<String?> _epicInstallDir(String appName, String home) async {
    final cfg = p.join(_dataOf(home), 'epic', 'config');
    final files = <String>[
      p.join(cfg, 'installed.json'),
      p.join(cfg, 'installed.json.bak'),
    ];
    for (final file in files) {
      try {
        final f = File(file);
        if (!await f.exists()) continue;
        final decoded = jsonDecode(await f.readAsString());
        List<dynamic> list;
        if (decoded is List) {
          list = decoded;
        } else if (decoded is Map) {
          list = decoded.values.toList();
        } else {
          continue;
        }
        for (final item in list) {
          if (item is! Map) continue;
          if (item['app_name'] == appName) {
            final pth = (item['install_path'] as String? ?? '').trim();
            if (pth.isNotEmpty) return pth;
          }
        }
      } catch (_) {}
    }
    return null;
  }

  /// Raccourcis .desktop créés par Yalın pour [entry] (marqués
  /// X-Created-By=Yalin, avec la même commande/chemin ou le même nom).
  static Future<List<String>> _yalinLaunchersFor(
    AppEntry entry,
    String home,
  ) async {
    final dir = Directory(p.join(home, '.local', 'share', 'applications'));
    if (!await dir.exists()) return const [];
    final safeName = entry.name
        .replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_')
        .toLowerCase();
    final expected = 'yalin-$safeName.desktop';
    final src = entry.path ?? '';
    final out = <String>[];
    try {
      await for (final ent in dir.list(followLinks: false)) {
        if (ent is! File) continue;
        final base = p.basename(ent.path);
        if (!base.startsWith('yalin-') || !base.endsWith('.desktop')) {
          continue;
        }
        try {
          final content = await ent.readAsString();
          if (!content.contains('X-Created-By=Yalin')) continue;
          final matchesExec = content.contains(entry.exec) ||
              (src.isNotEmpty && content.contains(src));
          if (matchesExec || base == expected) {
            out.add(p.normalize(ent.path));
          }
        } catch (_) {}
      }
    } catch (_) {}
    out.sort();
    return out;
  }

  /// Calcule les dossiers/préfixes à supprimer pour [entry].
  static Future<DeletePlan> planFor(
    AppEntry entry, {
    String? homeDir,
    bool checkExists = true,
  }) async {
    final home = homeDir ?? Platform.environment['HOME'] ?? '';
    if (home.isEmpty) return const DeletePlan();
    final data = p.normalize(_dataOf(home));
    final src = (entry.path ?? '').trim();
    final ext = (entry.extension ?? '').toLowerCase();
    final keywords = (entry.keywords ?? '').toLowerCase();

    final gameDirs = <String>{};
    final prefixes = <String>{};
    final dataDirs = <String>{};
    final files = <String>{};
    final launchers = <String>{};

    Future<void> addDir(Set<String> set, String path, {String? kind}) async {
      final n = p.normalize(path);
      if (!isSafeTarget(n, home)) return;
      if (!p.isAbsolute(n)) return;
      if (checkExists && !await _isDir(n)) return;
      set.add(n);
    }

    Future<void> addFile(Set<String> set, String path) async {
      final n = p.normalize(path);
      if (!isSafeTarget(n, home)) return;
      if (!p.isAbsolute(n)) return;
      if (checkExists && !await _isFileOrLink(n)) return;
      set.add(n);
    }

    // Préfixes référencés dans la commande de lancement.
    for (final raw in _execPrefixes(entry.exec)) {
      final norm = p.normalize(raw);
      if (_isAllowedPrefix(norm, home)) {
        await addDir(prefixes, norm);
      }
    }

    if (src.startsWith('epic:')) {
      final appName = src.substring('epic:'.length).trim();
      if (appName.isNotEmpty) {
        final safe = appName.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
        await addDir(
          prefixes,
          p.join(data, 'prefixes', 'apps', 'epic-$safe'),
        );
        var installDir = await _epicInstallDir(appName, home);
        if (installDir == null || installDir.isEmpty) {
          installDir = p.join(data, 'epic', 'games', appName);
        }
        final norm = p.normalize(installDir);
        if (p.isWithin(p.join(data, 'epic', 'games'), norm)) {
          final first =
              p.split(p.relative(norm, from: p.join(data, 'epic', 'games'))).first;
          if (first.isNotEmpty && first != '.' && first != '..') {
            await addDir(gameDirs, p.join(data, 'epic', 'games', first));
          }
        } else {
          await addDir(gameDirs, norm);
        }
      }
    } else if (src.isNotEmpty &&
        !src.startsWith('steam:') &&
        !src.startsWith('lutris:') &&
        !src.startsWith('http:') &&
        !src.startsWith('https:')) {
      final n = p.normalize(src);
      final prefix = _prefixFromInside(n, home);
      if (prefix != null) {
        await addDir(prefixes, prefix);
      } else {
        final gamesRoot = p.join(data, 'games');
        final scriptsRoot = p.join(data, 'scripts');
        final gogRoot = p.join(data, 'gog', 'games');
        final epicRoot = p.join(data, 'epic', 'games');
        bool under(String root) => p.isWithin(p.normalize(root), n);
        String? topFolder(String root) {
          if (!p.isWithin(p.normalize(root), n)) return null;
          final first = p.split(p.relative(n, from: p.normalize(root))).first;
          if (first.isEmpty || first == '.' || first == '..') return null;
          return p.join(root, first);
        }

        if (under(gamesRoot)) {
          final folder = topFolder(gamesRoot);
          if (folder != null) await addDir(gameDirs, folder);
        } else if (under(scriptsRoot)) {
          final folder = topFolder(scriptsRoot);
          if (folder != null) await addDir(gameDirs, folder);
        } else if (under(gogRoot)) {
          final folder = topFolder(gogRoot);
          if (folder != null) await addDir(gameDirs, folder);
        } else if (under(epicRoot)) {
          final folder = topFolder(epicRoot);
          if (folder != null) await addDir(gameDirs, folder);
        } else {
          // Jeu GOG installé hors du dossier par défaut : racine repérée
          // par ses fichiers goggame-*.info.
          if (keywords.contains('gog')) {
            final root = await _findGogRoot(n);
            if (root != null) await addDir(gameDirs, root);
          }
          final isDir = await _isDir(n);
          if (isDir) {
            await addDir(gameDirs, n);
          } else if (ext != 'desktop') {
            await addFile(files, n);
          }
          if (ext == 'sh') {
            final work = p.normalize(ShellLaunch.workDirFor(n, home: home));
            if (p.isWithin(p.normalize(scriptsRoot), work)) {
              await addDir(gameDirs, work);
            }
          }
        }
      }
    }

    // Dossiers de données propres au lanceur Battle.net / EA App.
    if (ext == 'battlenet') {
      await addDir(dataDirs, p.join(data, 'battlenet'));
    } else if (ext == 'ea') {
      await addDir(dataDirs, p.join(data, 'ea'));
    }

    // Raccourci .desktop créé par Yalın pour cette entrée.
    for (final launcher in await _yalinLaunchersFor(entry, home)) {
      await addFile(launchers, launcher);
    }

    // Déduplique : un dossier contenu dans un autre n'est pas listé deux fois.
    bool contains(String parent, String child) =>
        p.equals(parent, child) || p.isWithin(parent, child);

    var gameList = gameDirs.where((g) => !prefixes.any((x) => contains(x, g))).toList();
    final prefixList =
        prefixes.where((x) => !gameList.any((g) => contains(g, x))).toList();
    final dataList = dataDirs
        .where((d) => !gameList.any((g) => contains(g, d)) &&
            !prefixList.any((x) => contains(x, d)))
        .toList();
    final fileList = files
        .where((f) =>
            !gameList.any((g) => contains(g, f)) &&
            !prefixList.any((x) => contains(x, f)) &&
            !dataList.any((d) => contains(d, f)))
        .toList();
    final launcherList = launchers
        .where((f) =>
            !gameList.any((g) => contains(g, f)) &&
            !prefixList.any((x) => contains(x, f)) &&
            !dataList.any((d) => contains(d, f)))
        .toList();

    gameList.sort();
    final targets = <DeleteTarget>[
      for (final g in gameList) DeleteTarget(path: g, kind: 'game'),
      for (final x in prefixList..sort()) DeleteTarget(path: x, kind: 'prefix'),
      for (final d in dataList..sort()) DeleteTarget(path: d, kind: 'data'),
      for (final f in fileList..sort()) DeleteTarget(path: f, kind: 'file'),
      for (final f in launcherList..sort())
        DeleteTarget(path: f, kind: 'launcher'),
    ];
    return DeletePlan(targets: targets);
  }

  /// Exécute un plan de suppression. Retourne les chemins qui n'ont pas pu
  /// être supprimés (dossier protégé ou erreur de permission).
  static Future<List<String>> execute(
    DeletePlan plan, {
    String? homeDir,
  }) async {
    final home = homeDir ?? Platform.environment['HOME'] ?? '';
    final failed = <String>[];
    for (final target in plan.targets) {
      final n = p.normalize(target.path);
      if (!isSafeTarget(n, home)) {
        failed.add(target.path);
        continue;
      }
      try {
        final type = await FileSystemEntity.type(n, followLinks: false);
        if (type == FileSystemEntityType.notFound) continue;
        if (type == FileSystemEntityType.directory) {
          await Directory(n).delete(recursive: true);
        } else if (type == FileSystemEntityType.link) {
          await Link(n).delete();
        } else {
          await File(n).delete();
        }
      } catch (_) {
        failed.add(target.path);
      }
    }
    return failed;
  }

  /// Vrai si [target] peut être supprimé sans risque après le contrôle
  /// post-suppression : dans le dossier personnel, hors dossiers partagés,
  /// et pour un préfixe Wine uniquement s'il est dédié à Yalın.
  static bool canDeleteSafely(DeleteTarget target, {String? homeDir}) {
    final home = homeDir ?? Platform.environment['HOME'] ?? '';
    if (home.isEmpty) return false;
    final n = p.normalize(target.path);
    if (!isSafeTarget(n, home)) return false;
    if (target.kind == 'prefix') return _isAllowedPrefix(n, home);
    return true;
  }

  /// Contrôle après suppression : recherche les fichiers, dossiers ou
  /// préfixes encore présents et liés à [entry] (cible du plan non
  /// supprimée, préfixe partagé/hors Yalın, dossier externe, raccourci
  /// .desktop créé par Yalın, bannière...).
  static Future<List<DeleteTarget>> findRemaining(
    AppEntry entry,
    DeletePlan plan, {
    String? homeDir,
  }) async {
    final home = homeDir ?? Platform.environment['HOME'] ?? '';
    if (home.isEmpty) return const [];
    final data = p.normalize(_dataOf(home));
    final remaining = <String, DeleteTarget>{};

    Future<void> checkPath(String path, String kind) async {
      if (path.trim().isEmpty) return;
      final n = p.normalize(path);
      try {
        final t = await FileSystemEntity.type(n, followLinks: false);
        if (t != FileSystemEntityType.notFound) {
          remaining.putIfAbsent(n, () => DeleteTarget(path: n, kind: kind));
        }
      } catch (_) {}
    }

    // 1. Cibles prévues par le plan (ne devraient plus exister).
    for (final t in plan.targets) {
      await checkPath(t.path, t.kind);
    }

    // 2. Préfixes Wine référencés dans la commande, même s'ils n'ont pas
    // été supprimés automatiquement (préfixe partagé, ~/.wine, hors Yalın).
    for (final raw in _execPrefixes(entry.exec)) {
      final n = p.normalize(raw);
      if (p.isAbsolute(n)) await checkPath(n, 'prefix');
    }

    // 3. Bannière (si sa suppression a échoué).
    final banner = entry.bannerPath;
    if (banner != null && banner.isNotEmpty) {
      await checkPath(banner, 'file');
    }

    // 4. Raccourcis .desktop créés par Yalın pour cette entrée.
    for (final launcher in await _yalinLaunchersFor(entry, home)) {
      await checkPath(launcher, 'launcher');
    }

    final src = (entry.path ?? '').trim();
    final ext = (entry.extension ?? '').toLowerCase();
    final keywords = (entry.keywords ?? '').toLowerCase();

    // 5. Dossiers et préfixes connus liés à l'entrée.
    if (src.startsWith('epic:')) {
      final appName = src.substring('epic:'.length).trim();
      if (appName.isNotEmpty) {
        final safe = appName.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
        await checkPath(
          p.join(data, 'prefixes', 'apps', 'epic-$safe'),
          'prefix',
        );
        final dir = await _epicInstallDir(appName, home) ??
            p.join(data, 'epic', 'games', appName);
        await checkPath(dir, 'game');
      }
    } else if (src.isNotEmpty &&
        !src.startsWith('steam:') &&
        !src.startsWith('lutris:') &&
        !src.startsWith('http:') &&
        !src.startsWith('https:')) {
      final n = p.normalize(src);
      if (keywords.contains('gog')) {
        final root = await _findGogRoot(n);
        if (root != null) await checkPath(root, 'game');
      }
      if (ext == 'sh') {
        await checkPath(ShellLaunch.workDirFor(n, home: home), 'game');
      }
      if (ext == 'battlenet') {
        await checkPath(p.join(data, 'battlenet'), 'data');
      } else if (ext == 'ea') {
        await checkPath(p.join(data, 'ea'), 'data');
      }
      if (ext != 'desktop' && p.isWithin(home, n)) {
        await checkPath(n, 'file');
      }
      // Dossier parent dédié (hors dossier géré) encore présent après
      // suppression du seul exécutable : on le signale s'il porte le nom
      // de l'entrée et n'est pas un dossier partagé.
      final parent = p.dirname(n);
      String norm(String s) =>
          s.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
      final parentName = norm(p.basename(parent));
      final entryName = norm(entry.name);
      if (parentName.isNotEmpty &&
          entryName.isNotEmpty &&
          (parentName == entryName ||
              parentName.contains(entryName) ||
              entryName.contains(parentName)) &&
          p.isWithin(home, parent) &&
          isSafeTarget(parent, home)) {
        await checkPath(parent, 'game');
      }
    }

    // Garde les chemins les plus généraux (un dossier contient ses fichiers).
    final list = remaining.values.toList()
      ..sort((a, b) {
        final byLength = a.path.length.compareTo(b.path.length);
        return byLength != 0 ? byLength : a.path.compareTo(b.path);
      });
    final out = <DeleteTarget>[];
    for (final t in list) {
      if (out.any((o) => p.equals(o.path, t.path) || p.isWithin(o.path, t.path))) {
        continue;
      }
      out.removeWhere((o) => p.isWithin(t.path, o.path));
      out.add(t);
    }
    out.sort((a, b) => a.path.compareTo(b.path));
    return out;
  }
}

IconData _deleteKindIcon(String kind) {
  return switch (kind) {
    'prefix' => Icons.wine_bar_outlined,
    'file' => Icons.insert_drive_file_outlined,
    'launcher' => Icons.shortcut,
    _ => Icons.folder_outlined,
  };
}

String _deleteKindLabel(AppLocalizations l, String kind) {
  return switch (kind) {
    'prefix' => l.deleteForeverKindPrefix,
    'data' => l.deleteForeverKindData,
    'file' => l.deleteForeverKindFile,
    'launcher' => l.deleteForeverKindLauncher,
    _ => l.deleteForeverKindGame,
  };
}

Future<void> _showDeleteFailureDialog(
  BuildContext context,
  List<String> failed,
) async {
  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final l = AppLocalizations.of(dialogContext)!;
      return AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(
          l.deleteForeverFailedTitle,
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: Text(
          l.deleteForeverFailedBody(failed.join('\n')),
          style: TextStyle(
            color: YalinColors.textSecondary,
            fontSize: 12.5,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              'OK',
              style: TextStyle(color: YalinColors.turquoise),
            ),
          ),
        ],
      );
    },
  );
}

/// Confirme puis supprime définitivement [entries] : retire les entrées de
/// la bibliothèque, efface leurs bannières, les dossiers de jeu et les
/// préfixes Wine associés. Retourne true si les entrées ont été supprimées.
Future<bool> confirmPermanentDeleteEntries(
  BuildContext context,
  List<AppEntry> entries,
) async {
  if (entries.isEmpty) return false;
  final plans = <DeletePlan>[];
  final targets = <String, DeleteTarget>{};
  for (final e in entries) {
    final plan = await UninstallHelper.planFor(e);
    plans.add(plan);
    for (final t in plan.targets) {
      targets[t.path] = t;
    }
  }
  if (!context.mounted) return false;
  final allTargets = targets.values.toList();
  final ok = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      final l = AppLocalizations.of(dialogContext)!;
      return AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(
          l.deleteForeverTitle,
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: SizedBox(
          width: 540,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entries.length == 1
                    ? l.deleteForeverBody(entries.first.name)
                    : l.deleteForeverBodyCount(entries.length),
                style: TextStyle(
                  color: YalinColors.textSecondary,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              if (allTargets.isEmpty)
                Text(
                  l.deleteForeverNoTargets,
                  style: TextStyle(
                    color: YalinColors.textSecondary,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                )
              else ...[
                Text(
                  l.deleteForeverTargetsLabel,
                  style: TextStyle(
                    color: YalinColors.textPrimary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 230),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        for (final t in allTargets)
                          ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            minLeadingWidth: 22,
                            leading: Icon(
                              _deleteKindIcon(t.kind),
                              size: 18,
                              color: YalinColors.danger,
                            ),
                            title: Text(
                              t.path,
                              style: TextStyle(
                                color: YalinColors.textPrimary,
                                fontSize: 11.5,
                                fontFamily: 'monospace',
                              ),
                            ),
                            subtitle: Text(
                              _deleteKindLabel(l, t.kind),
                              style: TextStyle(
                                color: YalinColors.textSecondary,
                                fontSize: 10.5,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              l.deleteForeverButton,
              style: TextStyle(color: YalinColors.danger),
            ),
          ),
        ],
      );
    },
  );
  if (ok != true) return false;

  final failed = <String>[];
  for (final plan in plans) {
    failed.addAll(await UninstallHelper.execute(plan));
  }
  if (failed.isNotEmpty) {
    if (context.mounted) {
      await _showDeleteFailureDialog(context, failed);
    }
    return false;
  }

  for (final e in entries) {
    final banner = e.bannerPath;
    if (banner != null) {
      try {
        File(banner).deleteSync();
      } catch (_) {}
    }
  }
  await AppDatabase.instance.deleteEntries(
    entries.map((e) => e.path).whereType<String>().toList(),
  );

  // Contrôle après suppression : signale tout fichier, dossier ou préfixe
  // encore présent et lié à l'entrée, et propose d'effacer ceux qui peuvent
  // l'être sans risque après confirmation.
  Future<List<DeleteTarget>> collectRemaining() async {
    final remainingMap = <String, DeleteTarget>{};
    for (var i = 0; i < entries.length; i++) {
      final remaining =
          await UninstallHelper.findRemaining(entries[i], plans[i]);
      for (final t in remaining) {
        remainingMap.putIfAbsent(t.path, () => t);
      }
    }
    return remainingMap.values.toList()
      ..sort((a, b) => a.path.compareTo(b.path));
  }

  var remaining = await collectRemaining();
  var cleanedAny = false;
  while (remaining.isNotEmpty) {
    if (!context.mounted) break;
    final deletable = remaining
        .where((t) => UninstallHelper.canDeleteSafely(t))
        .toList();
    final action = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        final l = AppLocalizations.of(dialogContext)!;
        return AlertDialog(
          backgroundColor: YalinColors.container,
          scrollable: true,
          title: Text(
            l.deleteForeverCheckTitle,
            style: TextStyle(color: YalinColors.textPrimary),
          ),
          content: SizedBox(
            width: 540,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.deleteForeverCheckBody,
                  style: TextStyle(
                    color: YalinColors.textSecondary,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 230),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        for (final t in remaining)
                          ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            minLeadingWidth: 22,
                            leading: Icon(
                              _deleteKindIcon(t.kind),
                              size: 18,
                              color: YalinColors.warning,
                            ),
                            title: Text(
                              t.path,
                              style: TextStyle(
                                color: YalinColors.textPrimary,
                                fontSize: 11.5,
                                fontFamily: 'monospace',
                              ),
                            ),
                            subtitle: Text(
                              _deleteKindLabel(l, t.kind),
                              style: TextStyle(
                                color: YalinColors.textSecondary,
                                fontSize: 10.5,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  deletable.isNotEmpty
                      ? l.deleteForeverCheckSafeHint
                      : l.deleteForeverCheckHint,
                  style: TextStyle(
                    color: YalinColors.textSecondary,
                    fontSize: 11.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            if (deletable.isNotEmpty)
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop('clean'),
                child: Text(
                  l.deleteForeverCleanButton,
                  style: TextStyle(color: YalinColors.danger),
                ),
              ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop('close'),
              child: Text(
                'OK',
                style: TextStyle(color: YalinColors.turquoise),
              ),
            ),
          ],
        );
      },
    );
    if (action != 'clean' || !context.mounted) break;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l = AppLocalizations.of(dialogContext)!;
        return AlertDialog(
          backgroundColor: YalinColors.container,
          scrollable: true,
          title: Text(
            l.deleteForeverCleanTitle,
            style: TextStyle(color: YalinColors.textPrimary),
          ),
          content: SizedBox(
            width: 500,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.deleteForeverCleanBody(deletable.length),
                  style: TextStyle(
                    color: YalinColors.textSecondary,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 210),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        for (final t in deletable)
                          ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            minLeadingWidth: 22,
                            leading: Icon(
                              _deleteKindIcon(t.kind),
                              size: 18,
                              color: YalinColors.danger,
                            ),
                            title: Text(
                              t.path,
                              style: TextStyle(
                                color: YalinColors.textPrimary,
                                fontSize: 11.5,
                                fontFamily: 'monospace',
                              ),
                            ),
                            subtitle: Text(
                              _deleteKindLabel(l, t.kind),
                              style: TextStyle(
                                color: YalinColors.textSecondary,
                                fontSize: 10.5,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                l.deleteForeverCleanButton,
                style: TextStyle(color: YalinColors.danger),
              ),
            ),
          ],
        );
      },
    );
    if (confirmed != true) continue;
    if (!context.mounted) break;

    final cleanFailed = await UninstallHelper.execute(
      DeletePlan(targets: deletable),
    );
    if (cleanFailed.isNotEmpty && context.mounted) {
      await _showDeleteFailureDialog(context, cleanFailed);
    }
    if (cleanFailed.isEmpty) cleanedAny = true;
    remaining = await collectRemaining();
  }
  if (cleanedAny && remaining.isEmpty && context.mounted) {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final l = AppLocalizations.of(dialogContext)!;
        return AlertDialog(
          backgroundColor: YalinColors.container,
          content: Text(
            l.deleteForeverCleanDone,
            style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                'OK',
                style: TextStyle(color: YalinColors.turquoise),
              ),
            ),
          ],
        );
      },
    );
  }
  return true;
}
