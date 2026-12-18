import 'package:flutter_test/flutter_test.dart';
import 'package:yalin/main.dart';

void main() {
  group('InstallerHelper.safeName', () {
    test('remplace les caractères spéciaux par des tirets bas', () {
      expect(
        InstallerHelper.safeName('Mon Programme (v2)!'),
        'Mon_Programme__v2__',
      );
    });

    test('retombe sur "programme" quand le nom est vide', () {
      expect(InstallerHelper.safeName(''), 'programme');
    });
  });

  group('InstallerHelper.looksLikeInstaller', () {
    test('reconnaît setup et install', () {
      expect(InstallerHelper.looksLikeInstaller('setup.exe'), isTrue);
      expect(InstallerHelper.looksLikeInstaller('MonInstall.exe'), isTrue);
    });

    test('ignore uninstall et un programme ordinaire', () {
      expect(InstallerHelper.looksLikeInstaller('uninstall.exe'), isFalse);
      expect(InstallerHelper.looksLikeInstaller('jeu.exe'), isFalse);
    });
  });

  group('InstallerHelper.candidates', () {
    test('garde les nouveaux exe hors programmes Wine et utilitaires', () {
      const prefix = '/tmp/prefix';
      const root = '/tmp/prefix/drive_c';
      final before = <String>{'$root/Program Files/Old/game.exe'};
      final after = <String>{
        '$root/Program Files/Old/game.exe',
        '$root/Program Files/NewApp/NewApp.exe',
        '$root/Program Files/NewApp/unins000.exe',
        '$root/Program Files/Internet Explorer/iexplore.exe',
        '$root/Program Files/NewApp/sub/helper.exe',
      };

      expect(InstallerHelper.candidates(before, after, prefix), [
        '$root/Program Files/NewApp/NewApp.exe',
      ]);
    });
  });
}
