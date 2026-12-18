part of 'main.dart';

// ---------------------------------------------------------------------------
// Intégration Battle.net (Blizzard) : télécharge l'installeur officiel avec
// une barre de progression, l'installe avec Wine dans un préfixe dédié,
// puis ajoute le lanceur Battle.net à la bibliothèque.
// ---------------------------------------------------------------------------

class BattleNetHelper {
  static String get _home => Platform.environment['HOME'] ?? '';

  static String get dataDir =>
      p.join(_home, '.local', 'share', 'yalin', 'battlenet');

  static String get installerPath => p.join(dataDir, 'Battle.net-Setup.exe');

  static String get prefixDir =>
      p.join(InstallerHelper.prefixesRoot, 'battlenet');

  static const List<String> installerUrls = [
    'https://downloader.battle.net/download/getInstaller'
        '?os=win&installer=Battle.net-Setup.exe',
    'https://www.battle.net/download/getInstallerForGame'
        '?os=win&locale=enUS&version=LIVE&gameProgram=BATTLENET_APP',
  ];

  /// Télécharge l'installeur Battle.net et appelle [onProgress] pendant le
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
        await for (final chunk
            in resp.timeout(const Duration(seconds: 60))) {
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

  /// Cherche le lanceur Battle.net dans le préfixe Wine.
  static Future<String?> findLauncherExe([String? prefix]) async {
    final root = prefix ?? prefixDir;
    final candidates = <String>[
      for (final base in ['Program Files (x86)', 'Program Files'])
        for (final name in ['Battle.net.exe', 'Battle.net Launcher.exe'])
          p.join(root, 'drive_c', base, 'Battle.net', name),
    ];
    for (final path in candidates) {
      if (await File(path).exists()) return path;
    }

    var scanned = 0;
    for (final base in ['Program Files (x86)', 'Program Files']) {
      final dir = Directory(p.join(root, 'drive_c', base));
      if (!await dir.exists()) continue;
      try {
        await for (final e in dir.list(recursive: true, followLinks: false)) {
          if (++scanned > 5000) break;
          if (e is! File) continue;
          final name = p.basename(e.path).toLowerCase();
          if (name == 'battle.net.exe' ||
              name == 'battle.net launcher.exe') {
            return e.path;
          }
        }
      } catch (_) {}
    }
    return null;
  }
}
