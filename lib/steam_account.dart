part of 'main.dart';

// ---------------------------------------------------------------------------
// Compte Steam : connexion par clé API Steam + identifiant Steam (SteamID64,
// lien de profil ou nom personnalisé). Liste les jeux du compte et permet de
// les ajouter à la bibliothèque ; l'installation se fait dans le client Steam.
// ---------------------------------------------------------------------------

class SteamOwnedGame {
  final int appId;
  final String name;
  final int playtimeForever;
  final String? iconUrl;
  const SteamOwnedGame({
    required this.appId,
    required this.name,
    this.playtimeForever = 0,
    this.iconUrl,
  });
}

class SteamAccount {
  final String steamId;
  final String name;
  final String? avatarUrl;
  const SteamAccount({required this.steamId, required this.name, this.avatarUrl});
}

class SteamAccountHelper {
  static const String _keyApi = 'steam_api_key';
  static const String _keyId = 'steam_id';
  static const String _keyName = 'steam_name';
  static const String _keyAvatar = 'steam_avatar';

  static const String apiKeyPage = 'https://steamcommunity.com/dev/apikey';

  static Future<SteamAccount?> load() async {
    final db = AppDatabase.instance;
    final key = (await db.getSetting(_keyApi) ?? '').trim();
    final id = (await db.getSetting(_keyId) ?? '').trim();
    if (key.isEmpty || id.isEmpty) return null;
    final name = (await db.getSetting(_keyName) ?? '').trim();
    final avatar = await db.getSetting(_keyAvatar);
    return SteamAccount(
      steamId: id,
      name: name.isEmpty ? id : name,
      avatarUrl: (avatar == null || avatar.isEmpty) ? null : avatar,
    );
  }

  static Future<bool> isConnected() async => (await load()) != null;

  static Future<void> logout() async {
    final db = AppDatabase.instance;
    await db.setSetting(_keyApi, '');
    await db.setSetting(_keyId, '');
    await db.setSetting(_keyName, '');
    await db.setSetting(_keyAvatar, '');
  }

  /// Valide la clé et l'identifiant, récupère le pseudo Steam et enregistre
  /// le compte. [error] vaut 'empty', 'invalid_id', 'private' ou 'network'.
  static Future<({SteamAccount? account, String? error})> connect(
    String apiKey,
    String idOrUrl,
  ) async {
    final key = apiKey.trim();
    final input = idOrUrl.trim();
    if (key.isEmpty || input.isEmpty) return (account: null, error: 'empty');
    final client = newHttpClient();
    try {
      String? steamId;
      if (RegExp(r'^\d{17}$').hasMatch(input)) {
        steamId = input;
      } else {
        final prof =
            RegExp(r'steamcommunity\.com/profiles/(\d{17})').firstMatch(input);
        if (prof != null) steamId = prof.group(1);
        String? vanity;
        final idm =
            RegExp(r'steamcommunity\.com/id/([^/?#\s]+)').firstMatch(input);
        if (idm != null) vanity = idm.group(1);
        if (vanity == null &&
            !input.contains('/') &&
            !input.contains('.') &&
            !input.contains(' ')) {
          vanity = input;
        }
        if (vanity != null) {
          final uri = Uri.https(
            'api.steampowered.com',
            '/ISteamUser/ResolveVanityURL/v1/',
            {'key': key, 'vanityurl': vanity, 'format': 'json'},
          );
          final data = await _getJson(client, uri);
          final resp = data?['response'];
          if (resp is Map && resp['success'] == 1) {
            steamId = resp['steamid'] as String?;
          } else {
            return (account: null, error: 'invalid_id');
          }
        }
      }
      if (steamId == null || !RegExp(r'^\d{17}$').hasMatch(steamId)) {
        return (account: null, error: 'invalid_id');
      }

      final sumUri = Uri.https(
        'api.steampowered.com',
        '/ISteamUser/GetPlayerSummaries/v2/',
        {'key': key, 'steamids': steamId, 'format': 'json'},
      );
      final sum = await _getJson(client, sumUri);
      if (sum == null) return (account: null, error: 'network');
      final players = (sum['response'] as Map?)?['players'];
      if (players is! List || players.isEmpty) {
        return (account: null, error: 'invalid_id');
      }
      final p = players.first as Map;
      final name = (p['personaname'] as String? ?? '').trim();
      final avatar = p['avatarfull'] as String?;

      final owned = await _fetchOwned(client, key, steamId);
      if (owned == null) return (account: null, error: 'private');

      final db = AppDatabase.instance;
      await db.setSetting(_keyApi, key);
      await db.setSetting(_keyId, steamId);
      await db.setSetting(_keyName, name.isEmpty ? steamId : name);
      await db.setSetting(_keyAvatar, avatar ?? '');
      final account = SteamAccount(
        steamId: steamId,
        name: name.isEmpty ? steamId : name,
        avatarUrl: avatar,
      );
      return (account: account, error: null);
    } catch (_) {
      return (account: null, error: 'network');
    } finally {
      client.close();
    }
  }

  static Future<Map<String, dynamic>?> _getJson(
    HttpClient client,
    Uri uri,
  ) async {
    final req = await client.getUrl(uri);
    req.headers.set('User-Agent', 'Yalin-App');
    final resp = await req.close().timeout(_kHttpTimeout);
    final body =
        await resp.transform(utf8.decoder).join().timeout(_kHttpTimeout);
    if (resp.statusCode != 200) return null;
    final decoded = jsonDecode(body);
    return decoded is Map<String, dynamic> ? decoded : null;
  }

  static Future<List<SteamOwnedGame>?> _fetchOwned(
    HttpClient client,
    String key,
    String steamId,
  ) async {
    final uri = Uri.https(
      'api.steampowered.com',
      '/IPlayerService/GetOwnedGames/v1/',
      {
        'key': key,
        'steamid': steamId,
        'include_appinfo': '1',
        'include_played_free_games': '1',
        'format': 'json',
      },
    );
    final data = await _getJson(client, uri);
    if (data == null) return null;
    final resp = data['response'];
    if (resp is! Map) return null;
    final games = resp['games'];
    if (games is! List) {
      // Profil privé (réponse vide) : la liste des jeux n'est pas lisible.
      if (resp.isEmpty) return null;
      return const [];
    }
    final out = <SteamOwnedGame>[];
    for (final g in games) {
      if (g is! Map) continue;
      final id = g['appid'];
      final name = (g['name'] as String? ?? '').trim();
      if (id is! int || name.isEmpty) continue;
      final hash = g['img_icon_url'] as String?;
      out.add(SteamOwnedGame(
        appId: id,
        name: name,
        playtimeForever: (g['playtime_forever'] as num? ?? 0).toInt(),
        iconUrl: (hash != null && hash.isNotEmpty)
            ? 'https://media.steampowered.com/steamcommunity/public/images/apps/$id/$hash.jpg'
            : null,
      ));
    }
    out.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return out;
  }

  static Future<List<SteamOwnedGame>?> ownedGames() async {
    final acc = await load();
    if (acc == null) return null;
    final db = AppDatabase.instance;
    final key = (await db.getSetting(_keyApi) ?? '').trim();
    final client = newHttpClient();
    try {
      return await _fetchOwned(client, key, acc.steamId);
    } catch (_) {
      return null;
    } finally {
      client.close();
    }
  }
}

// ---------------------------------------------------------------------------
// Dialogues Steam
// ---------------------------------------------------------------------------

Future<bool?> showSteamConnectDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (_) => const _SteamConnectDialog(),
  );
}

class _SteamConnectDialog extends StatefulWidget {
  const _SteamConnectDialog();

  @override
  State<_SteamConnectDialog> createState() => _SteamConnectDialogState();
}

class _SteamConnectDialogState extends State<_SteamConnectDialog> {
  final _apiKey = TextEditingController();
  final _steamId = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _apiKey.dispose();
    _steamId.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await SteamAccountHelper.connect(_apiKey.text, _steamId.text);
    if (!mounted) return;
    if (result.account != null) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _busy = false;
        _error = switch (result.error) {
          'empty' => AppLocalizations.of(context)!.steamAccountEmptyFields,
          'private' => AppLocalizations.of(context)!.steamAccountPrivate,
          _ => AppLocalizations.of(context)!.steamAccountConnectFailed,
        };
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
        l.steamConnectButton,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
      ),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.steamAccountHint,
              style: TextStyle(
                color: YalinColors.textSecondary,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _apiKey,
              autofocus: true,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
              decoration: InputDecoration(labelText: l.steamApiKeyLabel),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _steamId,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
              decoration: InputDecoration(labelText: l.steamIdLabel),
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => SystemHelper.openUrl(SteamAccountHelper.apiKeyPage),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, 0),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l.steamOpenApiKey,
                style: TextStyle(color: YalinColors.turquoise, fontSize: 12.5),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l.steamProfilePublicHint,
              style: TextStyle(
                color: YalinColors.textSecondary,
                fontSize: 11.5,
                height: 1.4,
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
            _busy ? '…' : l.steamConnectButton,
            style: TextStyle(color: YalinColors.turquoise),
          ),
        ),
      ],
    );
  }
}

/// Affiche les jeux du compte Steam connecté et retourne le jeu choisi.
Future<SteamOwnedGame?> showSteamAccountGamesDialog(BuildContext context) {
  return showDialog<SteamOwnedGame>(
    context: context,
    builder: (_) => const _SteamAccountGamesDialog(),
  );
}

class _SteamAccountGamesDialog extends StatefulWidget {
  const _SteamAccountGamesDialog();

  @override
  State<_SteamAccountGamesDialog> createState() =>
      _SteamAccountGamesDialogState();
}

class _SteamAccountGamesDialogState extends State<_SteamAccountGamesDialog> {
  final _filter = TextEditingController();
  List<SteamOwnedGame>? _games;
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
    final games = await SteamAccountHelper.ownedGames();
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
    final all = _games ?? const <SteamOwnedGame>[];
    final visible = query.isEmpty
        ? all
        : all.where((g) => g.name.toLowerCase().contains(query)).toList();
    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(
        l.steamAccountGamesTitle,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
      ),
      content: SizedBox(
        width: 540,
        height: 460,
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
                      child: CircularProgressIndicator(color: YalinColors.turquoise),
                    )
                  : _failed
                      ? Center(
                          child: Text(
                            l.steamAccountConnectFailed,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: YalinColors.danger, fontSize: 12.5),
                          ),
                        )
                      : all.isEmpty
                          ? Center(
                              child: Text(
                                l.steamAccountGamesEmpty,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: YalinColors.textSecondary),
                              ),
                            )
                          : ListView.builder(
                              itemCount: visible.length,
                              itemBuilder: (context, index) {
                                final g = visible[index];
                                return ListTile(
                                  dense: true,
                                  leading: Icon(
                                    Icons.sports_esports_outlined,
                                    color: YalinColors.turquoise,
                                  ),
                                  title: Text(
                                    g.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(color: YalinColors.textPrimary),
                                  ),
                                  subtitle: g.playtimeForever > 0
                                      ? Text(
                                          '${(g.playtimeForever / 60).round()} h',
                                          style: TextStyle(
                                            color: YalinColors.textSecondary,
                                            fontSize: 11,
                                          ),
                                        )
                                      : null,
                                  trailing: Icon(
                                    Icons.add_circle_outline,
                                    size: 18,
                                    color: YalinColors.textSecondary,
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
