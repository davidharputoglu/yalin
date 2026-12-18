import 'package:flutter_test/flutter_test.dart';
import 'package:yalin/main.dart';

void main() {
  group('SteamHelper StateFlags', () {
    const base = '"AppState" { "appid" "123" "name" "Game" '
        '"installdir" "Game" ';

    test('StateFlags 6 = mise à jour requise', () {
      final game = SteamHelper.parseManifest('$base"StateFlags" "6" }');
      expect(game, isNotNull);
      expect(game!.stateFlags, 6);
      expect(game.updateRequired, isTrue);
    });

    test('StateFlags 4 = installé et à jour', () {
      final game = SteamHelper.parseManifest('$base"StateFlags" "4" }');
      expect(game, isNotNull);
      expect(game!.stateFlags, 4);
      expect(game.updateRequired, isFalse);
    });

    test('sans StateFlags : pas de mise à jour signalée', () {
      final game = SteamHelper.parseManifest('$base}');
      expect(game, isNotNull);
      expect(game!.stateFlags, 0);
      expect(game.updateRequired, isFalse);
    });

    test('StateFlags non numérique toléré', () {
      final game = SteamHelper.parseManifest('$base"StateFlags" "abc" }');
      expect(game, isNotNull);
      expect(game!.updateRequired, isFalse);
    });
  });

  group('EpicHelper lanceur', () {
    test('commande de lancement via le protocole Epic', () {
      final cmd = EpicHelper.launcherLaunchCommand('MyApp');
      expect(cmd, contains('com.epicgames.launcher://apps/MyApp'));
      expect(cmd, contains('action=launch'));
    });
  });

  group('AutoStoreSync helpers', () {
    test('chemins et mots-clés', () {
      expect(AutoStoreSync.steamEntryPath('620'), 'steam:620');
      expect(AutoStoreSync.epicEntryPath('MyApp'), 'epic:MyApp');
      expect(AutoStoreSync.steamKeywords('Portal 2', '620'),
          'Jeux steam Portal 2 620');
      expect(AutoStoreSync.epicKeywords('Control', 'MyApp'),
          'Jeux epic Control MyApp');
    });
  });

  group('GameUpdateChecker', () {
    test('hasUpdate lit la valeur courante', () {
      GameUpdateChecker.updates.value = {'steam:123'};
      addTearDown(() => GameUpdateChecker.updates.value = <String>{});
      expect(GameUpdateChecker.hasUpdate('steam:123'), isTrue);
      expect(GameUpdateChecker.hasUpdate('steam:999'), isFalse);
      expect(GameUpdateChecker.hasUpdate(null), isFalse);
    });
  });
}
