import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:yalin/main.dart';

void main() {
  group('SteamHelper', () {
    test('lit les bibliothèques dans libraryfolders.vdf', () {
      const vdf = '''
"libraryfolders"
{
\t"0"
\t{
\t\t"path"\t\t"/home/test/.local/share/Steam"
\t}
\t"1"
\t{
\t\t"path"\t\t"/mnt/games/SteamLibrary"
\t}
}
''';
      expect(SteamHelper.parseLibraryFolders(vdf), [
        '/home/test/.local/share/Steam',
        '/mnt/games/SteamLibrary',
      ]);
    });

    test('lit un manifeste et ignore les outils Steam', () {
      const acf = '''
"AppState"
{
\t"appid"\t\t"12345"
\t"name"\t\t"My Game"
\t"installdir"\t\t"MyGame"
}
''';
      final game = SteamHelper.parseManifest(acf);
      expect(game, isNotNull);
      expect(game!.appId, '12345');
      expect(game.name, 'My Game');
      expect(game.installDir, 'MyGame');

      const proton = '''
"AppState"
{
\t"appid"\t\t"999"
\t"name"\t\t"Proton 9.0"
\t"installdir"\t\t"Proton 9.0"
}
''';
      expect(SteamHelper.parseManifest(proton), isNull);

      const steamworks = '''
"AppState"
{
\t"appid"\t\t"228980"
\t"name"\t\t"Steamworks Common Redistributables"
\t"installdir"\t\t"Steamworks Shared"
}
''';
      expect(SteamHelper.parseManifest(steamworks), isNull);
    });

    test('trouve les jeux installés dans une bibliothèque', () async {
      final tmp = await Directory.systemTemp.createTemp('yalin_steam_');
      addTearDown(() async {
        try {
          await tmp.delete(recursive: true);
        } catch (_) {}
      });

      final steamapps = Directory(p.join(tmp.path, 'steamapps'));
      await Directory(p.join(steamapps.path, 'common', 'MyGame'))
          .create(recursive: true);
      await File(p.join(steamapps.path, 'appmanifest_12345.acf'))
          .writeAsString('"AppState" { "appid" "12345" "name" "My Game" '
              '"installdir" "MyGame" }');
      // Manifeste dont le dossier n'existe plus : ignoré.
      await File(p.join(steamapps.path, 'appmanifest_54321.acf'))
          .writeAsString('"AppState" { "appid" "54321" "name" "Missing" '
              '"installdir" "Missing" }');

      final games = await SteamHelper.gamesInLibrary(tmp.path);
      expect(games.map((g) => g.appId), ['12345']);
    });
  });
}
