import 'package:flutter_test/flutter_test.dart';
import 'package:yalin/main.dart';

void main() {
  group('itchGameFromOwnedKey', () {
    test('extrait le jeu et la clé de téléchargement', () {
      final game = itchGameFromOwnedKey({
        'id': 35859665,
        'game_id': 341190,
        'game': {
          'id': 341190,
          'title': 'Pikuniku',
          'url': 'https://devolverdigital.itch.io/pikuniku',
          'cover_url': 'https://img.itch.zone/cover.jpg',
          'traits': ['p_windows', 'p_linux'],
        },
      });
      expect(game, isNotNull);
      expect(game!.id, 341190);
      expect(game.downloadKeyId, 35859665);
      expect(game.title, 'Pikuniku');
      expect(game.hasLinux, isTrue);
      expect(game.hasWindows, isTrue);
      expect(game.hasMac, isFalse);
    });

    test('ignore une entrée sans jeu ou sans titre', () {
      expect(itchGameFromOwnedKey({'id': 1, 'game_id': 2}), isNull);
      expect(
        itchGameFromOwnedKey({
          'id': 1,
          'game_id': 2,
          'game': {'id': 2, 'title': ''},
        }),
        isNull,
      );
    });
  });

  group('itchUploadFromJson', () {
    test('déduit les plateformes depuis traits et platforms', () {
      final upload = itchUploadFromJson({
        'id': 4976926,
        'filename': 'game-linux.zip',
        'display_name': 'Game for Linux',
        'size': 712633,
        'type': 'default',
        'traits': ['p_linux'],
        'platforms': {'windows': 'amd64'},
      });
      expect(upload, isNotNull);
      expect(upload!.id, 4976926);
      expect(upload.filename, 'game-linux.zip');
      expect(upload.displayName, 'Game for Linux');
      expect(upload.platforms, containsAll(['linux', 'windows']));
      expect(upload.demo, isFalse);
    });

    test('marque les démos et les précommandes', () {
      final upload = itchUploadFromJson({
        'id': 1,
        'filename': 'demo.zip',
        'traits': ['demo', 'preorder'],
      });
      expect(upload, isNotNull);
      expect(upload!.demo, isTrue);
      expect(upload.preorder, isTrue);
    });
  });

  test('itchPlatformLabel traduit les plateformes', () {
    expect(itchPlatformLabel('linux'), 'Linux');
    expect(itchPlatformLabel('windows'), 'Windows');
    expect(itchPlatformLabel('osx'), 'macOS');
    expect(itchPlatformLabel('web'), 'Web');
  });
}
