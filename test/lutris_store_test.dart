import 'package:flutter_test/flutter_test.dart';
import 'package:yalin/main.dart';

void main() {
  group('lutrisStoreLabel', () {
    test('reconnaît les magasins principaux', () {
      expect(lutrisStoreLabel('steam'), 'Steam');
      expect(lutrisStoreLabel('gog'), 'GOG');
      expect(lutrisStoreLabel('epicgames'), 'Epic Games');
      expect(lutrisStoreLabel('ea'), 'EA');
      expect(lutrisStoreLabel('origin'), 'EA');
      expect(lutrisStoreLabel('humble'), 'Humble Bundle');
      expect(lutrisStoreLabel('ubisoft'), 'Ubisoft');
      expect(lutrisStoreLabel('battlenet'), 'Battle.net');
    });

    test('ignore les services sans magasin', () {
      expect(lutrisStoreLabel('igdb'), isNull);
      expect(lutrisStoreLabel(''), isNull);
    });
  });

  group('lutrisInstallerStore', () {
    test('déduit le magasin depuis la version, le slug ou le runner', () {
      expect(lutrisInstallerStore('GOG', 'cyberpunk-2077-gog', 'wine'), 'GOG');
      expect(lutrisInstallerStore('Galaxy', 'cyberpunk-2077-galaxy', 'wine'), 'GOG');
      expect(lutrisInstallerStore('Steam', 'cyberpunk-2077-steam', 'steam'), 'Steam');
      expect(lutrisInstallerStore('Proton', 'grand-theft-auto-v-proton', 'steam'), 'Steam');
      expect(
        lutrisInstallerStore('Epic Games Launcher', 'fortnite-epic-games-launcher', 'wine'),
        'Epic Games',
      );
      expect(lutrisInstallerStore('EA App', 'battlefield-1-ea-app', 'wine'), 'EA');
      expect(lutrisInstallerStore('Retail', 'the-witcher-3-wild-hunt-retail', 'wine'), 'Retail');
    });
  });

  test('LutrisGame.execSlug préfère l’installateur choisi', () {
    const game = LutrisGame('Cyberpunk 2077', 'cyberpunk-2077');
    expect(game.execSlug, 'cyberpunk-2077');
    const chosen = LutrisGame(
      'Cyberpunk 2077',
      'cyberpunk-2077',
      installerSlug: 'cyberpunk-2077-gog',
      store: 'GOG',
    );
    expect(chosen.execSlug, 'cyberpunk-2077-gog');
  });
}
