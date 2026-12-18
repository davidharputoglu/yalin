part of 'main.dart';

// ---------------------------------------------------------------------------
// EA App : télécharge l'installeur officiel, l'installe avec Wine dans un
// préfixe dédié, puis ajoute le lanceur à la bibliothèque. La connexion au
// compte EA se fait dans l'EA App elle-même.
// ---------------------------------------------------------------------------

class EaHelper {
  static String get _home => Platform.environment['HOME'] ?? '';

  static String get dataDir =>
      p.join(_home, '.local', 'share', 'yalin', 'ea');

  static String get installerPath => p.join(dataDir, 'EAappInstaller.exe');

  static String get prefixDir =>
      p.join(InstallerHelper.prefixesRoot, 'ea');

  static const List<String> installerUrls = [
    'https://origin-a.akamaihd.net/EA-Desktop-Client-Download/installer-releases/EAappInstaller.exe',
  ];

  static const String eaSiteUrl = 'https://www.ea.com/fr-fr/ea-play/download';

  /// Télécharge l'installeur EA App et appelle [onProgress] pendant le
  /// transfert (octets reçus, taille totale si connue).
  static Future<bool> downloadInstaller({
    required void Function(int received, int? total) onProgress,
  }) async {
    try {
      await Directory(dataDir).create(recursive: true);
      for (final url in installerUrls) {
        if (await _downloadFrom(url, onProgress)) return true;
      }
    } catch (_) {}
    return false;
  }

  static Future<bool> _downloadFrom(
    String url,
    void Function(int received, int? total) onProgress,
  ) async {
    final client = newHttpClient();
    File? tmp;
    try {
      final req = await client.getUrl(Uri.parse(url));
      req.headers.set('User-Agent', 'Mozilla/5.0 Yalin-App');
      final resp = await req.close().timeout(_kHttpTimeout);
      if (resp.statusCode != 200) {
        await resp.drain<void>();
        return false;
      }
      final total = resp.contentLength > 0 ? resp.contentLength : null;
      tmp = File('$installerPath.download');
      final sink = tmp.openWrite();
      var received = 0;
      var lastTick = 0;
      try {
        await for (final chunk in resp.timeout(const Duration(seconds: 60))) {
          sink.add(chunk);
          received += chunk.length;
          final now = DateTime.now().millisecondsSinceEpoch;
          if (now - lastTick > 100) {
            lastTick = now;
            onProgress(received, total);
          }
        }
      } finally {
        await sink.close();
      }
      if (received == 0) return false;

      // Vérifie l'en-tête Windows (MZ) pour ne pas lancer une page HTML.
      final raf = await tmp.open();
      final head = await raf.read(2);
      await raf.close();
      if (head.length < 2 || head[0] != 0x4D || head[1] != 0x5A) {
        return false;
      }

      final dest = File(installerPath);
      if (await dest.exists()) await dest.delete();
      await tmp.rename(dest.path);
      onProgress(received, total ?? received);
      return true;
    } catch (_) {
      return false;
    } finally {
      client.close();
      try {
        if (tmp != null && await tmp.exists()) await tmp.delete();
      } catch (_) {}
    }
  }

  /// Cherche le lanceur EA App dans le préfixe Wine.
  static Future<String?> findLauncherExe([String? prefix]) async {
    final root = prefix ?? prefixDir;
    const names = ['EADesktop.exe', 'EAapp.exe'];
    final candidates = <String>[
      for (final base in ['Program Files', 'Program Files (x86)'])
        for (final sub in [
          p.join('Electronic Arts', 'EA Desktop', 'EA Desktop'),
          p.join('Electronic Arts', 'EA Desktop'),
          p.join('Electronic Arts', 'Origin'),
          'EA Desktop',
        ])
          for (final name in names)
            p.join(root, 'drive_c', base, sub, name),
    ];
    for (final path in candidates) {
      if (await File(path).exists()) return path;
    }

    var scanned = 0;
    for (final base in ['Program Files', 'Program Files (x86)']) {
      final dir = Directory(p.join(root, 'drive_c', base));
      if (!await dir.exists()) continue;
      try {
        await for (final e in dir.list(recursive: true, followLinks: false)) {
          if (++scanned > 8000) break;
          if (e is! File) continue;
          final name = p.basename(e.path).toLowerCase();
          if (name == 'eadesktop.exe' || name == 'eaapp.exe') {
            return e.path;
          }
        }
      } catch (_) {}
    }
    return null;
  }
}

Future<void> _eaMessage(BuildContext context, String message) async {
  await showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: YalinColors.container,
      content: Text(
        message,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text('OK'),
        ),
      ],
    ),
  );
}

/// Installe l'EA App si besoin, l'ajoute à la bibliothèque.
/// Retourne true avec la commande de lancement si l'ajout a réussi.
Future<({String exec, InstalledRunner? runner})?> installEaApp(
  BuildContext context,
) async {
  final l = AppLocalizations.of(context)!;
  final wine = await chooseWineRunner(context);
  if (wine == null) return null;
  if (!context.mounted) return null;

  var exe = await EaHelper.findLauncherExe();
  if (exe == null) {
    final downloadProgress = TaskProgressNotifier(
      TaskProgress(message: l.eaDownloading),
    );
    // ignore: unawaited_futures
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => TaskProgressDialog(
        title: l.eaDownloadTitle,
        progress: downloadProgress,
      ),
    );
    final ok = await EaHelper.downloadInstaller(
      onProgress: (received, total) {
        final mb = (received / 1048576).toStringAsFixed(1);
        final value = (total != null && total > 0) ? received / total : null;
        final size = total != null && total > 0
            ? '$mb / ${(total / 1048576).toStringAsFixed(1)} MB'
            : '$mb MB';
        downloadProgress.update(value, '${l.eaDownloading} $size');
      },
    );
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
    if (!context.mounted) return null;
    if (!ok) {
      await _eaMessage(context, l.eaDownloadFailed);
      return null;
    }

    await Directory(EaHelper.prefixDir).create(recursive: true);
    final installProgress = TaskProgressNotifier(
      TaskProgress(message: l.eaInstalling),
    );
    // ignore: unawaited_futures
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => TaskProgressDialog(
        title: l.eaInstallTitle,
        progress: installProgress,
      ),
    );
    await InstallerHelper.run(
      wineBin: wine.wineBin,
      prefix: EaHelper.prefixDir,
      path: EaHelper.installerPath,
      isMsi: false,
    );
    exe = await EaHelper.findLauncherExe();
    for (var i = 0; exe == null && i < 20; i++) {
      await Future.delayed(const Duration(seconds: 1));
      exe = await EaHelper.findLauncherExe();
    }
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
    if (!context.mounted) return null;
    if (exe == null) {
      await _eaMessage(context, l.eaInstallFailed);
      return null;
    }
  }

  final runner = wine.runner;
  final exec = runner != null
      ? WineRunnerHelper.execFor(
          runner: runner,
          path: exe,
          isolated: false,
          prefix: EaHelper.prefixDir,
        )
      : WineRunnerHelper.systemExec(exe, isolated: false, prefix: EaHelper.prefixDir);
  await AppDatabase.instance.saveCategorizedFile(
    path: exe,
    name: 'EA App',
    exec: exec,
    comment: 'Jeux',
    keywords: 'Jeux ea electronic arts EA App',
    extension: 'ea',
    category: 'Jeux',
    subcategory: '',
    handler: 'wine',
    runner: runner?.folder,
    bannerPath: null,
  );
  if (context.mounted) {
    await _eaMessage(
      context,
      '${l.eaAddedToLibrary}\n\n'
      '${l.labelFileType}: ${EntryInfo.typeLabel(l, 'ea')}\n'
      '${l.labelOrigin}: ${l.originEa}',
    );
  }
  return (exec: exec, runner: runner);
}
