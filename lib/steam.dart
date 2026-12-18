part of 'main.dart';

// ---------------------------------------------------------------------------
// Intégration Steam : détecte les jeux déjà installés dans les dossiers
// Steam (natif ou Flatpak, plusieurs bibliothèques) et les lance avec
// `steam -applaunch` ou le lien steam://rungameid. Aucun compte ni
// téléchargement n'est nécessaire : Steam doit déjà être installé.
// ---------------------------------------------------------------------------

class SteamGame {
  final String appId;
  final String name;
  final String installDir;
  /// StateFlags du manifeste Steam (4 = installé, 6 = mise à jour requise).
  final int stateFlags;
  /// true si Steam signale une mise à jour à télécharger pour ce jeu.
  final bool updateRequired;
  const SteamGame({
    required this.appId,
    required this.name,
    required this.installDir,
    this.stateFlags = 0,
    this.updateRequired = false,
  });
}

class SteamHelper {
  static String get _home => Platform.environment['HOME'] ?? '';

  static const Set<String> _skipAppIds = {'228980'};

  static List<String> get roots => [
        p.join(_home, '.steam', 'steam'),
        p.join(_home, '.steam', 'root'),
        p.join(_home, '.local', 'share', 'Steam'),
        p.join(
          _home,
          '.var',
          'app',
          'com.valvesoftware.Steam',
          '.local',
          'share',
          'Steam',
        ),
      ];

  /// Chemins des bibliothèques déclarés dans libraryfolders.vdf.
  static List<String> parseLibraryFolders(String vdf) {
    final out = <String>[];
    for (final m in RegExp(r'"path"\s+"([^"]+)"').allMatches(vdf)) {
      final path = m.group(1)!.replaceAll(r'\\', '/');
      if (path.isNotEmpty && !out.contains(path)) out.add(path);
    }
    return out;
  }

  /// Lit un fichier appmanifest_*.acf. Retourne null si ce n'est pas un jeu
  /// utilisable (outil Steam, Proton, entrée sans nom...).
  static SteamGame? parseManifest(String content) {
    final fields = <String, String>{};
    for (final m
        in RegExp(r'"([^"\r\n]+)"\s+"([^"\r\n]*)"').allMatches(content)) {
      fields[m.group(1)!] = m.group(2)!;
    }
    final appId = (fields['appid'] ?? '').trim();
    final name = (fields['name'] ?? '').trim();
    final installDir = (fields['installdir'] ?? '').trim();
    if (appId.isEmpty || name.isEmpty || !RegExp(r'^\d+$').hasMatch(appId)) {
      return null;
    }
    if (_skipAppIds.contains(appId)) return null;
    final lower = installDir.toLowerCase();
    if (lower.isEmpty ||
        lower == 'proton' ||
        lower.startsWith('proton ') ||
        lower.contains('steamworks shared') ||
        lower.contains('steam linux runtime')) {
      return null;
    }
    final stateFlags = int.tryParse((fields['StateFlags'] ?? '').trim()) ?? 0;
    // Bit 2 (valeur 2) : Steam a marqué le jeu « mise à jour requise ».
    final updateRequired = (stateFlags & 2) != 0;
    return SteamGame(
      appId: appId,
      name: name,
      installDir: installDir,
      stateFlags: stateFlags,
      updateRequired: updateRequired,
    );
  }

  /// Jeux installés indexés par identifiant Steam.
  static Future<Map<String, SteamGame>> installedById() async {
    final games = await installedGames();
    return {for (final g in games) g.appId: g};
  }

  /// Jeux installés dans une bibliothèque Steam ([libraryPath]/steamapps).
  static Future<List<SteamGame>> gamesInLibrary(String libraryPath) async {
    final steamapps = Directory(p.join(libraryPath, 'steamapps'));
    if (!await steamapps.exists()) return const [];
    final games = <SteamGame>[];
    try {
      await for (final e in steamapps.list(followLinks: false)) {
        if (e is! File) continue;
        final base = p.basename(e.path);
        if (!base.startsWith('appmanifest_') || !base.endsWith('.acf')) {
          continue;
        }
        try {
          final game = parseManifest(await e.readAsString());
          if (game == null) continue;
          final dir = Directory(
            p.join(steamapps.path, 'common', game.installDir),
          );
          if (!await dir.exists()) continue;
          games.add(game);
        } catch (_) {}
      }
    } catch (_) {}
    return games;
  }

  /// Tous les jeux Steam installés, toutes bibliothèques confondues.
  static Future<List<SteamGame>> installedGames() async {
    final libraries = <String>[];
    for (final root in roots) {
      try {
        if (await Directory(root).exists() && !libraries.contains(root)) {
          libraries.add(root);
        }
        final vdf = File(p.join(root, 'steamapps', 'libraryfolders.vdf'));
        if (await vdf.exists()) {
          for (final path in parseLibraryFolders(await vdf.readAsString())) {
            if (!libraries.contains(path)) libraries.add(path);
          }
        }
      } catch (_) {}
    }

    final seen = <String>{};
    final games = <SteamGame>[];
    for (final library in libraries) {
      for (final game in await gamesInLibrary(library)) {
        if (seen.add(game.appId)) games.add(game);
      }
    }
    games.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
    return games;
  }

  /// Un dossier Steam (ou au moins steamapps) est présent sur cette machine.
  static Future<bool> isPresent() async {
    for (final root in roots) {
      try {
        if (await Directory(p.join(root, 'steamapps')).exists()) return true;
        final vdf = File(p.join(root, 'steamapps', 'libraryfolders.vdf'));
        if (await vdf.exists()) return true;
      } catch (_) {}
    }
    return false;
  }

  /// Commande de lancement d'un jeu Steam.
  static Future<String> launchCommand(String appId) async {
    if (await SystemHelper.commandExists('steam')) {
      return 'steam -applaunch $appId';
    }
    return "xdg-open 'steam://rungameid/$appId'";
  }
}

Future<SteamGame?> showSteamGamesDialog(BuildContext context) {
  return showDialog<SteamGame>(
    context: context,
    builder: (_) => const _SteamGamesDialog(),
  );
}

class _SteamGamesDialog extends StatefulWidget {
  const _SteamGamesDialog();

  @override
  State<_SteamGamesDialog> createState() => _SteamGamesDialogState();
}

class _SteamGamesDialogState extends State<_SteamGamesDialog> {
  final TextEditingController _search = TextEditingController();
  bool _loading = true;
  List<SteamGame> _games = const [];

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
    final games = await SteamHelper.installedGames();
    if (!mounted) return;
    setState(() {
      _games = games;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final q = _search.text.trim().toLowerCase();
    final filtered = q.isEmpty
        ? _games
        : _games.where((g) => g.name.toLowerCase().contains(q)).toList();

    Widget body;
    if (_loading) {
      body = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: YalinColors.turquoise),
          const SizedBox(height: 14),
          Text(
            l.steamGamesLoading,
            style: TextStyle(
              color: YalinColors.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      );
    } else if (_games.isEmpty) {
      body = Text(
        l.steamGamesEmpty,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
      );
    } else {
      body = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _search,
            autofocus: true,
            style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
            onChanged: (_) => setState(() {}),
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
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 340,
            width: 460,
            child: filtered.isEmpty
                ? Center(
                    child: Text(
                      l.noResults,
                      style: TextStyle(
                        color: YalinColors.textSecondary,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final g = filtered[i];
                      return ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.sports_esports_outlined,
                          color: YalinColors.turquoise,
                          size: 20,
                        ),
                        title: Text(
                          g.name,
                          style: TextStyle(
                            color: YalinColors.textPrimary,
                            fontSize: 13,
                          ),
                        ),
                        subtitle: Text(
                          'Steam · ${g.appId}',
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
      title: Row(
        children: [
          Icon(Icons.gamepad_outlined, color: YalinColors.turquoise),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l.steamGamesTitle,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
            ),
          ),
        ],
      ),
      content: SizedBox(width: 460, child: body),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
      ],
    );
  }
}
