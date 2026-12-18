part of 'main.dart';

// ---------------------------------------------------------------------------
// Compte itch.io : connexion par clé API, liste des jeux achetés, recherche,
// téléchargement et installation (archives ou fichiers directs).
// ---------------------------------------------------------------------------

class ItchGame {
  final int id;
  final int downloadKeyId;
  final String title;
  final String url;
  final String? coverUrl;
  final List<String> traits;
  const ItchGame({
    required this.id,
    required this.downloadKeyId,
    required this.title,
    required this.url,
    this.coverUrl,
    this.traits = const [],
  });

  bool get hasLinux => traits.contains('p_linux');
  bool get hasWindows => traits.contains('p_windows');
  bool get hasMac => traits.contains('p_osx');
}

class ItchUpload {
  final int id;
  final String filename;
  final String displayName;
  final int size;
  final String type;
  final List<String> platforms;
  final bool demo;
  final bool preorder;
  const ItchUpload({
    required this.id,
    required this.filename,
    required this.displayName,
    required this.size,
    required this.type,
    required this.platforms,
    this.demo = false,
    this.preorder = false,
  });
}

String itchPlatformLabel(String platform) {
  return switch (platform.toLowerCase()) {
    'linux' => 'Linux',
    'windows' => 'Windows',
    'osx' => 'macOS',
    'android' => 'Android',
    'web' => 'Web',
    _ => platform,
  };
}

ItchGame? itchGameFromOwnedKey(Map<String, dynamic> raw) {
  final game = raw['game'];
  if (game is! Map) return null;
  final id = (raw['game_id'] as num?)?.toInt() ??
      (game['id'] as num?)?.toInt();
  final keyId = (raw['id'] as num?)?.toInt();
  final title = (game['title'] as String? ?? '').trim();
  if (id == null || keyId == null || title.isEmpty) return null;
  final traits = (game['traits'] as List?)
          ?.whereType<String>()
          .toList() ??
      const <String>[];
  final cover = (game['cover_url'] as String? ?? '').trim();
  return ItchGame(
    id: id,
    downloadKeyId: keyId,
    title: title,
    url: (game['url'] as String? ?? '').trim(),
    coverUrl: cover.isEmpty ? null : cover,
    traits: traits,
  );
}

ItchUpload? itchUploadFromJson(Map<String, dynamic> raw) {
  final id = (raw['id'] as num?)?.toInt();
  final filename = (raw['filename'] as String? ?? '').trim();
  if (id == null || filename.isEmpty) return null;
  final display = (raw['display_name'] as String? ??
          raw['displayName'] as String? ??
          '')
      .trim();
  final size = (raw['size'] as num?)?.toInt() ?? 0;
  final type = (raw['type'] as String? ?? 'default').trim();
  final traits = <String>[];
  final rawTraits = raw['traits'];
  if (rawTraits is List) traits.addAll(rawTraits.whereType<String>());
  final platforms = <String>{};
  final rawPlatforms = raw['platforms'];
  if (rawPlatforms is Map) {
    for (final e in rawPlatforms.entries) {
      final v = e.value;
      if (v == true || (v is String && v.isNotEmpty)) {
        platforms.add(e.key.toString().toLowerCase());
      }
    }
  }
  for (final t in traits) {
    if (t == 'p_windows') platforms.add('windows');
    if (t == 'p_linux') platforms.add('linux');
    if (t == 'p_osx') platforms.add('osx');
    if (t == 'p_android') platforms.add('android');
  }
  if (type == 'html') platforms.add('web');
  return ItchUpload(
    id: id,
    filename: filename,
    displayName: display,
    size: size,
    type: type,
    platforms: platforms.toList(),
    demo: raw['demo'] == true || traits.contains('demo'),
    preorder: raw['preorder'] == true || traits.contains('preorder'),
  );
}

class ItchHelper {
  static const String _keyApi = 'itch_api_key';
  static const String _keyUser = 'itch_username';
  static const String apiKeyPage = 'https://itch.io/user/settings/api-keys';
  static const String _base = 'https://api.itch.io';

  static Future<String> apiKey() async =>
      ((await AppDatabase.instance.getSetting(_keyApi)) ?? '').trim();

  static Future<bool> isConnected() async => (await apiKey()).isNotEmpty;

  static Future<String?> accountName() async {
    final key = await apiKey();
    if (key.isEmpty) return null;
    final saved = ((await AppDatabase.instance.getSetting(_keyUser)) ?? '').trim();
    if (saved.isNotEmpty) return saved;
    final client = newHttpClient();
    try {
      final data = await _getJson(client, Uri.parse('$_base/profile'), key);
      final user = data?['user'];
      if (user is Map) {
        final display = (user['display_name'] as String? ?? '').trim();
        final username = (user['username'] as String? ?? '').trim();
        final name = display.isNotEmpty ? display : username;
        if (name.isNotEmpty) {
          await AppDatabase.instance.setSetting(_keyUser, name);
          return name;
        }
      }
    } catch (_) {
    } finally {
      client.close();
    }
    return 'itch.io';
  }

  static Future<void> logout() async {
    await AppDatabase.instance.setSetting(_keyApi, '');
    await AppDatabase.instance.setSetting(_keyUser, '');
  }

  /// Valide la clé API, récupère le pseudo et l'enregistre.
  static Future<({String? name, String? error})> connect(
    String keyInput,
  ) async {
    final key = keyInput.trim();
    if (key.isEmpty) return (name: null, error: 'empty');
    final client = newHttpClient();
    try {
      final data = await _getJson(client, Uri.parse('$_base/profile'), key);
      if (data == null) return (name: null, error: 'invalid');
      final user = data['user'];
      if (user is! Map) return (name: null, error: 'invalid');
      final display = (user['display_name'] as String? ?? '').trim();
      final username = (user['username'] as String? ?? '').trim();
      final name = display.isNotEmpty ? display : username;
      await AppDatabase.instance.setSetting(_keyApi, key);
      await AppDatabase.instance.setSetting(
        _keyUser,
        name.isEmpty ? 'itch.io' : name,
      );
      return (name: name.isEmpty ? 'itch.io' : name, error: null);
    } catch (_) {
      return (name: null, error: 'network');
    } finally {
      client.close();
    }
  }

  static Future<Map<String, dynamic>?> _getJson(
    HttpClient client,
    Uri uri,
    String key,
  ) async {
    final req = await client.getUrl(uri);
    req.headers.set('Authorization', 'Bearer $key');
    req.headers.set('User-Agent', 'Yalin-App');
    final resp = await req.close().timeout(_kHttpTimeout);
    final body =
        await resp.transform(utf8.decoder).join().timeout(_kHttpTimeout);
    if (resp.statusCode != 200) return null;
    final decoded = jsonDecode(body);
    return decoded is Map<String, dynamic> ? decoded : null;
  }

  /// Liste les jeux possédés (clés de téléchargement), toutes pages.
  static Future<List<ItchGame>?> ownedGames() async {
    final key = await apiKey();
    if (key.isEmpty) return null;
    final client = newHttpClient();
    try {
      final out = <ItchGame>[];
      final seen = <int>{};
      for (var page = 1; page <= 50; page++) {
        final uri = Uri.parse(
          '$_base/profile/owned-keys?page=$page&per_page=500',
        );
        final data = await _getJson(client, uri, key);
        if (data == null) return page == 1 ? null : out;
        final keys = data['owned_keys'];
        if (keys is! List || keys.isEmpty) break;
        for (final raw in keys) {
          if (raw is! Map) continue;
          final game = itchGameFromOwnedKey(Map<String, dynamic>.from(raw));
          if (game == null || !seen.add(game.id)) continue;
          out.add(game);
        }
      }
      out.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
      return out;
    } catch (_) {
      return null;
    } finally {
      client.close();
    }
  }

  /// Fichiers téléchargeables d'un jeu possédé.
  static Future<List<ItchUpload>?> uploads(ItchGame game) async {
    final key = await apiKey();
    if (key.isEmpty) return null;
    final client = newHttpClient();
    try {
      final uri = Uri.parse(
        '$_base/games/${game.id}/uploads?download_key_id=${game.downloadKeyId}',
      );
      final data = await _getJson(client, uri, key);
      if (data == null) return null;
      final list = data['uploads'];
      if (list is! List) return const [];
      final out = <ItchUpload>[];
      for (final raw in list) {
        if (raw is! Map) continue;
        final upload = itchUploadFromJson(Map<String, dynamic>.from(raw));
        if (upload != null) out.add(upload);
      }
      final playable = out
          .where((u) => !u.demo && !u.preorder && u.type != 'soundtrack')
          .toList();
      final result = playable.isEmpty ? out : playable;
      int rank(ItchUpload u) {
        if (u.platforms.contains('linux')) return 0;
        if (u.platforms.contains('windows')) return 1;
        if (u.platforms.contains('osx')) return 2;
        if (u.platforms.contains('android')) return 3;
        return 4;
      }

      result.sort((a, b) {
        final r = rank(a).compareTo(rank(b));
        if (r != 0) return r;
        return b.size.compareTo(a.size);
      });
      return result;
    } catch (_) {
      return null;
    } finally {
      client.close();
    }
  }

  /// Lien CDN temporaire pour télécharger un fichier possédé.
  static Future<String?> downloadUrl(int uploadId, int downloadKeyId) async {
    final key = await apiKey();
    if (key.isEmpty) return null;
    final client = newHttpClient();
    try {
      final uri = Uri.parse(
        '$_base/uploads/$uploadId/download?download_key_id=$downloadKeyId',
      );
      final req = await client.getUrl(uri);
      req.headers.set('Authorization', 'Bearer $key');
      req.headers.set('User-Agent', 'Yalin-App');
      req.followRedirects = false;
      final resp = await req.close().timeout(_kHttpTimeout);
      final body =
          await resp.transform(utf8.decoder).join().timeout(_kHttpTimeout);
      final loc = resp.headers.value('location');
      if (resp.statusCode >= 300 &&
          resp.statusCode < 400 &&
          loc != null &&
          loc.isNotEmpty) {
        return Uri.parse(_base).resolve(loc).toString();
      }
      if (resp.statusCode == 200) {
        try {
          final decoded = jsonDecode(body);
          if (decoded is Map && decoded['url'] is String) {
            return decoded['url'] as String;
          }
        } catch (_) {}
      }
      return null;
    } catch (_) {
      return null;
    } finally {
      client.close();
    }
  }

  static Future<bool> downloadFile(
    String url,
    String dest, {
    void Function(int received, int? total)? onProgress,
  }) async {
    final client = newHttpClient();
    File? tmp;
    try {
      final req = await client.getUrl(Uri.parse(url));
      req.headers.set('User-Agent', 'Yalin-App');
      final resp = await req.close().timeout(_kHttpTimeout);
      if (resp.statusCode != 200) {
        await resp.drain<void>();
        return false;
      }
      final total = resp.contentLength > 0 ? resp.contentLength : null;
      tmp = File('$dest.part');
      final sink = tmp.openWrite();
      var received = 0;
      try {
        await for (final chunk in resp.timeout(const Duration(seconds: 60))) {
          sink.add(chunk);
          received += chunk.length;
          onProgress?.call(received, total);
        }
      } finally {
        await sink.close();
      }
      if (received == 0) return false;
      final out = File(dest);
      if (await out.exists()) await out.delete();
      await tmp.rename(dest);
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
}

Future<void> _itchMessage(BuildContext context, String message) async {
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
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

Future<bool?> showItchConnectDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (_) => const _ItchConnectDialog(),
  );
}

class _ItchConnectDialog extends StatefulWidget {
  const _ItchConnectDialog();

  @override
  State<_ItchConnectDialog> createState() => _ItchConnectDialogState();
}

class _ItchConnectDialogState extends State<_ItchConnectDialog> {
  final _key = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _key.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await ItchHelper.connect(_key.text);
    if (!mounted) return;
    if (result.name != null) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _busy = false;
        _error = AppLocalizations.of(context)!.itchConnectFailed;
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
        l.itchConnectTitle,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
      ),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.itchHint,
              style: TextStyle(
                color: YalinColors.textSecondary,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _key,
              autofocus: true,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
              decoration: InputDecoration(labelText: l.itchApiKeyLabel),
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => SystemHelper.openUrl(ItchHelper.apiKeyPage),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, 0),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l.itchOpenApiKey,
                style: TextStyle(color: YalinColors.turquoise, fontSize: 12.5),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(
                _error!,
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
            _busy ? '…' : l.itchConnectButton,
            style: TextStyle(color: YalinColors.turquoise),
          ),
        ),
      ],
    );
  }
}

/// Affiche les jeux du compte itch.io connecté et retourne le jeu choisi.
Future<ItchGame?> showItchGamesDialog(BuildContext context) {
  return showDialog<ItchGame>(
    context: context,
    builder: (_) => const _ItchGamesDialog(),
  );
}

class _ItchGamesDialog extends StatefulWidget {
  const _ItchGamesDialog();

  @override
  State<_ItchGamesDialog> createState() => _ItchGamesDialogState();
}

class _ItchGamesDialogState extends State<_ItchGamesDialog> {
  final _filter = TextEditingController();
  List<ItchGame>? _games;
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
    final games = await ItchHelper.ownedGames();
    if (!mounted) return;
    setState(() {
      _loading = false;
      _failed = games == null;
      _games = games ?? const [];
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final query = _filter.text.trim().toLowerCase();
    final all = _games ?? const <ItchGame>[];
    final visible = query.isEmpty
        ? all
        : all.where((g) => g.title.toLowerCase().contains(query)).toList();
    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(
        l.itchGamesTitle,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
      ),
      content: SizedBox(
        width: 560,
        height: 480,
        child: Column(
          children: [
            TextField(
              controller: _filter,
              autofocus: true,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
              decoration: InputDecoration(
                hintText: l.steamGamesSearchHint,
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: YalinColors.textSecondary,
                ),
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
                style: TextStyle(
                  color: YalinColors.textSecondary,
                  fontSize: 11.5,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: _loading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: YalinColors.turquoise,
                      ),
                    )
                  : _failed
                      ? Center(
                          child: Text(
                            l.itchGamesError,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: YalinColors.danger,
                              fontSize: 12.5,
                            ),
                          ),
                        )
                      : all.isEmpty
                          ? Center(
                              child: Text(
                                l.itchGamesEmpty,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: YalinColors.textSecondary,
                                ),
                              ),
                            )
                          : visible.isEmpty
                              ? Center(
                                  child: Text(
                                    l.noResults,
                                    style: TextStyle(
                                      color: YalinColors.textSecondary,
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: visible.length,
                                  itemBuilder: (context, index) {
                                    final g = visible[index];
                                    final platforms = <String>[
                                      if (g.hasLinux) 'Linux',
                                      if (g.hasWindows) 'Windows',
                                      if (g.hasMac) 'macOS',
                                    ];
                                    return ListTile(
                                      dense: true,
                                      contentPadding: EdgeInsets.zero,
                                      leading: g.coverUrl != null
                                          ? ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                              child: Image.network(
                                                g.coverUrl!,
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
                                        style: TextStyle(
                                          color: YalinColors.textPrimary,
                                          fontSize: 13,
                                        ),
                                      ),
                                      subtitle: Text(
                                        platforms.isEmpty
                                            ? 'itch.io'
                                            : 'itch.io · ${platforms.join(' · ')}',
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
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
      ],
    );
  }
}

class _ItchUploadsDialog extends StatelessWidget {
  final ItchGame game;
  final List<ItchUpload> uploads;
  const _ItchUploadsDialog({required this.game, required this.uploads});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(
        l.itchChooseUploadTitle,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
      ),
      content: SizedBox(
        width: 520,
        height: 360,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              game.title,
              style: TextStyle(
                color: YalinColors.textSecondary,
                fontSize: 12.5,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: uploads.length,
                itemBuilder: (context, index) {
                  final u = uploads[index];
                  final mb = (u.size / 1048576).toStringAsFixed(1);
                  final platforms = u.platforms.map(itchPlatformLabel).toList();
                  final details = <String>[
                    if (platforms.isNotEmpty) platforms.join(' · '),
                    '$mb MB',
                    if (u.type.isNotEmpty && u.type != 'default') u.type,
                  ];
                  return ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.insert_drive_file_outlined,
                      color: YalinColors.turquoise,
                      size: 20,
                    ),
                    title: Text(
                      u.displayName.isNotEmpty ? u.displayName : u.filename,
                      style: TextStyle(
                        color: YalinColors.textPrimary,
                        fontSize: 13,
                      ),
                    ),
                    subtitle: Text(
                      details.join(' · '),
                      style: TextStyle(
                        color: YalinColors.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                    onTap: () => Navigator.of(context).pop(u),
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
      ],
    );
  }
}

/// Télécharge et installe un jeu itch.io possédé.
Future<void> installItchGame(BuildContext context, ItchGame game) async {
  final l = AppLocalizations.of(context)!;
  final uploads = await ItchHelper.uploads(game);
  if (!context.mounted) return;
  if (uploads == null) {
    await _itchMessage(context, l.itchUploadsError);
    return;
  }
  if (uploads.isEmpty) {
    await _itchMessage(context, l.itchNoUploads);
    return;
  }
  ItchUpload? upload;
  if (uploads.length == 1) {
    upload = uploads.first;
  } else {
    upload = await showDialog<ItchUpload>(
      context: context,
      builder: (_) => _ItchUploadsDialog(game: game, uploads: uploads),
    );
  }
  if (upload == null || !context.mounted) return;

  final url = await ItchHelper.downloadUrl(upload.id, game.downloadKeyId);
  if (!context.mounted) return;
  if (url == null || url.isEmpty) {
    await _itchMessage(context, l.itchNoFileUrl);
    return;
  }

  final home = Platform.environment['HOME'] ?? '';
  final downloadsDir = Directory(
    p.join(home, '.local', 'share', 'yalin', 'itch', 'downloads'),
  );
  await downloadsDir.create(recursive: true);
  final safeName = upload.filename.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
  final archivePath = p.join(
    downloadsDir.path,
    '${game.id}-${upload.id}-$safeName',
  );

  if (!context.mounted) return;
  final progress = TaskProgressNotifier(
    TaskProgress(message: l.itchDownloading(game.title)),
  );
  // ignore: unawaited_futures
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => TaskProgressDialog(
      title: l.itchDownloading(game.title),
      progress: progress,
    ),
  );
  final ok = await ItchHelper.downloadFile(
    url,
    archivePath,
    onProgress: (received, total) {
      final mb = (received / 1048576).toStringAsFixed(1);
      final value = (total != null && total > 0) ? received / total : null;
      final size = total != null && total > 0
          ? '$mb / ${(total / 1048576).toStringAsFixed(1)} MB'
          : '$mb MB';
      progress.update(value, '${l.itchDownloading(game.title)} $size');
    },
  );
  if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
  if (!context.mounted) return;
  if (!ok) {
    await _itchMessage(context, l.itchDownloadFailed(game.title));
    return;
  }

  final root = p.join(
    home,
    '.local',
    'share',
    'yalin',
    'games',
    'itch-${game.id}',
  );
  await Directory(root).create(recursive: true);
  if (!context.mounted) return;
  List<ArchiveCandidate> candidates = [];
  if (ArchiveHelper.isArchive(archivePath)) {
    final extractProgress = TaskProgressNotifier(
      TaskProgress(message: l.itchExtracting(game.title)),
    );
    // ignore: unawaited_futures
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => TaskProgressDialog(
        title: l.itchExtracting(game.title),
        progress: extractProgress,
      ),
    );
    final res = await ArchiveHelper.extract(
      archivePath,
      root,
      onProgress: (v) => extractProgress.update(v, l.itchExtracting(game.title)),
    );
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
    if (!context.mounted) return;
    if (!res.ok) {
      await _itchMessage(
        context,
        res.missingTool ? l.itchMissingTool : l.itchExtractFailed,
      );
      return;
    }
    final nonExec = await ExecFixHelper.findNonExecutable(root);
    if (nonExec.isNotEmpty) await ExecFixHelper.makeExecutable(nonExec);
    candidates = await ArchiveHelper.findCandidates(root);
  } else {
    final dest = p.join(root, safeName);
    try {
      await File(archivePath).copy(dest);
    } catch (_) {}
    final lower = safeName.toLowerCase();
    var kind = 'native';
    if (lower.endsWith('.exe')) {
      kind = 'exe';
    } else if (lower.endsWith('.msi')) {
      kind = 'msi';
    } else if (lower.endsWith('.appimage')) {
      kind = 'appimage';
    } else if (lower.endsWith('.sh')) {
      kind = 'sh';
    }
    candidates = [ArchiveCandidate(dest, kind, 0)];
  }
  try {
    await File(archivePath).delete();
  } catch (_) {}

  // Les installateurs .msi ne sont pas lancés directement.
  final runnable = candidates.where((c) => c.kind != 'msi').toList();
  if (!context.mounted) return;
  if (runnable.isEmpty) {
    await _itchMessage(context, l.itchNoProgram);
    return;
  }

  List<ArchiveCandidate> selected;
  if (runnable.length == 1) {
    selected = [runnable.first];
  } else {
    final picked = await showDialog<List<String>>(
      context: context,
      builder: (_) => _InstalledProgramsDialog(
        paths: runnable.map((c) => c.path).toList(),
        prefix: root,
      ),
    );
    if (picked == null || picked.isEmpty || !context.mounted) return;
    selected = runnable.where((c) => picked.contains(c.path)).toList();
  }
  if (selected.isEmpty || !context.mounted) return;

  String? banner;
  if (game.coverUrl != null && game.coverUrl!.isNotEmpty) {
    banner = await BannerHelper.download(game.coverUrl!, game.title);
  }
  banner ??= await BannerHelper.fromSteam(game.title);

  ({String wineBin, InstalledRunner? runner})? wine;
  for (final c in selected) {
    if (!context.mounted) return;
    if (c.kind == 'exe') {
      wine ??= await chooseWineRunner(context);
      if (wine == null || !context.mounted) return;
      final prefix = p.join(InstallerHelper.prefixesRoot, 'itch-${game.id}');
      await Directory(prefix).create(recursive: true);
      final exec = wine.runner != null
          ? WineRunnerHelper.execFor(
              runner: wine.runner!,
              path: c.path,
              isolated: false,
              prefix: prefix,
            )
          : WineRunnerHelper.systemExec(
              c.path,
              isolated: false,
              prefix: prefix,
            );
      await AppDatabase.instance.saveCategorizedFile(
        path: c.path,
        name: game.title,
        exec: exec,
        comment: 'Jeux',
        keywords: 'Jeux itch.io ${game.title} ${game.id}',
        extension: 'exe',
        category: 'Jeux',
        subcategory: '',
        handler: 'wine',
        runner: wine.runner?.folder,
        bannerPath: banner,
      );
      continue;
    }

    try {
      await SystemHelper.hostRun('chmod', ['+x', c.path]);
    } catch (_) {}
    String ext;
    String handler;
    String exec;
    Map<String, Object?>? options;
    if (c.kind == 'appimage') {
      ext = 'appimage';
      handler = 'appimage';
      exec = '"${c.path}"';
    } else if (c.kind == 'sh') {
      ext = 'sh';
      handler = 'shell';
      final terminal = await SystemHelper.findTerminalEmulator();
      final defaults = await ShellLaunch.defaultOptions();
      options = defaults;
      exec = ShellLaunch.buildExec(
        c.path,
        defaults,
        terminal,
        workDir: p.dirname(c.path),
      );
    } else {
      ext = 'bin';
      handler = 'native';
      exec = shellQuote(c.path);
    }
    await AppDatabase.instance.saveCategorizedFile(
      path: c.path,
      name: game.title,
      exec: exec,
      comment: 'Jeux',
      keywords: 'Jeux itch.io ${game.title} ${game.id}',
      extension: ext,
      category: 'Jeux',
      subcategory: '',
      handler: handler,
      bannerPath: banner,
      options: options,
    );
  }
  if (context.mounted) {
    await _itchMessage(
      context,
      '${l.itchInstalled(game.title)}\n\n'
      '${l.labelOrigin}: itch.io',
    );
  }
}
