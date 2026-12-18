part of 'main.dart';

// ---------------------------------------------------------------------------
// Jeux Steam et Epic automatiques : ajoute à la bibliothèque les jeux déjà
// installés sur la machine, sans intervention manuelle. Chaque magasin
// s'active séparément dans Paramètres (steam_auto / epic_auto). Les entrées
// créées ainsi portent auto_store = 'steam' ou 'epic' et sont retirées
// quand le jeu n'est plus installé ; les entrées ajoutées à la main ne
// sont jamais modifiées.
// ---------------------------------------------------------------------------

class AutoStoreResult {
  final int added;
  final int removed;
  const AutoStoreResult({this.added = 0, this.removed = 0});
}

class AutoStoreSync {
  static bool _running = false;

  /// Nombre maximal de bannières téléchargées par synchronisation (pour ne
  /// pas ralentir le démarrage).
  static const int maxBannersPerSync = 12;

  static String steamEntryPath(String appId) => 'steam:$appId';

  static String epicEntryPath(String appName) => 'epic:$appName';

  static String steamKeywords(String name, String appId) =>
      'Jeux steam $name $appId';

  static String epicKeywords(String title, String appName) =>
      'Jeux epic $title $appName';

  /// Synchronise les jeux installés des magasins activés.
  static Future<AutoStoreResult> sync() async {
    if (_running) return const AutoStoreResult();
    _running = true;
    var added = 0;
    var removed = 0;
    try {
      final db = AppDatabase.instance;
      final autoBanner = (await db.getSetting('auto_banner')) != 'false';
      var bannersLeft = maxBannersPerSync;

      Future<String?> bannerFor(String name) async {
        if (!autoBanner || bannersLeft <= 0) return null;
        bannersLeft--;
        try {
          return await BannerHelper.fromSteam(name);
        } catch (_) {
          return null;
        }
      }

      // --- Steam ---
      try {
        if (await db.getSetting('steam_auto') == 'true' &&
            await SteamHelper.isPresent()) {
          final games = await SteamHelper.installedGames();
          final keep = <String>{};
          for (final game in games) {
            final path = steamEntryPath(game.appId);
            keep.add(path);
            try {
              final existing = await db.getCategorization(path);
              if (existing != null) continue;
              final exec = await SteamHelper.launchCommand(game.appId);
              final banner = await bannerFor(game.name);
              if (await db.insertAutoEntryIfMissing(
                path: path,
                name: game.name,
                exec: exec,
                comment: 'Jeux',
                keywords: steamKeywords(game.name, game.appId),
                extension: 'steam',
                category: 'Jeux',
                subcategory: '',
                handler: 'steam',
                bannerPath: banner,
                autoStore: 'steam',
              )) {
                added++;
              }
            } catch (_) {}
          }
          removed += await db.removeMissingAutoEntries('steam', keep);
        }
      } catch (_) {}

      // --- Epic ---
      try {
        if (await db.getSetting('epic_auto') == 'true') {
          final legendaryPresent = await File(EpicHelper.binaryPath).exists();
          final manifestsPresent =
              await EpicHelper.launcherManifestsPresent();
          if (legendaryPresent || manifestsPresent) {
            final byApp = <String, EpicInstalledGame>{};
            var fromLegendary = <String>{};
            if (legendaryPresent) {
              final installed = await EpicHelper.installedGames();
              for (final g in installed) {
                byApp[g.appName] = g;
                fromLegendary.add(g.appName);
              }
            }
            if (manifestsPresent) {
              final installed = await EpicHelper.installedGamesFromLauncher();
              for (final g in installed) {
                byApp.putIfAbsent(g.appName, () => g);
              }
            }
            final keep = <String>{};
            for (final g in byApp.values) {
              final path = epicEntryPath(g.appName);
              keep.add(path);
              try {
                final existing = await db.getCategorization(path);
                if (existing != null) continue;
                final exec = fromLegendary.contains(g.appName)
                    ? EpicHelper.launchCommand(g)
                    : EpicHelper.launcherLaunchCommand(g.appName);
                final banner = await bannerFor(g.title);
                if (await db.insertAutoEntryIfMissing(
                  path: path,
                  name: g.title,
                  exec: exec,
                  comment: 'Jeux',
                  keywords: epicKeywords(g.title, g.appName),
                  extension: 'epic',
                  category: 'Jeux',
                  subcategory: '',
                  handler: 'epic',
                  bannerPath: banner,
                  autoStore: 'epic',
                )) {
                  added++;
                }
              } catch (_) {}
            }
            removed += await db.removeMissingAutoEntries('epic', keep);
          }
        }
      } catch (_) {}

      return AutoStoreResult(added: added, removed: removed);
    } finally {
      _running = false;
    }
  }
}
