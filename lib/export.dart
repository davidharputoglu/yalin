part of 'main.dart';

// ---------------------------------------------------------------------------
// Export des applications et de la configuration de Yalın vers un disque
// externe formaté en système de fichiers Linux (ext4, ext3, btrfs, xfs...).
// Les disques Windows (NTFS, exFAT, FAT) sont refusés : les permissions
// Linux et les liens symboliques n'y sont pas fiables.
// ---------------------------------------------------------------------------

/// Résultat d'un export.
class ExportResult {
  final bool ok;
  final String folder;
  final int exported; // applications avec fichiers copiés
  final int metadataOnly; // applications sans fichiers (système ou introuvable)
  final String message;
  const ExportResult({
    required this.ok,
    this.folder = '',
    this.exported = 0,
    this.metadataOnly = 0,
    this.message = '',
  });
}

class ExportHelper {
  /// Systèmes de fichiers Linux acceptés pour le disque d'export.
  /// `stat -f -c %T` renvoie « ext2/ext3 » pour ext2, ext3 et ext4.
  static const Set<String> linuxFilesystems = {
    'ext2',
    'ext3',
    'ext4',
    'ext2/ext3',
    'ext4dev',
    'btrfs',
    'xfs',
    'f2fs',
    'jfs',
    'reiserfs',
    'reiser4',
    'zfs',
    'bcachefs',
    'nilfs2',
    'minix',
    'ufs',
    'ocfs2',
    'gfs2',
  };

  static bool isLinuxFilesystemType(String? fsType) {
    if (fsType == null) return false;
    final t = fsType.trim().toLowerCase();
    if (t.isEmpty) return false;
    return linuxFilesystems.contains(t);
  }

  /// Vérifie que [path] est bien sur un système de fichiers Linux.
  static Future<bool> isOnLinuxFilesystem(String path) async {
    final fs = await SystemHelper.filesystemTypeOf(path);
    return isLinuxFilesystemType(fs);
  }

  static String _stamp(DateTime t) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${t.year.toString().padLeft(4, '0')}${two(t.month)}${two(t.day)}'
        '-${two(t.hour)}${two(t.minute)}${two(t.second)}';
  }

  static String appsExportDir(String destination, {DateTime? now}) =>
      p.join(destination, 'Yalin-Applications-${_stamp(now ?? DateTime.now())}');

  static String configExportDir(String destination, {DateTime? now}) =>
      p.join(destination, 'Yalin-Config-${_stamp(now ?? DateTime.now())}');

  static String _safeName(String value, {String fallback = 'app'}) {
    var safe = value.trim().replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    if (safe.isEmpty || safe == '.' || safe == '..') safe = fallback;
    return safe;
  }

  static String _yalinData(String home) =>
      p.join(home, '.local', 'share', 'yalin');

  static bool _isSharedFolder(String folder, String home) {
    final f = p.normalize(folder);
    final h = p.normalize(home);
    if (p.equals(f, h) || p.equals(f, '/')) return true;
    const systemRoots = [
      '/usr',
      '/opt',
      '/var',
      '/etc',
      '/bin',
      '/sbin',
      '/lib',
      '/lib64',
      '/tmp',
      '/run',
      '/boot',
      '/dev',
      '/proc',
      '/sys',
    ];
    for (final root in systemRoots) {
      if ((p.equals(f, root) || p.isWithin(root, f)) &&
          !p.isWithin(h, f)) {
        return true;
      }
    }
    final shared = <String>[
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
      _yalinData(h),
      p.join(_yalinData(h), 'games'),
      p.join(_yalinData(h), 'prefixes'),
      p.join(_yalinData(h), 'scripts'),
      p.join(_yalinData(h), 'gog'),
      p.join(_yalinData(h), 'battlenet'),
      p.join(_yalinData(h), 'wine'),
      p.join(_yalinData(h), 'tools'),
      p.join(_yalinData(h), 'banners'),
      p.join(_yalinData(h), 'launchers'),
      p.join(_yalinData(h), 'dos'),
      p.join(_yalinData(h), 'qbasic'),
      p.join(_yalinData(h), 'logs'),
      p.join(_yalinData(h), 'tmp'),
    ];
    for (final s in shared) {
      if (p.equals(f, p.normalize(s))) return true;
    }
    return false;
  }

  /// Liste les fichiers/dossiers à copier pour une application de la
  /// bibliothèque : le programme et ses données (dossier du jeu, préfixe
  /// Wine, dossier de travail d'un script...).
  static Future<List<String>> sourcesForEntry(AppEntry e, String home) async {
    final src = e.path;
    if (src == null || src.isEmpty) return const [];
    final type = await FileSystemEntity.type(src, followLinks: false);
    if (type == FileSystemEntityType.notFound) return const [];
    if (type == FileSystemEntityType.directory) return [src];

    final data = _yalinData(home);
    final sources = <String>[];

    // Dossiers gérés par Yalın : on exporte tout le dossier de l'application.
    final gamesRoot = p.join(data, 'games');
    final appsPrefixesRoot = p.join(data, 'prefixes', 'apps');
    final gogGamesRoot = p.join(data, 'gog', 'games');
    final battleNetRoot = p.join(data, 'battlenet');

    void addManaged(String root, {required bool wholeRoot}) {
      if (p.equals(src, root)) {
        if (wholeRoot) sources.add(root);
        return;
      }
      if (!p.isWithin(root, src)) return;
      if (wholeRoot) {
        sources.add(root);
        return;
      }
      final rel = p.relative(src, from: root);
      final first = p.split(rel).first;
      if (first.isNotEmpty && first != '.' && first != '..') {
        sources.add(p.join(root, first));
      }
    }

    addManaged(gamesRoot, wholeRoot: false);
    addManaged(appsPrefixesRoot, wholeRoot: false);
    addManaged(gogGamesRoot, wholeRoot: false);
    addManaged(battleNetRoot, wholeRoot: true);

    // Préfixe GOG Windows : ~/.local/share/yalin/prefixes/gog-<id>.
    final prefixesRoot = p.join(data, 'prefixes');
    if (p.isWithin(prefixesRoot, src)) {
      final rel = p.relative(src, from: prefixesRoot);
      final first = p.split(rel).first;
      if (first.isNotEmpty && first != '..' && first != 'apps') {
        final candidate = p.join(prefixesRoot, first);
        if (await Directory(candidate).exists()) sources.add(candidate);
      }
    }

    final ext = (e.extension ?? '').toLowerCase();
    final parent = p.dirname(src);

    // Script .sh : le script (ou son dossier dédié) + son dossier de travail.
    if (ext == 'sh') {
      if (_isSharedFolder(parent, home)) {
        sources.add(src);
      } else {
        sources.add(parent);
      }
      final work = ShellLaunch.workDirFor(src, home: home);
      if (await Directory(work).exists()) sources.add(work);
    }

    // Préfixe Wine référencé dans la commande (WINEPREFIX='...').
    final prefixMatch = RegExp(
      r'''WINEPREFIX=(?:'([^']*)'|"([^"]*)"|([^\s]+))''',
    ).firstMatch(e.exec);
    final prefix =
        prefixMatch?.group(1) ?? prefixMatch?.group(2) ?? prefixMatch?.group(3);
    if (prefix != null &&
        prefix.isNotEmpty &&
        await Directory(prefix).exists()) {
      sources.add(prefix);
    }

    // Fichier ordinaire : le fichier, ou son dossier s'il s'agit d'un
    // dossier de jeu dédié (pas un dossier partagé comme Téléchargements).
    if (sources.isEmpty) {
      if (ext == 'desktop') {
        final userApps = p.join(home, '.local', 'share', 'applications');
        if (p.isWithin(userApps, src)) {
          sources.add(src);
        }
        // Application système (/usr/share/applications...) : fiche seulement.
      } else if (ext == 'steam' || ext == 'lutris') {
        // Chemin virtuel (steam:<id>, lutris:...) : fiche seulement.
        if (type == FileSystemEntityType.file) sources.add(src);
      } else if (_isSharedFolder(parent, home)) {
        sources.add(src);
      } else {
        sources.add(parent);
      }
    }

    // Dédoublonne : enlève les chemins déjà contenus dans un autre.
    final unique = <String>[];
    for (final s in sources) {
      if (unique.any((u) => p.equals(u, s) || p.isWithin(u, s))) continue;
      unique.removeWhere((u) => p.isWithin(s, u));
      unique.add(s);
    }
    return unique;
  }

  static Future<bool> _copyEntity(String src, String dest) async {
    try {
      final type = await FileSystemEntity.type(src, followLinks: false);
      if (type == FileSystemEntityType.notFound) return false;
      await Directory(p.dirname(dest)).create(recursive: true);
      if (await FileSystemEntity.type(dest, followLinks: false) !=
          FileSystemEntityType.notFound) {
        return false;
      }
      final res = await SystemHelper.hostRun('cp', ['-a', src, dest]);
      if (res.exitCode == 0) return true;
      // Repli sans `cp` : on retire d'abord une copie partielle éventuelle.
      try {
        final partial = await FileSystemEntity.type(dest, followLinks: false);
        if (partial == FileSystemEntityType.directory) {
          await Directory(dest).delete(recursive: true);
        } else if (partial != FileSystemEntityType.notFound) {
          await File(dest).delete();
        }
      } catch (_) {}
      if (type == FileSystemEntityType.directory) {
        await Directory(dest).create(recursive: true);
        await for (final ent in Directory(src).list(followLinks: false)) {
          final childDest = p.join(dest, p.basename(ent.path));
          if (!await _copyEntity(ent.path, childDest)) return false;
        }
        return true;
      }
      if (type == FileSystemEntityType.link) {
        await Link(dest).create(await Link(src).target());
        return true;
      }
      await File(src).copy(dest);
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Exporte les applications de la bibliothèque (jeux et utilitaires) :
  /// fichiers des applications, bannières et manifeste JSON.
  static Future<ExportResult> exportApplications({
    required String destination,
    required List<AppEntry> entries,
    String? homeDir,
    DateTime? now,
    void Function(double? progress, String message)? onProgress,
  }) async {
    final home = homeDir ?? Platform.environment['HOME'] ?? '';
    final root = appsExportDir(destination, now: now);
    try {
      await Directory(root).create(recursive: true);
      final filesRoot = Directory(p.join(root, 'files'));
      await filesRoot.create(recursive: true);
      final bannersRoot = Directory(p.join(root, 'banners'));
      await bannersRoot.create(recursive: true);
      final iconsRoot = Directory(p.join(root, 'icons'));
      await iconsRoot.create(recursive: true);

      final manifestEntries = <Map<String, Object?>>[];
      final copiedSources = <String, String>{}; // source -> chemin relatif
      var exported = 0;
      var metadataOnly = 0;

      for (var i = 0; i < entries.length; i++) {
        final e = entries[i];
        onProgress?.call(i / entries.length, e.name);
        final safe = _safeName(e.name, fallback: 'app-${i + 1}');
        final itemDirName = '${(i + 1).toString().padLeft(3, '0')}-$safe';
        final itemDir = p.join(filesRoot.path, itemDirName);
        final exportedFiles = <String>[];
        var hasFiles = false;

        final sources = await sourcesForEntry(e, home);
        for (final source in sources) {
          String? existing = copiedSources[source];
          if (existing == null) {
            for (final copied in copiedSources.entries) {
              if (p.isWithin(copied.key, source)) {
                existing = copied.value;
                break;
              }
            }
          }
          if (existing != null) {
            exportedFiles.add(existing);
            hasFiles = true;
            continue;
          }
          final dest = p.join(itemDir, p.basename(source));
          if (await _copyEntity(source, dest)) {
            final rel = p.relative(dest, from: root);
            copiedSources[source] = rel;
            exportedFiles.add(rel);
            hasFiles = true;
          }
        }

        // Bannière (image de la bibliothèque).
        String? bannerRel;
        final banner = e.bannerPath;
        if (banner != null &&
            banner.isNotEmpty &&
            await File(banner).exists()) {
          final destBanner = p.join(
            bannersRoot.path,
            '$itemDirName${p.extension(banner)}',
          );
          if (await _copyEntity(banner, destBanner)) {
            bannerRel = p.relative(destBanner, from: root);
          }
        }

        // Icône locale (si c'est un fichier, pas un nom de thème).
        String? iconRel;
        final icon = e.icon;
        if (icon != null &&
            icon.isNotEmpty &&
            icon.startsWith('/') &&
            await File(icon).exists()) {
          final destIcon = p.join(
            iconsRoot.path,
            '$itemDirName${p.extension(icon)}',
          );
          if (await _copyEntity(icon, destIcon)) {
            iconRel = p.relative(destIcon, from: root);
          }
        }

        if (hasFiles) {
          exported++;
        } else {
          metadataOnly++;
        }

        manifestEntries.add({
          'name': e.name,
          'exec': e.exec,
          'icon': e.icon,
          'icon_file': iconRel,
          'comment': e.comment,
          'keywords': e.keywords,
          'source_path': e.sourcePath,
          'category': e.category,
          'subcategory': e.subcategory,
          'path': e.path,
          'extension': e.extension,
          'speed': e.speed,
          'banner_path': e.bannerPath,
          'banner': bannerRel,
          'handler': e.handler,
          'runner': e.runner,
          'options': e.optionsJson,
          'files': exportedFiles,
          'files_exported': hasFiles,
        });
      }

      final manifest = <String, Object?>{
        'type': 'yalin-applications',
        'format': 1,
        'yalin_version': kYalinVersion,
        'exported_at': DateTime.now().toIso8601String(),
        'count': entries.length,
        'exported_with_files': exported,
        'metadata_only': metadataOnly,
        'entries': manifestEntries,
      };
      await File(p.join(root, 'manifest.json')).writeAsString(
        const JsonEncoder.withIndent('  ').convert(manifest),
      );
      onProgress?.call(1, '');
      return ExportResult(
        ok: true,
        folder: root,
        exported: exported,
        metadataOnly: metadataOnly,
      );
    } catch (e) {
      return ExportResult(ok: false, folder: root, message: '$e');
    }
  }

  /// Exporte toute la configuration de Yalın : base de données (réglages,
  /// bibliothèque), bannières, scripts, lanceurs, session GOG, DOS/QBasic,
  /// entrées .desktop créées par Yalın...
  /// Les jeux et les outils (Wine, Ruffle, GOG, préfixes) ne sont pas
  /// inclus : ils s'exportent avec les applications.
  static Future<ExportResult> exportConfig({
    required String destination,
    String? homeDir,
    String? supportDir,
    DateTime? now,
    void Function(double? progress, String message)? onProgress,
  }) async {
    final home = homeDir ?? Platform.environment['HOME'] ?? '';
    final dataDir = _yalinData(home);
    final root = configExportDir(destination, now: now);
    try {
      await Directory(root).create(recursive: true);
      onProgress?.call(0.05, '');

      // 1. Base de données SQLite (et ses fichiers WAL/SHM éventuels).
      String supportPath;
      if (supportDir != null && supportDir.isNotEmpty) {
        supportPath = supportDir;
      } else {
        try {
          supportPath = (await getApplicationSupportDirectory()).path;
        } catch (_) {
          supportPath = dataDir;
        }
      }
      final dbDirs = <String>{supportPath, dataDir};
      final copiedDbNames = <String>{};
      for (final dir in dbDirs) {
        for (final suffix in ['', '-wal', '-shm']) {
          final src = p.join(dir, 'yalin.db$suffix');
          if (!await File(src).exists()) continue;
          final name = 'yalin.db$suffix';
          if (!copiedDbNames.add(name)) continue;
          final dest = p.join(root, 'database', name);
          await _copyEntity(src, dest);
        }
      }
      onProgress?.call(0.25, '');

      // 2. Dossier de données de Yalın, sauf les applications et outils.
      const excludedTop = {
        'tmp',
        'logs',
        'games',
        'prefixes',
        'wine',
        'tools',
        'battlenet',
      };
      final included = <String>[];
      if (await Directory(dataDir).exists()) {
        await for (final ent in Directory(dataDir).list(followLinks: false)) {
          final name = p.basename(ent.path);
          if (excludedTop.contains(name)) continue;
          if (name == 'yalin.db' ||
              name == 'yalin.db-wal' ||
              name == 'yalin.db-shm') {
            continue; // déjà copié dans database/
          }
          if (name == 'gog') {
            // Session et configuration GOG seulement (pas les jeux ni gogdl).
            final gogDir = Directory(ent.path);
            if (await gogDir.exists()) {
              await for (final sub in gogDir.list(followLinks: false)) {
                final subName = p.basename(sub.path);
                if (subName == 'games' ||
                    subName == 'gogdl' ||
                    subName.startsWith('gogdl-')) {
                  continue;
                }
                final dest = p.join(root, 'data', 'gog', subName);
                if (await _copyEntity(sub.path, dest)) {
                  included.add(p.relative(dest, from: root));
                }
              }
            }
            continue;
          }
          final dest = p.join(root, 'data', name);
          if (await _copyEntity(ent.path, dest)) {
            included.add(p.relative(dest, from: root));
          }
        }
      }
      onProgress?.call(0.75, '');

      // 3. Entrées .desktop créées par Yalın dans le menu applications.
      final appsDir = Directory(p.join(home, '.local', 'share', 'applications'));
      if (await appsDir.exists()) {
        await for (final ent in appsDir.list(followLinks: false)) {
          final name = p.basename(ent.path);
          if (ent is File &&
              name.startsWith('yalin-') &&
              name.endsWith('.desktop')) {
            final dest = p.join(root, 'desktop-entries', name);
            if (await _copyEntity(ent.path, dest)) {
              included.add(p.relative(dest, from: root));
            }
          }
        }
      }

      final manifest = <String, Object?>{
        'type': 'yalin-config',
        'format': 1,
        'yalin_version': kYalinVersion,
        'exported_at': DateTime.now().toIso8601String(),
        'included': included,
        'excluded': [
          'games',
          'prefixes',
          'wine',
          'tools',
          'battlenet',
          'gog/games',
          'gog/gogdl',
          'tmp',
          'logs',
        ],
      };
      await File(p.join(root, 'manifest.json')).writeAsString(
        const JsonEncoder.withIndent('  ').convert(manifest),
      );
      onProgress?.call(1, '');
      return ExportResult(ok: true, folder: root);
    } catch (e) {
      return ExportResult(ok: false, folder: root, message: '$e');
    }
  }
}

// ---------------------------------------------------------------------------
// Import : applications et configuration exportées par ExportHelper.
// L'import ne supprime et n'écrase jamais les entrées existantes.
// ---------------------------------------------------------------------------

class ImportHelper {
  static const String appsManifestType = 'yalin-applications';
  static const String configManifestType = 'yalin-config';

  /// Lit le manifeste d'un dossier d'export ; retourne null si le dossier
  /// n'est pas un export Yalın du type attendu.
  static Future<Map<String, dynamic>?> readManifest(
    String folder,
    String expectedType,
  ) async {
    try {
      final file = File(p.join(folder, 'manifest.json'));
      if (!await file.exists()) return null;
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! Map) return null;
      final map = Map<String, dynamic>.from(decoded);
      if (map['type'] != expectedType) return null;
      return map;
    } catch (_) {
      return null;
    }
  }

  /// Nom de dossier sûr pour un élément importé.
  static String safeEntryName(String name) {
    final safe = name
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9._-]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    if (safe.isEmpty || safe == '.' || safe == '..') return 'app';
    if (safe.length > 60) return safe.substring(0, 60);
    return safe;
  }

  /// Remplace les chemins de l'ancien PC par les nouveaux dans une commande.
  static String rewriteExecPath(
    String exec,
    String oldPath,
    String newPath,
  ) {
    if (oldPath.isEmpty || newPath.isEmpty || oldPath == newPath) return exec;
    return exec.replaceAll(oldPath, newPath);
  }

  static Map<String, Object?>? _decodeOptions(Object? raw) {
    if (raw == null) return null;
    if (raw is Map) {
      final out = <String, Object?>{};
      raw.forEach((k, v) => out['$k'] = v);
      return out.isEmpty ? null : out;
    }
    if (raw is String && raw.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map) {
          final out = <String, Object?>{};
          decoded.forEach((k, v) => out['$k'] = v);
          return out.isEmpty ? null : out;
        }
      } catch (_) {}
    }
    return null;
  }

  static Future<String?> _copyFileTo(
    String src,
    String dest,
  ) async {
    try {
      final type = await FileSystemEntity.type(src, followLinks: false);
      if (type == FileSystemEntityType.notFound) return null;
      await Directory(p.dirname(dest)).create(recursive: true);
      final res = await SystemHelper.hostRun('cp', ['-a', src, dest]);
      if (res.exitCode != 0) return null;
      return dest;
    } catch (_) {
      return null;
    }
  }

  /// Importe les applications d'un dossier Yalin-Applications-…
  /// Retourne le nombre d'entrées importées, ou null si le dossier est
  /// invalide. Les entrées déjà présentes dans la bibliothèque sont
  /// conservées telles quelles.
  static Future<int?> importApplications(
    String folder, {
    String? homeDir,
  }) async {
    final manifest = await readManifest(folder, appsManifestType);
    if (manifest == null) return null;
    final home = homeDir ?? Platform.environment['HOME'] ?? '';
    final root = p.join(home, '.local', 'share', 'yalin');
    final importedRoot = p.join(root, 'imported');
    final bannersDir = p.join(root, 'banners');
    final iconsDir = p.join(root, 'icons');
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final entries = manifest['entries'];
    if (entries is! List) return 0;
    var count = 0;
    for (final raw in entries) {
      if (raw is! Map) continue;
      final item = Map<String, dynamic>.from(raw);
      try {
        final name = (item['name'] as String? ?? '').trim();
        var path = (item['path'] as String? ?? '').trim();
        var exec = (item['exec'] as String? ?? '').trim();
        if (name.isEmpty || path.isEmpty || exec.isEmpty) continue;
        if (await AppDatabase.instance.getCategorization(path) != null) {
          continue;
        }

        // Fichiers exportés : copiés si le chemin d'origine n'existe pas ici.
        final exportedFiles = (item['files'] as List? ?? const [])
            .whereType<String>()
            .where((f) => f.isNotEmpty)
            .toList();
        if (exportedFiles.isNotEmpty) {
          final exists = await FileSystemEntity.type(
            path,
            followLinks: false,
          ) != FileSystemEntityType.notFound;
          if (!exists) {
            final destDir = p.join(importedRoot, safeEntryName(name));
            String? firstDest;
            for (final rel in exportedFiles) {
              final src = p.join(folder, rel);
              final dest = p.join(destDir, p.basename(src));
              final copied = await _copyFileTo(src, dest);
              firstDest ??= copied;
            }
            if (firstDest != null) {
              exec = rewriteExecPath(exec, path, firstDest);
              path = firstDest;
            }
          }
        }

        // Bannière.
        String? bannerPath;
        final bannerRel = item['banner'] as String?;
        if (bannerRel != null && bannerRel.isNotEmpty) {
          final src = p.join(folder, bannerRel);
          if (await File(src).exists()) {
            final dest = p.join(
              bannersDir,
              'import-$stamp-$count${p.extension(src)}',
            );
            bannerPath = await _copyFileTo(src, dest);
          }
        }
        if (bannerPath == null) {
          final oldBanner = item['banner_path'] as String?;
          if (oldBanner != null &&
              oldBanner.isNotEmpty &&
              await File(oldBanner).exists()) {
            bannerPath = oldBanner;
          }
        }

        // Icône.
        String? icon;
        final iconRel = item['icon_file'] as String?;
        if (iconRel != null && iconRel.isNotEmpty) {
          final src = p.join(folder, iconRel);
          if (await File(src).exists()) {
            final dest = p.join(
              iconsDir,
              'import-$stamp-$count${p.extension(src)}',
            );
            icon = await _copyFileTo(src, dest);
          }
        }
        if (icon == null) icon = item['icon'] as String?;

        final category = (item['category'] as String? ?? '').trim();
        final extension = (item['extension'] as String? ?? '').trim();
        final handler = (item['handler'] as String? ?? '').trim();
        await AppDatabase.instance.saveCategorizedFile(
          path: path,
          name: name,
          exec: exec,
          comment: item['comment'] as String? ?? 'Jeux',
          keywords: item['keywords'] as String? ?? '',
          extension: extension.isEmpty ? 'desktop' : extension,
          category: category.isEmpty ? 'Jeux' : category,
          subcategory: item['subcategory'] as String? ?? '',
          handler: handler.isEmpty ? 'native' : handler,
          icon: icon,
          speed: item['speed'] as String?,
          bannerPath: bannerPath,
          runner: item['runner'] as String?,
          options: _decodeOptions(item['options']),
        );
        count++;
      } catch (_) {
        // Entrée invalide : on passe à la suivante.
      }
    }
    return count;
  }

  static Future<void> _copyDirNoClobber(
    String srcDir,
    String destDir,
  ) async {
    try {
      if (!await Directory(srcDir).exists()) return;
      await Directory(destDir).create(recursive: true);
      await SystemHelper.hostRun('cp', ['-an', '$srcDir/.', '$destDir/']);
    } catch (_) {}
  }

  /// Importe une configuration exportée (Yalin-Config-…) : réglages
  /// absents, entrées de bibliothèque absentes et dossier de données.
  /// Retourne le nombre d'entrées de bibliothèque ajoutées, ou null si
  /// le dossier est invalide.
  static Future<int?> importConfig(
    String folder, {
    String? homeDir,
  }) async {
    final manifest = await readManifest(folder, configManifestType);
    if (manifest == null) return null;
    final home = homeDir ?? Platform.environment['HOME'] ?? '';
    final dataDir = p.join(home, '.local', 'share', 'yalin');
    var count = 0;
    Database? exported;
    try {
      final dbFile = File(p.join(folder, 'database', 'yalin.db'));
      if (await dbFile.exists()) {
        exported = await databaseFactory.openDatabase(
          dbFile.path,
          options: OpenDatabaseOptions(
            readOnly: true,
            singleInstance: false,
          ),
        );
        // Réglages : on n'écrase jamais ceux du PC courant.
        try {
          final settingRows = await exported.query('settings');
          for (final row in settingRows) {
            final key = row['key'] as String?;
            final value = row['value'] as String?;
            if (key == null || key.isEmpty) continue;
            if (await AppDatabase.instance.getSetting(key) != null) continue;
            await AppDatabase.instance.setSetting(key, value ?? '');
          }
        } catch (_) {}
        // Bibliothèque : ajout uniquement des chemins absents.
        try {
          final rows = await exported.query('categorized_files');
          for (final row in rows) {
            final path = (row['path'] as String? ?? '').trim();
            final name = (row['name'] as String? ?? '').trim();
            final exec = (row['exec'] as String? ?? '').trim();
            if (path.isEmpty || name.isEmpty || exec.isEmpty) continue;
            if (await AppDatabase.instance.getCategorization(path) != null) {
              continue;
            }
            try {
              await AppDatabase.instance.saveCategorizedFile(
                path: path,
                name: name,
                exec: exec,
                comment: row['comment'] as String? ?? 'Jeux',
                keywords: row['keywords'] as String? ?? '',
                extension: row['extension'] as String? ?? 'desktop',
                category: row['category'] as String? ?? 'Jeux',
                subcategory: row['subcategory'] as String? ?? '',
                handler: row['handler'] as String? ?? 'native',
                icon: row['icon'] as String?,
                speed: row['speed'] as String?,
                bannerPath: row['banner_path'] as String?,
                runner: row['runner'] as String?,
                options: _decodeOptions(row['options']),
              );
              count++;
            } catch (_) {}
          }
        } catch (_) {}
      }

      // Données (bannières, scripts, session GOG...) sans écraser.
      await _copyDirNoClobber(p.join(folder, 'data'), dataDir);
      // Raccourcis .desktop créés par Yalın.
      final desktopSrc = p.join(folder, 'desktop-entries');
      if (await Directory(desktopSrc).exists()) {
        await _copyDirNoClobber(
          desktopSrc,
          p.join(home, '.local', 'share', 'applications'),
        );
      }
      return count;
    } catch (_) {
      return null;
    } finally {
      try {
        await exported?.close();
      } catch (_) {}
    }
  }
}
