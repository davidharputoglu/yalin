part of 'main.dart';

// ---------------------------------------------------------------------------
// Intégration GOG.com : Yalın télécharge et met à jour tout seul le binaire
// officiel gogdl (aucun paquet système, fonctionne sur toutes les
// distributions Linux), gère la connexion GOG, la liste des jeux possédés,
// le téléchargement et l'ajout à la bibliothèque (lancement via Wine).
// ---------------------------------------------------------------------------

class GogGame {
  final int id;
  final String title;
  final String? imageUrl;
  final String? bannerUrl; // Grande image d'arrière-plan (bannière)
  final String? storeUrl; // Page GOG (vidéos, images)
  final Map<String, String> languages; // code -> nom affiché
  final bool hasLinux;
  const GogGame(
    this.id,
    this.title, {
    this.imageUrl,
    this.bannerUrl,
    this.storeUrl,
    this.languages = const <String, String>{},
    this.hasLinux = false,
  });
}

/// Options choisies dans le dialogue d'installation GOG.
class GogInstallOptions {
  final String root;
  final bool includeDlcs;
  final String lang; // locale gogdl, ex. fr-FR
  const GogInstallOptions(
    this.root, {
    this.includeDlcs = false,
    this.lang = 'en-US',
  });
}

class GogHelper {
  static String get _home => Platform.environment['HOME'] ?? '';
  static String get dataDir => p.join(_home, '.local', 'share', 'yalin', 'gog');
  static String get authPath => p.join(dataDir, 'auth.json');
  static String get configDir => p.join(dataDir, 'config');
  static String get defaultGamesDir => p.join(dataDir, 'games');
  static String get _toolsDir =>
      p.join(_home, '.local', 'share', 'yalin', 'tools', 'gogdl');
  static String get binaryPath => p.join(_toolsDir, 'gogdl');
  static String get _versionPath => p.join(_toolsDir, '.version');

  static const String _clientId = '46899977096215655';
  static const String _releasesApi =
      'https://api.github.com/repos/Heroic-Games-Launcher/heroic-gogdl/releases/latest';

  /// Page de connexion GOG (même flux que Heroic : le navigateur redirige
  /// vers embed.gog.com/on_login_success?code=...).
  static const String authUrl =
      'https://auth.gog.com/auth?client_id=46899977096215655'
      '&redirect_uri=https%3A%2F%2Fembed.gog.com%2Fon_login_success%3Forigin%3Dclient'
      '&response_type=code&layout=galaxy';

  static Future<String> _assetName() async {
    try {
      final res = await Process.run('uname', ['-m']);
      final arch = (res.stdout as String? ?? '').trim().toLowerCase();
      if (arch == 'aarch64' || arch == 'arm64') return 'gogdl_linux_arm64';
    } catch (_) {}
    return 'gogdl_linux_x86_64';
  }

  /// Télécharge gogdl s'il manque et le met à jour silencieusement dès
  /// qu'une nouvelle version est publiée. Retourne le chemin du binaire, ou
  /// null si aucun binaire n'est disponible (pas de réseau, etc.).
  static Future<String?> ensureInstalled({
    void Function(int received, int? total)? onProgress,
  }) async {
    final bin = File(binaryPath);
    try {
      final installed = await bin.exists();
      final client = newHttpClient();
      try {
        final req = await client.getUrl(Uri.parse(_releasesApi));
        req.headers.set('User-Agent', 'Yalin-App');
        final resp = await req.close().timeout(_kHttpTimeout);
        if (resp.statusCode == 200) {
          final body = await resp
              .transform(utf8.decoder)
              .join()
              .timeout(_kHttpTimeout);
          final data = jsonDecode(body) as Map<String, dynamic>;
          final tag = (data['tag_name'] as String? ?? '').trim();
          final assets = data['assets'] as List<dynamic>? ?? const [];
          final asset = await _assetName();
          String? url;
          for (final a in assets) {
            if (a is Map && a['name'] == asset) {
              url = a['browser_download_url'] as String?;
            }
          }
          final versionFile = File(_versionPath);
          final current = installed && await versionFile.exists()
              ? (await versionFile.readAsString()).trim()
              : '';
          if (url != null && tag.isNotEmpty && (!installed || current != tag)) {
            await Directory(_toolsDir).create(recursive: true);
            final tmp = File('$binaryPath.download');
            final r2 = await client.getUrl(Uri.parse(url));
            r2.headers.set('User-Agent', 'Yalin-App');
            final resp2 = await r2.close().timeout(_kHttpTimeout);
            if (resp2.statusCode == 200) {
              final total =
                  resp2.contentLength > 0 ? resp2.contentLength : null;
              final sink = tmp.openWrite();
              var received = 0;
              var lastTick = 0;
              try {
                await for (final chunk
                    in resp2.timeout(const Duration(seconds: 30))) {
                  sink.add(chunk);
                  received += chunk.length;
                  final now = DateTime.now().millisecondsSinceEpoch;
                  if (now - lastTick > 100) {
                    lastTick = now;
                    onProgress?.call(received, total);
                  }
                }
              } finally {
                await sink.close();
              }
              onProgress?.call(received, total ?? received);
              await tmp.rename(binaryPath);
              await SystemHelper.hostRun('chmod', ['+x', binaryPath]);
              await versionFile.writeAsString(tag);
            } else {
              await resp2.drain<void>();
              try {
                await tmp.delete();
              } catch (_) {}
            }
          }
        } else {
          await resp.drain<void>();
        }
      } finally {
        client.close();
      }
      return await bin.exists() ? binaryPath : null;
    } catch (_) {
      return await bin.exists() ? binaryPath : null;
    }
  }

  /// Mise à jour automatique en arrière-plan : jamais bloquante, échoue
  /// silencieusement.
  static Future<void> checkAndUpdateInBackground({
    void Function(int received, int? total)? onProgress,
  }) async {
    try {
      await ensureInstalled(onProgress: onProgress);
    } catch (_) {}
  }

  static Future<String?> installedVersion() async {
    try {
      if (!await File(binaryPath).exists()) return null;
      final v = File(_versionPath);
      if (await v.exists()) return (await v.readAsString()).trim();
      return '?';
    } catch (_) {
      return null;
    }
  }

  static Future<String?> _accessToken() async {
    try {
      final f = File(authPath);
      if (!await f.exists()) return null;
      final data = jsonDecode(await f.readAsString());
      if (data is Map) {
        final entry = data[_clientId];
        if (entry is Map) {
          final token = entry['access_token'];
          if (token is String && token.isNotEmpty) return token;
        }
      }
    } catch (_) {}
    return null;
  }

  static Future<bool> isLoggedIn() async => (await _accessToken()) != null;

  /// Échange le code (ou l'adresse de retour complète contenant code=...)
  /// contre des jetons GOG et les enregistre dans auth.json.
  static Future<bool> login(String codeOrUrl) async {
    var code = codeOrUrl.trim();
    if (code.isEmpty) return false;
    final m = RegExp(r'[?&]code=([^&\s]+)').firstMatch(code);
    if (m != null) code = Uri.decodeComponent(m.group(1)!);
    final bin = await ensureInstalled();
    if (bin == null) return false;
    await Directory(dataDir).create(recursive: true);
    try {
      final res = await SystemHelper.hostRun(
        bin,
        ['--auth-config-path', authPath, 'auth', '--code', code],
      );
      if (res.exitCode != 0) return false;
      final out = (res.stdout as String? ?? '').trim();
      if (out.isEmpty) return false;
      try {
        final decoded = jsonDecode(out);
        if (decoded is Map && decoded['error'] == true) return false;
      } catch (_) {
        // Sortie non JSON : on vérifie simplement le fichier de jetons.
      }
      return await isLoggedIn();
    } catch (_) {
      return false;
    }
  }

  static Future<void> logout() async {
    try {
      final f = File(authPath);
      if (await f.exists()) await f.delete();
    } catch (_) {}
  }

  /// Liste des jeux possédés sur le compte GOG (identifiants via
  /// embed.gog.com/user/data/games, puis titres et jaquettes par lots de 50
  /// via api.gog.com/products).
  static Future<List<GogGame>> ownedGames() async {
    final token = await _accessToken();
    if (token == null) return [];
    final client = newHttpClient();
    try {
      final req =
          await client.getUrl(Uri.parse('https://embed.gog.com/user/data/games'));
      req.headers.set('Authorization', 'Bearer $token');
      req.headers.set('User-Agent', 'Yalin-App');
      final resp = await req.close().timeout(_kHttpTimeout);
      if (resp.statusCode != 200) {
        await resp.drain<void>();
        return [];
      }
      final body =
          await resp.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      final decoded = jsonDecode(body);
      if (decoded is! Map) return [];
      final ids = (decoded['owned'] as List<dynamic>? ?? const [])
          .map((e) => int.tryParse('$e'))
          .whereType<int>()
          .toList();
      final games = <GogGame>[];
      for (var i = 0; i < ids.length; i += 50) {
        final end = i + 50 > ids.length ? ids.length : i + 50;
        final chunk = ids.sublist(i, end);
        final url =
            'https://api.gog.com/products?ids=${chunk.join(',')}&locale=en-US';
        final r = await client.getUrl(Uri.parse(url));
        r.headers.set('User-Agent', 'Yalin-App');
        final rr = await r.close().timeout(_kHttpTimeout);
        if (rr.statusCode != 200) {
          await rr.drain<void>();
          continue;
        }
        final b =
            await rr.transform(utf8.decoder).join().timeout(_kHttpTimeout);
        final list = jsonDecode(b);
        if (list is! List) continue;
        for (final item in list) {
          if (item is! Map) continue;
          if (item['game_type'] == 'dlc') continue;
          final id = item['id'];
          final title = item['title'] as String? ?? '';
          if (id is! int || title.isEmpty) continue;
          String? img;
          String? banner;
          final images = item['images'];
          if (images is Map) {
            final raw =
                (images['logo2x'] ?? images['logo'] ?? images['icon']) as String?;
            if (raw != null && raw.isNotEmpty) {
              img = raw.startsWith('//') ? 'https:$raw' : raw;
            }
            final rawBanner =
                (images['background'] ?? images['logo2x'] ?? images['logo'])
                    as String?;
            if (rawBanner != null && rawBanner.isNotEmpty) {
              banner =
                  rawBanner.startsWith('//') ? 'https:$rawBanner' : rawBanner;
            }
          }
          var hasLinux = false;
          final compat = item['content_system_compatibility'];
          if (compat is Map && compat['linux'] == true) hasLinux = true;
          String? storeUrl;
          final links = item['links'];
          if (links is Map && links['product_card'] is String) {
            storeUrl = links['product_card'] as String;
          }
          final slug = item['slug'];
          if (storeUrl == null && slug is String && slug.isNotEmpty) {
            storeUrl = 'https://www.gog.com/game/$slug';
          }
          final languages = <String, String>{};
          final rawLangs = item['languages'];
          if (rawLangs is Map) {
            rawLangs.forEach((key, value) {
              if (key is String && value is String && value.isNotEmpty) {
                languages[key] = value;
              }
            });
          }
          games.add(GogGame(
            id,
            title,
            imageUrl: img,
            bannerUrl: banner,
            storeUrl: storeUrl,
            languages: languages,
            hasLinux: hasLinux,
          ));
        }
      }
      games.sort(
        (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
      );
      return games;
    } catch (_) {
      return [];
    } finally {
      client.close();
    }
  }

  /// Arguments passés à gogdl pour télécharger le jeu [id].
  static List<String> downloadArgs(
    String bin,
    int id,
    String installRoot,
    String platform, {
    String lang = 'en-US',
    bool includeDlcs = false,
  }) {
    return [
      'GOGDL_CONFIG_PATH=$configDir',
      bin,
      '--auth-config-path',
      authPath,
      'download',
      '$id',
      '--path',
      installRoot,
      '--platform',
      platform,
      '--lang',
      lang,
      if (!includeDlcs) '--skip-dlcs',
    ];
  }

  /// Convertit un code de langue GOG (fr, en, pt...) en locale gogdl.
  static String localeForLanguage(String code) {
    const map = {
      'en': 'en-US',
      'fr': 'fr-FR',
      'de': 'de-DE',
      'es': 'es-ES',
      'it': 'it-IT',
      'pt': 'pt-BR',
      'pl': 'pl-PL',
      'ru': 'ru-RU',
      'zh': 'zh-Hans',
      'ja': 'ja-JP',
      'ko': 'ko-KR',
      'nl': 'nl-NL',
      'cs': 'cs-CZ',
      'tr': 'tr-TR',
      'uk': 'uk-UA',
      'hu': 'hu-HU',
      'ro': 'ro-RO',
      'sv': 'sv-SE',
      'da': 'da-DK',
      'fi': 'fi-FI',
      'nb': 'nb-NO',
      'no': 'nb-NO',
      'el': 'el-GR',
      'bg': 'bg-BG',
      'ar': 'ar-SA',
      'he': 'he-IL',
    };
    final c = code.trim();
    if (c.contains('-')) return c;
    return map[c.toLowerCase()] ?? '$c-${c.toUpperCase()}';
  }

  /// Télécharge et installe le jeu [id] dans [installRoot] pour la
  /// plateforme [platform] (`windows` ou `linux`). gogdl crée lui-même le
  /// sous-dossier du jeu.
  static Future<bool> download(
    int id,
    String installRoot, {
    String platform = 'windows',
    String lang = 'en-US',
    bool includeDlcs = false,
    void Function(double? progress)? onProgress,
  }) async {
    final bin = await ensureInstalled();
    if (bin == null) return false;
    try {
      await Directory(installRoot).create(recursive: true);
      await Directory(configDir).create(recursive: true);
      final proc = await SystemHelper.hostStart(
        'env',
        downloadArgs(
          bin,
          id,
          installRoot,
          platform,
          lang: lang,
          includeDlcs: includeDlcs,
        ),
      );
      final percentRe = RegExp(r'(\d{1,3})(?:[.,]\d+)?\s*%');
      var lastPercent = -1;
      void parse(String chunk) {
        if (onProgress == null) return;
        for (final m in percentRe.allMatches(chunk)) {
          final v = int.tryParse(m.group(1)!);
          if (v == null) continue;
          final clamped = v.clamp(0, 100);
          if (clamped != lastPercent) {
            lastPercent = clamped;
            onProgress(clamped / 100);
          }
        }
      }

      final outDone = proc.stdout
          .transform(const Utf8Decoder(allowMalformed: true))
          .listen(parse)
          .asFuture<void>();
      final errDone = proc.stderr
          .transform(const Utf8Decoder(allowMalformed: true))
          .listen(parse)
          .asFuture<void>();
      final code = await proc.exitCode;
      await Future.wait([outDone, errDone]);
      return code == 0;
    } catch (_) {
      return false;
    }
  }

  /// Cherche les programmes Linux natifs d'un jeu téléchargé : fichiers
  /// ELF exécutables, en ignorant les lanceurs .sh et les bibliothèques.
  /// Dossier d'un jeu GOG installé : remonte depuis l'exécutable jusqu'au
  /// dossier qui contient un fichier `goggame-*.info`.
  static Future<String?> findGameDir(String exePath) async {
    if (exePath.isEmpty) return null;
    var dir = Directory(p.dirname(exePath));
    for (var depth = 0; depth < 6; depth++) {
      try {
        if (!await dir.exists()) return null;
        await for (final e in dir.list(followLinks: false)) {
          if (e is File) {
            final base = p.basename(e.path).toLowerCase();
            if (base.startsWith('goggame-') && base.endsWith('.info')) {
              return dir.path;
            }
          }
        }
      } catch (_) {}
      final parent = dir.parent;
      if (parent.path == dir.path) break;
      dir = parent;
    }
    return null;
  }

  /// Met à jour un jeu GOG installé avec gogdl (`update`). Retourne true
  /// si l'outil s'est terminé sans erreur.
  static Future<bool> updateGame({
    required int id,
    required String gameDir,
    String platform = 'windows',
    void Function(String line)? onOutput,
  }) async {
    try {
      final bin = await ensureInstalled();
      if (bin == null) return false;
      await Directory(configDir).create(recursive: true);
      final proc = await SystemHelper.hostStart('env', [
        'GOGDL_CONFIG_PATH=$configDir',
        bin,
        '--auth-config-path',
        authPath,
        'update',
        '$id',
        '--path',
        gameDir,
        '--platform',
        platform,
      ]);
      void scan(String chunk) {
        if (onOutput == null) return;
        for (final line in chunk.split(RegExp(r'\r?\n'))) {
          if (line.trim().isNotEmpty) onOutput(line.trim());
        }
      }

      final outDone = proc.stdout
          .transform(const Utf8Decoder(allowMalformed: true))
          .listen(scan)
          .asFuture<void>();
      final errDone = proc.stderr
          .transform(const Utf8Decoder(allowMalformed: true))
          .listen(scan)
          .asFuture<void>();
      final code = await proc.exitCode;
      await Future.wait([outDone, errDone]);
      return code == 0;
    } catch (_) {
      return false;
    }
  }

  static Future<List<String>> findLinuxExecutables(String root) async {
    final out = <String>[];
    var scanned = 0;
    const libDirs = {'lib', 'lib32', 'lib64', 'libs', 'libexec'};
    final soPattern = RegExp(r'\.so(\.|$)');
    try {
      await for (final e
          in Directory(root).list(recursive: true, followLinks: false)) {
        if (e is! File) continue;
        if (++scanned > 40000) break;
        final name = p.basename(e.path).toLowerCase();
        // Ignore les lanceurs shell et les bibliothèques.
        if (name.endsWith('.sh')) continue;
        if (soPattern.hasMatch(name) ||
            name.endsWith('.a') ||
            name.endsWith('.o') ||
            name.endsWith('.la')) {
          continue;
        }
        final relDir = p.dirname(p.relative(e.path, from: root));
        if (relDir != '.') {
          final parts = p.split(relDir).map((s) => s.toLowerCase());
          if (parts.any(libDirs.contains)) continue;
        }
        try {
          final raf = await e.open();
          final head = await raf.read(4);
          await raf.close();
          if (head.length == 4 &&
              head[0] == 0x7F &&
              head[1] == 0x45 &&
              head[2] == 0x4C &&
              head[3] == 0x46) {
            out.add(e.path);
          }
        } catch (_) {}
      }
    } catch (_) {}
    out.sort((a, b) {
      final da = p.split(a).length;
      final db = p.split(b).length;
      return da != db ? da.compareTo(db) : a.compareTo(b);
    });
    return out;
  }

  /// Cherche les programmes .exe d'un jeu téléchargé (les plus proches de la
  /// racine d'abord, en ignorant désinstalleurs et redistribuables).
  static Future<List<String>> findExecutables(String root) async {
    final out = <String>[];
    const noisy = [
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
      'galaxycommunication',
      'galaxyclient',
    ];
    var scanned = 0;
    try {
      await for (final e
          in Directory(root).list(recursive: true, followLinks: false)) {
        if (e is! File) continue;
        if (++scanned > 40000) break;
        final name = p.basename(e.path).toLowerCase();
        if (!name.endsWith('.exe')) continue;
        if (noisy.any(name.contains)) continue;
        out.add(e.path);
      }
    } catch (_) {}
    out.sort((a, b) {
      final da = p.split(a).length;
      final db = p.split(b).length;
      return da != db ? da.compareTo(db) : a.compareTo(b);
    });
    return out;
  }
}

// ---------------------------------------------------------------------------
// Interface GOG (connexion, liste des jeux, installation)
// ---------------------------------------------------------------------------

Future<void> _gogMessage(BuildContext context, String message) async {
  final l = AppLocalizations.of(context)!;
  await showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: YalinColors.container,
      scrollable: true,
      content: Text(
        message,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(l.close),
        ),
      ],
    ),
  );
}

/// Ouvre le navigateur sur la page de connexion GOG puis demande le code
/// (ou l'adresse de retour). Retourne true si la connexion a réussi.
Future<bool> showGogLoginDialog(BuildContext context) async {
  await SystemHelper.openUrl(GogHelper.authUrl);
  if (!context.mounted) return false;
  final ok = await showDialog<bool>(
    context: context,
    builder: (_) => const _GogLoginDialog(),
  );
  return ok == true;
}

class _GogLoginDialog extends StatefulWidget {
  const _GogLoginDialog();

  @override
  State<_GogLoginDialog> createState() => _GogLoginDialogState();
}

class _GogLoginDialogState extends State<_GogLoginDialog> {
  final TextEditingController _controller = TextEditingController();
  bool _busy = false;
  bool _failed = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    final ok = await GogHelper.login(_controller.text);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _busy = false;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: YalinColors.container,
      scrollable: true,
      title: Text(
        l.gogLoginTitle,
        style: TextStyle(color: YalinColors.textPrimary),
      ),
      content: SizedBox(
        width: 460,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.gogLoginBody,
              style: TextStyle(
                color: YalinColors.textSecondary,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _controller,
              autofocus: true,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
              decoration: InputDecoration(
                labelText: l.gogLoginFieldLabel,
                labelStyle: TextStyle(color: YalinColors.textSecondary),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: YalinColors.divider),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: YalinColors.turquoise),
                ),
              ),
              onSubmitted: (_) => _submit(),
            ),
            if (_failed) ...[
              const SizedBox(height: 10),
              Text(
                l.gogLoginFailed,
                style: TextStyle(color: YalinColors.danger, fontSize: 12),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: Text(l.cancel),
        ),
        TextButton(
          onPressed: _busy ? null : _submit,
          child: Text(
            _busy ? '…' : l.gogLoginAction,
            style: TextStyle(color: YalinColors.turquoise),
          ),
        ),
      ],
    );
  }
}

/// Affiche la liste des jeux GOG possédés et retourne le jeu choisi.
Future<GogGame?> showGogGamesDialog(BuildContext context) async {
  return showDialog<GogGame>(
    context: context,
    builder: (_) => const _GogGamesDialog(),
  );
}

class _GogGamesDialog extends StatefulWidget {
  const _GogGamesDialog();

  @override
  State<_GogGamesDialog> createState() => _GogGamesDialogState();
}

class _GogGamesDialogState extends State<_GogGamesDialog> {
  final TextEditingController _search = TextEditingController();
  bool _loading = true;
  bool _loggedIn = false;
  bool _error = false;
  double? _toolProgress;
  int _toolReceived = 0;
  List<GogGame> _games = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = false;
      _toolReceived = 0;
      _toolProgress = null;
    });
    await GogHelper.ensureInstalled(
      onProgress: (received, total) {
        if (!mounted) return;
        setState(() {
          _toolReceived = received;
          _toolProgress =
              (total != null && total > 0) ? received / total : null;
        });
      },
    );
    final logged = await GogHelper.isLoggedIn();
    if (!mounted) return;
    if (!logged) {
      setState(() {
        _loggedIn = false;
        _loading = false;
      });
      return;
    }
    final games = await GogHelper.ownedGames();
    if (!mounted) return;
    setState(() {
      _loggedIn = true;
      _games = games;
      _error = games.isEmpty;
      _loading = false;
    });
  }

  Future<void> _login() async {
    final ok = await showGogLoginDialog(context);
    if (!mounted) return;
    if (ok) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final q = _search.text.trim().toLowerCase();
    final filtered = q.isEmpty
        ? _games
        : _games.where((g) => g.title.toLowerCase().contains(q)).toList();
    Widget body;
    if (_loading) {
      final mb = (_toolReceived / 1048576).toStringAsFixed(1);
      final pct = _toolProgress != null
          ? ' ${(_toolProgress! * 100).round().clamp(0, 100)} %'
          : '';
      body = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_toolReceived > 0) ...[
            LinearProgressIndicator(
              value: _toolProgress,
              color: YalinColors.turquoise,
              minHeight: 5,
            ),
            const SizedBox(height: 10),
            Text(
              '${l.gogToolDownloading} $mb MB$pct',
              style: TextStyle(
                color: YalinColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ] else ...[
            Center(
              child: CircularProgressIndicator(color: YalinColors.turquoise),
            ),
            const SizedBox(height: 14),
            Text(
              l.gogGamesLoading,
              style: TextStyle(
                color: YalinColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ],
        ],
      );
    } else if (!_loggedIn) {
      body = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.gogNotLoggedIn,
            style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 14),
          TextButton(
            onPressed: _login,
            child: Text(
              l.gogLoginButton,
              style: TextStyle(color: YalinColors.turquoise),
            ),
          ),
        ],
      );
    } else if (_error) {
      body = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.gogGamesError,
            style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: _load,
            child: Text(
              l.gogRetry,
              style: TextStyle(color: YalinColors.turquoise),
            ),
          ),
        ],
      );
    } else if (_games.isEmpty) {
      body = Text(
        l.gogGamesEmpty,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
      );
    } else {
      body = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _search,
            style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
            decoration: InputDecoration(
              prefixIcon: Icon(
                Icons.search,
                color: YalinColors.textSecondary,
                size: 18,
              ),
              hintText: l.gogSearchHint,
              hintStyle: TextStyle(color: YalinColors.textSecondary),
              isDense: true,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: YalinColors.divider),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: YalinColors.turquoise),
              ),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 340,
            width: 460,
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final g = filtered[i];
                return ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: g.imageUrl != null && g.imageUrl!.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.network(
                            g.imageUrl!,
                            width: 48,
                            height: 28,
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) => Icon(
                              Icons.videogame_asset_outlined,
                              color: YalinColors.turquoise,
                              size: 20,
                            ),
                          ),
                        )
                      : Icon(
                          Icons.videogame_asset_outlined,
                          color: YalinColors.turquoise,
                          size: 20,
                        ),
                  title: Text(
                    g.title,
                    style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
                  ),
                  subtitle: Text(
                    '${g.id}',
                    style: TextStyle(
                      color: YalinColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  onTap: () => Navigator.of(context).pop(g),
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
      title: Text(
        l.gogGamesTitle,
        style: TextStyle(color: YalinColors.textPrimary),
      ),
      content: body,
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.close),
        ),
      ],
    );
  }
}

/// Télécharge un jeu GOG, retrouve son programme .exe et l'ajoute à la
/// bibliothèque (lancement avec Wine dans un préfixe dédié).
Future<void> installGogGame(BuildContext context, GogGame game) async {
  final l = AppLocalizations.of(context)!;
  final bin = await GogHelper.ensureInstalled();
  if (bin == null) {
    if (context.mounted) await _gogMessage(context, l.gogGogdlMissing);
    return;
  }
  if (!context.mounted) return;

  // 1. Options d'installation : dossier, DLC, langue, aperçu GOG.
  final defaultRoot = GogHelper.defaultGamesDir;
  final langEntries = game.languages.entries.toList()
    ..sort((a, b) => a.value.toLowerCase().compareTo(b.value.toLowerCase()));
  final langOptions = <String, String>{}
    ..addEntries(langEntries.map((e) => MapEntry(
          GogHelper.localeForLanguage(e.key),
          '${e.value} (${e.key})',
        )));
  var root = defaultRoot;
  var includeDlcs = false;
  var selectedLang = langOptions.isEmpty
      ? 'en-US'
      : langOptions.containsKey('en-US')
          ? 'en-US'
          : langOptions.keys.first;
  final previewUrl = game.bannerUrl ?? game.imageUrl;
  final chosenOptions = await showDialog<GogInstallOptions>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(
          l.gogInstallTitle(game.title),
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: SizedBox(
          width: 460,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (previewUrl != null && previewUrl.isNotEmpty) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    previewUrl,
                    height: 110,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => const SizedBox.shrink(),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              Text(
                l.gogInstallBody,
                style: TextStyle(
                  color: YalinColors.textSecondary,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l.gogInstallFolderLabel,
                style: TextStyle(
                  color: YalinColors.textSecondary,
                  fontSize: 11.5,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: YalinColors.surface,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  root,
                  style: TextStyle(color: YalinColors.textPrimary, fontSize: 12),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () async {
                    final folder = await nativePick(dialogContext, folder: true);
                    if (folder != null &&
                        folder.isNotEmpty &&
                        dialogContext.mounted) {
                      setState(() => root = folder);
                    }
                  },
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  child: Text(
                    l.gogInstallChoose,
                    style: TextStyle(
                      color: YalinColors.turquoise,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ),
              if (langEntries.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  l.gogInstallLanguage,
                  style: TextStyle(
                    color: YalinColors.textSecondary,
                    fontSize: 11.5,
                  ),
                ),
                const SizedBox(height: 4),
                DropdownButtonFormField<String>(
                  value: selectedLang,
                  dropdownColor: YalinColors.container,
                  style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
                  decoration: InputDecoration(
                    isDense: true,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: YalinColors.divider),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: YalinColors.turquoise),
                    ),
                  ),
                  items: [
                    for (final e in langOptions.entries)
                      DropdownMenuItem<String>(
                        value: e.key,
                        child: Text(e.value),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => selectedLang = v);
                  },
                ),
              ],
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: YalinColors.turquoise,
                title: Text(
                  l.gogInstallDlcs,
                  style: TextStyle(color: YalinColors.textPrimary, fontSize: 13.5),
                ),
                value: includeDlcs,
                onChanged: (v) => setState(() => includeDlcs = v ?? false),
              ),
              if (game.storeUrl != null && game.storeUrl!.isNotEmpty)
                TextButton.icon(
                  onPressed: () => SystemHelper.openUrl(game.storeUrl!),
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  icon: Icon(
                    Icons.open_in_new,
                    size: 15,
                    color: YalinColors.turquoise,
                  ),
                  label: Text(
                    l.gogViewStore,
                    style: TextStyle(
                      color: YalinColors.turquoise,
                      fontSize: 12.5,
                    ),
                  ),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(
              GogInstallOptions(
                root,
                includeDlcs: includeDlcs,
                lang: selectedLang,
              ),
            ),
            child: Text(
              l.install,
              style: TextStyle(color: YalinColors.turquoise),
            ),
          ),
        ],
      ),
    ),
  );
  if (chosenOptions == null || !context.mounted) return;
  root = chosenOptions.root;

  // 1b. Version à installer : Linux native (si disponible) ou Windows.
  var platform = 'windows';
  if (game.hasLinux) {
    if (!context.mounted) return;
    final chosenPlatform = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(
          l.gogPlatformTitle(game.title),
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.computer, color: YalinColors.turquoise),
              title: Text(
                l.gogPlatformLinux,
                style: TextStyle(color: YalinColors.textPrimary),
              ),
              subtitle: Text(
                l.gogPlatformLinuxHint,
                style: TextStyle(color: YalinColors.textSecondary, fontSize: 12),
              ),
              onTap: () => Navigator.of(dialogContext).pop('linux'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.desktop_windows_outlined, color: YalinColors.turquoise),
              title: Text(
                l.gogPlatformWindows,
                style: TextStyle(color: YalinColors.textPrimary),
              ),
              subtitle: Text(
                l.gogPlatformWindowsHint,
                style: TextStyle(color: YalinColors.textSecondary, fontSize: 12),
              ),
              onTap: () => Navigator.of(dialogContext).pop('windows'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
    if (chosenPlatform == null) return;
    platform = chosenPlatform;
  }

  // 2. Téléchargement (gogdl crée le sous-dossier du jeu).
  if (!context.mounted) return;
  final progress = TaskProgressNotifier(
    TaskProgress(message: l.gogDownloading(game.title)),
  );
  // ignore: unawaited_futures
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => TaskProgressDialog(
      title: l.gogDownloading(game.title),
      progress: progress,
    ),
  );
  final ok = await GogHelper.download(
    game.id,
    root,
    platform: platform,
    lang: chosenOptions.lang,
    includeDlcs: chosenOptions.includeDlcs,
    onProgress: (p) => progress.update(p, l.gogDownloading(game.title)),
  );
  if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
  if (!context.mounted) return;
  if (!ok) {
    await _gogMessage(context, l.gogDownloadFailed(game.title));
    return;
  }

  // Bannière : image GOG du jeu, sinon Steam public (sans clé).
  String? gogBanner;
  if (game.bannerUrl != null && game.bannerUrl!.isNotEmpty) {
    gogBanner = await BannerHelper.download(game.bannerUrl!, game.title);
  }
  if (gogBanner == null) {
    gogBanner = await BannerHelper.fromSteam(game.title);
  }

  // 2b. Version Linux native : lancement direct, sans Wine.
  if (platform == 'linux') {
    final linuxExes = await GogHelper.findLinuxExecutables(root);
    if (!context.mounted) return;
    if (linuxExes.isEmpty) {
      await _gogMessage(context, l.gogNoLinuxExe(root));
      return;
    }
    List<String> selectedLinux;
    if (linuxExes.length == 1) {
      selectedLinux = [linuxExes.first];
    } else {
      final picked = await showDialog<List<String>>(
        context: context,
        builder: (_) => _InstalledProgramsDialog(paths: linuxExes, prefix: root),
      );
      if (picked == null || picked.isEmpty) return;
      selectedLinux = picked;
    }
    for (final exe in selectedLinux) {
      try {
        await SystemHelper.hostRun('chmod', ['+x', exe]);
      } catch (_) {}
      await AppDatabase.instance.saveCategorizedFile(
        path: exe,
        name: game.title,
        exec: shellQuote(exe),
        comment: 'Jeux',
        keywords: 'Jeux gog linux ${game.title} ${game.id}',
        extension: 'bin',
        category: 'Jeux',
        subcategory: '',
        handler: 'native',
        bannerPath: gogBanner,
      );
    }
    if (context.mounted) {
      await _gogMessage(
        context,
        '${l.gogInstalled(game.title)}\n\n'
        '${l.labelFileType}: ${EntryInfo.typeLabel(l, 'bin')}\n'
        '${l.labelOrigin}: ${l.originGogLinux}',
      );
    }
    return;
  }

  // 3. Programme .exe du jeu.
  final exes = await GogHelper.findExecutables(root);
  if (!context.mounted) return;
  if (exes.isEmpty) {
    await _gogMessage(context, l.gogNoExe(root));
    return;
  }
  List<String> selected;
  if (exes.length == 1) {
    selected = [exes.first];
  } else {
    final picked = await showDialog<List<String>>(
      context: context,
      builder: (_) => _InstalledProgramsDialog(paths: exes, prefix: root),
    );
    if (picked == null || picked.isEmpty) return;
    selected = picked;
  }
  if (!context.mounted) return;

  // 4. Wine (système ou version privée).
  final runners = await WineRunnerHelper.listInstalled();
  final wineInstalled = await WineHelper.isWineInstalled();
  final ids = <String>[
    if (wineInstalled) 'wine',
    for (final r in runners) 'runner:${r.folder}',
  ];
  if (ids.isEmpty) {
    if (!context.mounted) return;
    final open = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(
          l.wineRequiredTitle,
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: Text(
          l.wineRequiredBody,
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
              l.wineRunnersManage,
              style: TextStyle(color: YalinColors.turquoise),
            ),
          ),
        ],
      ),
    );
    if (open == true && context.mounted) {
      await showDialog<void>(
        context: context,
        builder: (_) => const _WineRunnersDialog(),
      );
    }
    return;
  }
  var chosen = ids.first;
  if (ids.length > 1) {
    if (!context.mounted) return;
    final c = await showDialog<String>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        backgroundColor: YalinColors.container,
        title: Text(
          l.wineRunnersTitle,
          style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
        ),
        children: [
          for (final id in ids)
            SimpleDialogOption(
              onPressed: () => Navigator.of(dialogContext).pop(id),
              child: Text(
                id == 'wine' ? l.wineRunnersSystem : id.substring('runner:'.length),
                style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
              ),
            ),
        ],
      ),
    );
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

  // 5. Préfixe dédié et ajout à la bibliothèque.
  final prefix = p.join(
    InstallerHelper.prefixesRoot,
    'gog-${game.id}',
  );
  await Directory(prefix).create(recursive: true);
  for (final exe in selected) {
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
      name: game.title,
      exec: exec,
      comment: 'Jeux',
      keywords: 'Jeux gog ${game.title} ${game.id}',
      extension: 'exe',
      category: 'Jeux',
      subcategory: '',
      handler: 'wine',
      runner: runner?.folder,
      bannerPath: gogBanner,
    );
  }
  if (context.mounted) {
    await _gogMessage(
      context,
      '${l.gogInstalled(game.title)}\n\n'
      '${l.labelFileType}: ${EntryInfo.typeLabel(l, 'exe')}\n'
      '${l.labelOrigin}: ${l.originGogWindows}',
    );
  }
}
