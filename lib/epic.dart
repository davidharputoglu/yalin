part of 'main.dart';

// ---------------------------------------------------------------------------
// Compte Epic Games via Legendary (CLI open source). Yalın télécharge le
// binaire, gère la connexion (code d'autorisation Epic), liste les jeux du
// compte, les installe et ajoute les entrées à la bibliothèque.
// ---------------------------------------------------------------------------

class EpicGame {
  final String appName;
  final String title;
  final String? bannerUrl;
  const EpicGame({required this.appName, required this.title, this.bannerUrl});
}

class EpicInstalledGame {
  final String appName;
  final String title;
  final String installPath;
  final String executable;
  final String platform;
  const EpicInstalledGame({
    required this.appName,
    required this.title,
    required this.installPath,
    required this.executable,
    required this.platform,
  });
}

class EpicHelper {
  static const String authUrl = 'https://legendary.gl/epiclogin';
  static const String _releasesApi =
      'https://api.github.com/repos/legendary-gl/legendary/releases/latest';

  static String get _home => Platform.environment['HOME'] ?? '';
  static String get dataDir =>
      p.join(_home, '.local', 'share', 'yalin', 'epic');
  static String get configDir => p.join(dataDir, 'config');
  static String get gamesDir => p.join(dataDir, 'games');
  static String get _toolsDir =>
      p.join(_home, '.local', 'share', 'yalin', 'tools', 'legendary');
  static String get binaryPath => p.join(_toolsDir, 'legendary');
  static String get _configFile => p.join(configDir, 'config.ini');

  static Future<String> _assetName() async {
    try {
      final res = await Process.run('uname', ['-m']);
      final arch = (res.stdout as String? ?? '').trim().toLowerCase();
      if (arch == 'aarch64' || arch == 'arm64') return 'legendary_linux_arm64';
    } catch (_) {}
    return 'legendary_linux_x64';
  }

  static Map<String, String> _env() {
    return {
      ...Platform.environment,
      'LEGENDARY_CONFIG_PATH': configDir,
    };
  }

  static Future<void> _ensureConfig() async {
    await Directory(configDir).create(recursive: true);
    final f = File(_configFile);
    if (!await f.exists()) {
      await f.writeAsString(
        '[Legendary]\n'
        'disable_update_check = true\n'
        'disable_update_notice = true\n',
      );
    }
  }

  /// Installe le binaire Legendary s'il manque. Retourne false en cas
  /// d'échec (réseau, téléchargement...).
  static Future<bool> ensureInstalled({
    void Function(int received, int? total)? onProgress,
  }) async {
    try {
      final f = File(binaryPath);
      if (await f.exists() && await f.length() > 100000) {
        return true;
      }
      await Directory(_toolsDir).create(recursive: true);
      final asset = await _assetName();
      final client = newHttpClient();
      try {
        final req = await client.getUrl(Uri.parse(_releasesApi));
        req.headers.set('User-Agent', 'Yalin-App');
        req.headers.set('Accept', 'application/vnd.github+json');
        final resp = await req.close().timeout(_kHttpTimeout);
        if (resp.statusCode != 200) return false;
        final body =
            await resp.transform(utf8.decoder).join().timeout(_kHttpTimeout);
        final rel = jsonDecode(body) as Map<String, dynamic>;
        final assets = (rel['assets'] as List<dynamic>? ?? const [])
            .cast<Map<String, dynamic>>();
        String? url;
        for (final a in assets) {
          if (a['name'] == asset) {
            url = a['browser_download_url'] as String?;
            break;
          }
        }
        if (url == null) return false;
        final dl = await client.getUrl(Uri.parse(url));
        dl.headers.set('User-Agent', 'Yalin-App');
        final dlResp = await dl.close().timeout(_kHttpTimeout);
        if (dlResp.statusCode != 200) return false;
        final total = dlResp.contentLength > 0 ? dlResp.contentLength : null;
        final tmp = File('$binaryPath.tmp');
        final sink = tmp.openWrite();
        var received = 0;
        await for (final chunk in dlResp.timeout(_kHttpTimeout)) {
          sink.add(chunk);
          received += chunk.length;
          if (onProgress != null) onProgress(received, total);
        }
        await sink.close();
        await tmp.rename(binaryPath);
        try {
          await Process.run('chmod', ['+x', binaryPath]);
        } catch (_) {}
        await _ensureConfig();
        return true;
      } finally {
        client.close();
      }
    } catch (_) {
      return false;
    }
  }

  static Map<String, dynamic>? _extractJsonMap(String output) {
    final start = output.indexOf('{');
    final end = output.lastIndexOf('}');
    if (start < 0 || end <= start) return null;
    try {
      final decoded = jsonDecode(output.substring(start, end + 1));
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  static List<Map<String, dynamic>>? _extractJsonList(String output) {
    final start = output.indexOf('[');
    final end = output.lastIndexOf(']');
    if (start < 0 || end <= start) return null;
    try {
      final decoded = jsonDecode(output.substring(start, end + 1));
      if (decoded is! List) return null;
      return decoded
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    } catch (_) {
      return null;
    }
  }

  static Future<ProcessResult> _run(List<String> args) async {
    return Process.run(binaryPath, args, environment: _env());
  }

  /// Nom du compte Epic connecté, ou null si aucun compte n'est connecté.
  static Future<String?> accountName() async {
    try {
      if (!await File(binaryPath).exists()) return null;
      await _ensureConfig();
      final res = await _run(['status', '--offline', '--json']);
      final out = '${res.stdout ?? ''}';
      final data = _extractJsonMap(out);
      if (data == null) return null;
      final account = (data['account'] as String? ?? '').trim();
      if (account.isEmpty || account.contains('not logged in')) return null;
      return account;
    } catch (_) {
      return null;
    }
  }

  static Future<bool> isLoggedIn() async => (await accountName()) != null;

  /// Extrait le code d'autorisation si l'utilisateur a collé le JSON complet
  /// de la page legendary.gl/epiclogin.
  static String extractAuthCode(String input) {
    var code = input.trim();
    if (code.isEmpty) return '';
    if (code.startsWith('{')) {
      try {
        final decoded = jsonDecode(code);
        if (decoded is Map) {
          final c = decoded['authorizationCode'];
          if (c is String && c.trim().isNotEmpty) return c.trim();
        }
      } catch (_) {}
      final m = RegExp(r'"authorizationCode"\s*:\s*"([^"]+)"').firstMatch(code);
      if (m != null) return m.group(1)!.trim();
    }
    if (code.startsWith('"') && code.endsWith('"') && code.length > 1) {
      code = code.substring(1, code.length - 1).trim();
    }
    return code;
  }

  static Future<bool> login(String codeOrJson) async {
    final code = extractAuthCode(codeOrJson);
    if (code.isEmpty) return false;
    if (!await ensureInstalled()) return false;
    await _ensureConfig();
    try {
      final res = await _run(['auth', '--code', code]);
      if (res.exitCode != 0) return false;
      final out = '${res.stdout ?? ''}\n${res.stderr ?? ''}'.toLowerCase();
      if (out.contains('successfully logged in')) return true;
      // Le CLI renvoie parfois 0 même en cas d'échec : on vérifie le statut.
      return (await accountName()) != null;
    } catch (_) {
      return false;
    }
  }

  static Future<void> logout() async {
    try {
      final f = File(_configFile);
      if (await f.exists()) await f.delete();
      await _ensureConfig();
    } catch (_) {}
  }

  static String? _bannerFromMetadata(Map<String, dynamic>? metadata) {
    final images = metadata?['keyImages'];
    if (images is! List) return null;
    const preferred = [
      'DieselGameBoxTall',
      'DieselGameBox',
      'DieselStoreFrontTall',
      'Thumbnail',
      'OfferImageTall',
    ];
    for (final type in preferred) {
      for (final img in images) {
        if (img is Map && img['type'] == type) {
          final url = img['url'] as String?;
          if (url != null && url.isNotEmpty) return url;
        }
      }
    }
    return null;
  }

  /// Jeux possédés sur le compte Epic. Retourne null en cas d'échec.
  static Future<List<EpicGame>?> ownedGames() async {
    try {
      if (!await ensureInstalled()) return null;
      await _ensureConfig();
      final res = await _run(['list', '--json']);
      if (res.exitCode != 0) return null;
      final list = _extractJsonList('${res.stdout ?? ''}');
      if (list == null) return null;
      final out = <EpicGame>[];
      for (final item in list) {
        final appName = (item['app_name'] as String? ?? '').trim();
        final title = (item['app_title'] as String? ?? '').trim();
        if (appName.isEmpty) continue;
        final metadata = item['metadata'] is Map
            ? Map<String, dynamic>.from(item['metadata'] as Map)
            : null;
        out.add(EpicGame(
          appName: appName,
          title: title.isEmpty ? appName : title,
          bannerUrl: _bannerFromMetadata(metadata),
        ));
      }
      out.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
      return out;
    } catch (_) {
      return null;
    }
  }

  static Future<List<EpicInstalledGame>> installedGames() async {
    try {
      if (!await File(binaryPath).exists()) return const [];
      await _ensureConfig();
      final res = await _run(['list-installed', '--json']);
      if (res.exitCode != 0) return const [];
      final list = _extractJsonList('${res.stdout ?? ''}');
      if (list == null) return const [];
      final out = <EpicInstalledGame>[];
      for (final item in list) {
        final appName = (item['app_name'] as String? ?? '').trim();
        if (appName.isEmpty) continue;
        out.add(EpicInstalledGame(
          appName: appName,
          title: (item['title'] as String? ?? appName).trim(),
          installPath: (item['install_path'] as String? ?? '').trim(),
          executable: (item['executable'] as String? ?? '').trim(),
          platform: (item['platform'] as String? ?? 'Windows').trim(),
        ));
      }
      return out;
    } catch (_) {
      return const [];
    }
  }

  /// Dossier des manifestes de l'application Epic Games Launcher (Windows
  /// via Wine, ou Heroic qui réutilise le même dossier).
  static String get launcherManifestsDir => p.join(
        _home,
        '.config',
        'Epic',
        'EpicGamesLauncher',
        'Data',
        'Manifests',
      );

  /// Jeux installés par l'Epic Games Launcher lui-même (fichiers .item).
  /// Les manifestes illisibles ou sans dossier installé sont ignorés.
  static Future<List<EpicInstalledGame>> installedGamesFromLauncher() async {
    final dir = Directory(launcherManifestsDir);
    if (!await dir.exists()) return const [];
    final out = <EpicInstalledGame>[];
    final seen = <String>{};
    try {
      await for (final e in dir.list(followLinks: false)) {
        if (e is! File || !e.path.toLowerCase().endsWith('.item')) continue;
        try {
          final decoded = jsonDecode(await e.readAsString());
          if (decoded is! Map) continue;
          final appName = (decoded['AppName'] as String? ?? '').trim();
          final title = (decoded['DisplayName'] as String? ?? '').trim();
          final installLocation =
              (decoded['InstallLocation'] as String? ?? '').trim();
          if (appName.isEmpty || title.isEmpty || installLocation.isEmpty) {
            continue;
          }
          if (!seen.add(appName)) continue;
          if (!await Directory(installLocation).exists()) continue;
          out.add(EpicInstalledGame(
            appName: appName,
            title: title,
            installPath: installLocation,
            executable: '',
            platform: 'Windows',
          ));
        } catch (_) {}
      }
    } catch (_) {}
    out.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
    return out;
  }

  /// true si le dossier des manifestes Epic Launcher existe (permet de
  /// savoir si l'absence de jeux est réelle ou si Epic n'est pas installé).
  static Future<bool> launcherManifestsPresent() async {
    try {
      return await Directory(launcherManifestsDir).exists();
    } catch (_) {
      return false;
    }
  }

  /// Commande de lancement d'un jeu via le protocole du lanceur Epic.
  static String launcherLaunchCommand(String appName) =>
      "xdg-open 'com.epicgames.launcher://apps/$appName?action=launch&silent=true'";

  static String defaultPrefix(String appName) {
    final safe = appName.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
    return p.join(InstallerHelper.prefixesRoot, 'epic-$safe');
  }

  /// Installe un jeu possédé avec Legendary. [onProgress] reçoit un
  /// pourcentage (0..1) quand il est détecté, sinon null.
  static Future<bool> installGame(
    String appName, {
    void Function(double? value)? onProgress,
  }) async {
    try {
      if (!await ensureInstalled()) return false;
      await _ensureConfig();
      await Directory(gamesDir).create(recursive: true);
      final proc = await Process.start(
        binaryPath,
        [
          '-y',
          'install',
          appName,
          '--base-path',
          gamesDir,
          '--platform',
          'Windows',
          '--skip-sdl',
          '--skip-dlcs',
        ],
        environment: _env(),
      );
      final pctRe = RegExp(r'(\d{1,3}(?:\.\d+)?)\s*%');
      void scan(String text) {
        if (onProgress == null) return;
        final matches = pctRe.allMatches(text);
        if (matches.isEmpty) return;
        final last = matches.last.group(1);
        final v = double.tryParse(last ?? '');
        if (v != null) onProgress((v / 100).clamp(0.0, 1.0));
      }

      final outSub = proc.stdout.transform(utf8.decoder).listen(scan);
      final errSub = proc.stderr.transform(utf8.decoder).listen(scan);
      final code = await proc.exitCode;
      await outSub.cancel();
      await errSub.cancel();
      if (code != 0) return false;
      final installed = await installedGames();
      return installed.any((g) => g.appName == appName);
    } catch (_) {
      return false;
    }
  }

  /// Noms d'applications Epic ayant une mise à jour disponible. Utilise
  /// `legendary list-installed --check-updates --csv` : la colonne
  /// « Update available » vaut True quand la version installée diffère de
  /// la dernière version publiée. Nécessite un compte connecté.
  static Future<Set<String>> availableUpdates() async {
    final out = <String>{};
    try {
      if (!await File(binaryPath).exists()) return out;
      await _ensureConfig();
      final res = await SystemHelper.hostRun('env', [
        'LEGENDARY_CONFIG_PATH=$configDir',
        binaryPath,
        'list-installed',
        '--check-updates',
        '--csv',
      ]);
      if (res.exitCode != 0) return out;
      final text = res.stdout as String? ?? '';
      List<String> parseCsv(String line) {
        final fields = <String>[];
        final buf = StringBuffer();
        var quoted = false;
        for (var i = 0; i < line.length; i++) {
          final ch = line[i];
          if (ch == '"') {
            if (quoted && i + 1 < line.length && line[i + 1] == '"') {
              buf.write('"');
              i++;
            } else {
              quoted = !quoted;
            }
          } else if (ch == ',' && !quoted) {
            fields.add(buf.toString());
            buf.clear();
          } else {
            buf.write(ch);
          }
        }
        fields.add(buf.toString());
        return fields;
      }

      final lines = text.split(RegExp(r'\r?\n'))
          .where((l) => l.trim().isNotEmpty)
          .toList();
      if (lines.isEmpty) return out;
      final header = parseCsv(lines.first)
          .map((h) => h.trim().toLowerCase())
          .toList();
      final appIdx = header.indexOf('app name');
      final updIdx = header.indexOf('update available');
      if (appIdx < 0 || updIdx < 0) return out;
      for (final line in lines.skip(1)) {
        final fields = parseCsv(line);
        if (fields.length <= updIdx || fields.length <= appIdx) continue;
        final upd = fields[updIdx].trim().toLowerCase();
        if (upd == 'true' || upd == '1' || upd == 'yes') {
          final app = fields[appIdx].trim();
          if (app.isNotEmpty) out.add(app);
        }
      }
    } catch (_) {}
    return out;
  }

  /// Met à jour un jeu Epic installé avec Legendary. Retourne true si
  /// l'outil s'est terminé sans erreur.
  static Future<bool> updateGame(
    String appName, {
    void Function(String line)? onOutput,
  }) async {
    try {
      if (!await File(binaryPath).exists()) return false;
      await _ensureConfig();
      final proc = await SystemHelper.hostStart('env', [
        'LEGENDARY_CONFIG_PATH=$configDir',
        binaryPath,
        'update',
        appName,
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

  static String launchCommand(
    EpicInstalledGame installed, {
    String? wineBin,
    String? prefix,
  }) {
    final parts = <String>[
      'LEGENDARY_CONFIG_PATH=${shellQuote(configDir)}',
      shellQuote(binaryPath),
      'launch',
      shellQuote(installed.appName),
    ];
    if (installed.platform.toLowerCase() == 'windows') {
      parts.add('--wine');
      parts.add(shellQuote(wineBin ?? 'wine'));
      if (prefix != null && prefix.isNotEmpty) {
        parts.add('--wine-prefix');
        parts.add(shellQuote(prefix));
      }
    }
    return parts.join(' ');
  }

  /// Ajoute un jeu Epic (déjà installé ou nouvellement installé) à la
  /// bibliothèque. Retourne true si l'entrée a été enregistrée.
  static Future<bool> addToLibrary(
    EpicGame game, {
    required EpicInstalledGame installed,
    String? wineBin,
    InstalledRunner? runner,
    String? prefix,
  }) async {
    String? banner;
    if (game.bannerUrl != null && game.bannerUrl!.isNotEmpty) {
      banner = await BannerHelper.download(game.bannerUrl!, game.title);
    }
    banner ??= await BannerHelper.fromSteam(game.title);
    final exec = launchCommand(installed, wineBin: wineBin, prefix: prefix);
    await AppDatabase.instance.saveCategorizedFile(
      path: 'epic:${game.appName}',
      name: game.title,
      exec: exec,
      comment: 'Jeux',
      keywords: 'Jeux epic ${game.title} ${game.appName}',
      extension: 'epic',
      category: 'Jeux',
      subcategory: '',
      handler: 'epic',
      runner: runner?.folder,
      bannerPath: banner,
    );
    return true;
  }
}

// ---------------------------------------------------------------------------
// Dialogues Epic Games
// ---------------------------------------------------------------------------

Future<bool?> showEpicLoginDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (_) => const _EpicLoginDialog(),
  );
}

class _EpicLoginDialog extends StatefulWidget {
  const _EpicLoginDialog();

  @override
  State<_EpicLoginDialog> createState() => _EpicLoginDialogState();
}

class _EpicLoginDialogState extends State<_EpicLoginDialog> {
  final _code = TextEditingController();
  bool _busy = false;
  bool _failed = false;
  String? _status;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    final l = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _failed = false;
      _status = l.epicPreparing;
    });
    if (!await EpicHelper.ensureInstalled(onProgress: (received, total) {
      if (!mounted) return;
      final mb = (received / 1048576).toStringAsFixed(1);
      setState(() {
        _status = total != null && total > 0
            ? '${l.epicLegendaryDownloading} $mb / ${(total / 1048576).toStringAsFixed(1)} MB'
            : '${l.epicLegendaryDownloading} $mb MB';
      });
    })) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _failed = true;
        _status = null;
      });
      return;
    }
    if (!mounted) return;
    setState(() => _status = l.epicLoggingIn);
    final ok = await EpicHelper.login(_code.text);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _busy = false;
        _failed = true;
        _status = null;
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
        l.epicLoginTitle,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
      ),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.epicLoginBody,
              style: TextStyle(
                color: YalinColors.textSecondary,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => SystemHelper.openUrl(EpicHelper.authUrl),
              icon: Icon(Icons.open_in_new, size: 16, color: YalinColors.turquoise),
              label: Text(
                l.epicLoginOpenPage,
                style: TextStyle(color: YalinColors.turquoise, fontSize: 12.5),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _code,
              autofocus: true,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
              decoration: InputDecoration(labelText: l.epicLoginFieldLabel),
              onSubmitted: (_) => _submit(),
            ),
            if (_status != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: YalinColors.turquoise,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _status!,
                      style: TextStyle(
                        color: YalinColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            if (_failed) ...[
              const SizedBox(height: 10),
              Text(
                l.epicLoginFailed,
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
            l.epicLoginAction,
            style: TextStyle(color: YalinColors.turquoise),
          ),
        ),
      ],
    );
  }
}

/// Affiche les jeux du compte Epic Games et retourne le jeu choisi.
Future<EpicGame?> showEpicGamesDialog(BuildContext context) {
  return showDialog<EpicGame>(
    context: context,
    builder: (_) => const _EpicGamesDialog(),
  );
}

class _EpicGamesDialog extends StatefulWidget {
  const _EpicGamesDialog();

  @override
  State<_EpicGamesDialog> createState() => _EpicGamesDialogState();
}

class _EpicGamesDialogState extends State<_EpicGamesDialog> {
  final _filter = TextEditingController();
  List<EpicGame>? _games;
  final Set<String> _installed = {};
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _filter.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    final games = await EpicHelper.ownedGames();
    final installed = await EpicHelper.installedGames();
    if (!mounted) return;
    setState(() {
      _loading = false;
      _failed = games == null;
      _games = games ?? const [];
      _installed
        ..clear()
        ..addAll(installed.map((g) => g.appName));
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final query = _filter.text.trim().toLowerCase();
    final all = _games ?? const <EpicGame>[];
    final visible = query.isEmpty
        ? all
        : all.where((g) => g.title.toLowerCase().contains(query)).toList();
    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(
        l.epicGamesTitle,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
      ),
      content: SizedBox(
        width: 560,
        height: 480,
        child: Column(
          children: [
            TextField(
              controller: _filter,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
              decoration: InputDecoration(
                hintText: l.steamGamesSearchHint,
                prefixIcon: Icon(Icons.search_rounded, color: YalinColors.textSecondary),
                suffixIcon: _filter.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: l.clearSearch,
                        icon: Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: YalinColors.textSecondary,
                        ),
                        onPressed: () {
                          _filter.clear();
                          setState(() {});
                        },
                      ),
                isDense: true,
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                l.libraryCount(visible.length),
                style: TextStyle(color: YalinColors.textSecondary, fontSize: 11.5),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: _loading
                  ? Center(
                      child: Text(
                        l.epicGamesLoading,
                        style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5),
                      ),
                    )
                  : _failed
                      ? Center(
                          child: Text(
                            l.epicGamesLoadFailed,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: YalinColors.danger, fontSize: 12.5),
                          ),
                        )
                      : all.isEmpty
                          ? Center(
                              child: Text(
                                l.epicGamesEmpty,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: YalinColors.textSecondary),
                              ),
                            )
                          : ListView.builder(
                              itemCount: visible.length,
                              itemBuilder: (context, index) {
                                final g = visible[index];
                                final installed = _installed.contains(g.appName);
                                return ListTile(
                                  dense: true,
                                  leading: Icon(
                                    Icons.extension_outlined,
                                    color: YalinColors.turquoise,
                                  ),
                                  title: Text(
                                    g.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(color: YalinColors.textPrimary),
                                  ),
                                  trailing: Text(
                                    installed ? l.epicInstalled : l.epicNotInstalled,
                                    style: TextStyle(
                                      color: installed
                                          ? YalinColors.turquoise
                                          : YalinColors.textSecondary,
                                      fontSize: 11,
                                    ),
                                  ),
                                  onTap: () => Navigator.of(context).pop(g),
                                );
                              },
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
        if (_failed)
          TextButton(
            onPressed: _load,
            child: Text(l.retry, style: TextStyle(color: YalinColors.turquoise)),
          ),
      ],
    );
  }
}

/// Installe (si besoin) puis ajoute un jeu Epic à la bibliothèque.
Future<void> installEpicGame(BuildContext context, EpicGame game) async {
  final l = AppLocalizations.of(context)!;
  if (!await EpicHelper.ensureInstalled()) {
    if (context.mounted) {
      await _epicMessage(context, l.epicLegendaryFailed);
    }
    return;
  }
  if (!context.mounted) return;
  var installed = await EpicHelper.installedGames();
  var entry = installed.where((g) => g.appName == game.appName).toList();
  if (entry.isNotEmpty && !await Directory(entry.first.installPath).exists()) {
    // Entrée fantôme : le dossier a été supprimé, on réinstalle.
    entry = const [];
  }

  String? wineBin;
  InstalledRunner? runner;
  String? prefix;

  if (entry.isEmpty) {
    // Téléchargement + installation avec Legendary.
    final progress = TaskProgressNotifier(
      TaskProgress(message: l.epicDownloading(game.title)),
    );
    // ignore: unawaited_futures
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => TaskProgressDialog(
        title: l.epicInstallTitle(game.title),
        progress: progress,
      ),
    );
    final ok = await EpicHelper.installGame(
      game.appName,
      onProgress: (value) {
        final pct = value == null ? '' : ' ${(value * 100).round()} %';
        progress.update(value, '${l.epicDownloading(game.title)}$pct');
      },
    );
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
    if (!context.mounted) return;
    if (!ok) {
      await _epicMessage(context, l.epicInstallFailed);
      return;
    }
    installed = await EpicHelper.installedGames();
    entry = installed.where((g) => g.appName == game.appName).toList();
    if (entry.isEmpty) {
      if (context.mounted) await _epicMessage(context, l.epicInstallFailed);
      return;
    }
    if (!context.mounted) return;
  }

  final target = entry.first;
  if (target.platform.toLowerCase() == 'windows') {
    final wine = await chooseWineRunner(context);
    if (wine == null) return;
    wineBin = wine.wineBin;
    runner = wine.runner;
    prefix = EpicHelper.defaultPrefix(game.appName);
    await Directory(prefix).create(recursive: true);
  }

  if (!context.mounted) return;
  await EpicHelper.addToLibrary(
    game,
    installed: target,
    wineBin: wineBin,
    runner: runner,
    prefix: prefix,
  );
  if (!context.mounted) return;
  await _epicMessage(
    context,
    '${l.epicInstalledMessage(game.title)}\n\n'
    '${l.labelFileType}: ${EntryInfo.typeLabel(l, 'epic')}\n'
    '${l.labelOrigin}: ${l.originEpic}',
  );
}

Future<void> _epicMessage(BuildContext context, String message) async {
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
