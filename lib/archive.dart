part of 'main.dart';

/// Outil système de décompression (commande + arguments).
class _ExtractTool {
  final String cmd;
  final List<String> args;
  const _ExtractTool(this.cmd, this.args);
}

/// Résultat d'une décompression.
class ArchiveExtractResult {
  final bool ok;
  final bool missingTool;
  final String message;
  const ArchiveExtractResult({
    required this.ok,
    this.missingTool = false,
    this.message = '',
  });
}

/// Programme trouvé dans une archive décompressée.
class ArchiveCandidate {
  final String path;
  final String kind; // sh, appimage, exe, msi, native
  final int priority;
  const ArchiveCandidate(this.path, this.kind, this.priority);
}

/// Décompression des archives de jeux/utilitaires (ZIP, 7Z, RAR, TAR…)
/// avec les outils système, puis détection du programme à ajouter.
class ArchiveHelper {
  static const List<String> _suffixes = [
    '.tar.gz',
    '.tar.bz2',
    '.tar.xz',
    '.tar.zst',
    '.tgz',
    '.tbz2',
    '.txz',
    '.tzst',
    '.tar',
    '.zip',
    '.7z',
    '.rar',
  ];

  static bool isArchive(String path) {
    final lower = p.basename(path).toLowerCase();
    return _suffixes.any(lower.endsWith);
  }

  static String baseName(String path) {
    final name = p.basename(path);
    final lower = name.toLowerCase();
    for (final suffix in _suffixes) {
      if (lower.endsWith(suffix)) {
        return name.substring(0, name.length - suffix.length);
      }
    }
    return p.basenameWithoutExtension(name);
  }

  static String _safeName(String value) {
    final trimmed = value.trim();
    var safe = trimmed.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    if (safe.isEmpty || safe == '.' || safe == '..') safe = 'archive';
    return safe;
  }

  /// Dossier d'installation par défaut d'une archive :
  /// ~/.local/share/yalin/games/<nom-de-l-archive>/
  static String defaultInstallDir(String archivePath) => p.join(
        Platform.environment['HOME'] ?? '',
        '.local',
        'share',
        'yalin',
        'games',
        _safeName(baseName(archivePath)),
      );

  static bool _isTar(String lower) {
    return lower.endsWith('.tar') ||
        lower.endsWith('.tar.gz') ||
        lower.endsWith('.tgz') ||
        lower.endsWith('.tar.bz2') ||
        lower.endsWith('.tbz2') ||
        lower.endsWith('.tar.xz') ||
        lower.endsWith('.txz') ||
        lower.endsWith('.tar.zst') ||
        lower.endsWith('.tzst');
  }

  static void _add7z(List<_ExtractTool> tools, String archive, String dest) {
    for (final cmd in ['7zz', '7z', '7za']) {
      tools.add(_ExtractTool(cmd, ['x', '-y', '-o$dest', archive]));
    }
  }

  /// Décompresse [archive] dans [dest]. Essaie plusieurs outils système
  /// dans l'ordre et s'arrête au premier qui réussit.
  static Future<ArchiveExtractResult> extract(
    String archive,
    String dest, {
    void Function(double? progress)? onProgress,
  }) async {
    try {
      await Directory(dest).create(recursive: true);
    } catch (e) {
      return ArchiveExtractResult(ok: false, message: '$e');
    }
    final lower = archive.toLowerCase();
    final tools = <_ExtractTool>[];
    if (lower.endsWith('.zip')) {
      tools.add(_ExtractTool('unzip', ['-o', archive, '-d', dest]));
      _add7z(tools, archive, dest);
      tools.add(_ExtractTool('bsdtar', ['-xf', archive, '-C', dest]));
      tools.add(_ExtractTool('unar', ['-f', '-o', dest, archive]));
    } else if (_isTar(lower)) {
      tools.add(_ExtractTool('tar', ['-xf', archive, '-C', dest]));
      tools.add(_ExtractTool('bsdtar', ['-xf', archive, '-C', dest]));
      tools.add(_ExtractTool('unar', ['-f', '-o', dest, archive]));
    } else {
      _add7z(tools, archive, dest);
      tools.add(_ExtractTool('bsdtar', ['-xf', archive, '-C', dest]));
      tools.add(_ExtractTool('unar', ['-f', '-o', dest, archive]));
      tools.add(_ExtractTool('unrar', ['x', '-o+', archive, '$dest/']));
    }

    var anyTool = false;
    var lastError = '';
    for (final tool in tools) {
      if (!await SystemHelper.commandExists(tool.cmd)) continue;
      anyTool = true;
      final res = await _runTool(tool, dest, onProgress: onProgress);
      if (res.ok) return res;
      if (res.message.isNotEmpty) lastError = res.message;
    }
    if (!anyTool) {
      return const ArchiveExtractResult(ok: false, missingTool: true);
    }
    return ArchiveExtractResult(ok: false, message: lastError);
  }

  static Future<ArchiveExtractResult> _runTool(
    _ExtractTool tool,
    String dest, {
    void Function(double? progress)? onProgress,
  }) async {
    try {
      final proc = await SystemHelper.hostStart(tool.cmd, tool.args);
      final out = StringBuffer();
      final err = StringBuffer();
      final percentRe = RegExp(r'(\d{1,3})\s*%');
      var lastPct = -1;
      void parse(String chunk, StringBuffer sink) {
        if (sink.length < 4000) sink.write(chunk);
        if (onProgress == null) return;
        for (final m in percentRe.allMatches(chunk)) {
          final v = int.tryParse(m.group(1)!);
          if (v == null) continue;
          final pct = v.clamp(0, 100);
          if (pct != lastPct) {
            lastPct = pct;
            onProgress(pct / 100);
          }
        }
      }

      final outDone = proc.stdout
          .transform(utf8.decoder)
          .listen((s) => parse(s, out))
          .asFuture<void>();
      final errDone = proc.stderr
          .transform(utf8.decoder)
          .listen((s) => parse(s, err))
          .asFuture<void>();
      final code = await proc.exitCode;
      await Future.wait([outDone, errDone]);
      if (code == 0) return const ArchiveExtractResult(ok: true);
      final text = err.toString().trim().isNotEmpty
          ? err.toString().trim()
          : out.toString().trim();
      return ArchiveExtractResult(
        ok: false,
        message: text.length > 300 ? text.substring(0, 300) : text,
      );
    } catch (e) {
      return ArchiveExtractResult(ok: false, message: '$e');
    }
  }

  static Future<bool> _isElf(String path) async {
    try {
      final raf = await File(path).open();
      final head = await raf.read(4);
      await raf.close();
      return head.length == 4 &&
          head[0] == 0x7F &&
          head[1] == 0x45 &&
          head[2] == 0x4C &&
          head[3] == 0x46;
    } catch (_) {
      return false;
    }
  }

  /// Cherche récursivement les programmes lançables dans [root] :
  /// scripts .sh, AppImage, .exe/.msi et binaires ELF Linux.
  static Future<List<ArchiveCandidate>> findCandidates(String root) async {
    final found = <ArchiveCandidate>[];
    var scanned = 0;
    try {
      await for (final ent in Directory(root).list(
        recursive: true,
        followLinks: false,
      )) {
        if (ent is! File) continue;
        if (++scanned > 30000) break;
        final rel = p.relative(ent.path, from: root);
        final parts = p.split(rel);
        if (parts.any((s) => s == '__MACOSX' || s.startsWith('.'))) continue;
        final base = p.basename(ent.path);
        final lower = base.toLowerCase();
        if (lower.startsWith('._')) continue;
        if (lower == 'thumbs.db' || lower == 'desktop.ini') continue;
        // Fichiers d'installation/désinstallation connus : on les ignore.
        if (RegExp(
          r'^(unins|uninstall|vcredist|vc_redist|dxsetup|dxwebsetup|dotnet|oalinst|physx|directx)',
        ).hasMatch(lower)) {
          continue;
        }

        ArchiveCandidate? candidate;
        if (lower.endsWith('.appimage')) {
          candidate = ArchiveCandidate(ent.path, 'appimage', 0);
        } else if (lower.endsWith('.sh')) {
          candidate = ArchiveCandidate(ent.path, 'sh', 0);
        } else if (lower.endsWith('.msi')) {
          candidate = ArchiveCandidate(ent.path, 'msi', 1);
        } else if (lower.endsWith('.exe')) {
          candidate = ArchiveCandidate(ent.path, 'exe', 2);
        } else {
          final ext = p.extension(lower);
          const ignoredExts = {
            '.so', '.dll', '.txt', '.md', '.json', '.xml', '.png', '.jpg',
            '.jpeg', '.webp', '.gif', '.bmp', '.ico', '.svg', '.ttf', '.otf',
            '.mp3', '.ogg', '.wav', '.zip', '.7z', '.rar', '.tar', '.gz',
            '.xz', '.bz2', '.iso', '.pdf', '.html', '.css', '.js', '.cfg',
            '.ini', '.log', '.dat',
          };
          if (!ignoredExts.contains(ext) && !lower.contains('.so.')) {
            final dirParts =
                parts.sublist(0, parts.length - 1).map((s) => s.toLowerCase());
            final inLib = dirParts.any(
              (s) => s == 'lib' || s == 'lib64' || s == 'lib32' || s == 'plugins',
            );
            if (!inLib && await _isElf(ent.path)) {
              candidate = ArchiveCandidate(ent.path, 'native', 3);
            }
          }
        }
        if (candidate != null) found.add(candidate);
      }
    } catch (_) {}
    found.sort((a, b) {
      final byPriority = a.priority.compareTo(b.priority);
      if (byPriority != 0) return byPriority;
      final byDepth = p
          .split(p.relative(a.path, from: root))
          .length
          .compareTo(p.split(p.relative(b.path, from: root)).length);
      if (byDepth != 0) return byDepth;
      return a.path.toLowerCase().compareTo(b.path.toLowerCase());
    });
    return found;
  }
}
