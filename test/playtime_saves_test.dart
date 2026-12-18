import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:yalin/main.dart';

void main() {
  group('PlaytimeTracker', () {
    test('elapsedSeconds arrondit et ne descend jamais sous zéro', () {
      expect(PlaytimeTracker.elapsedSeconds(1000, 1000), 0);
      expect(PlaytimeTracker.elapsedSeconds(1000, 500), 0);
      expect(PlaytimeTracker.elapsedSeconds(1000, 61000), 60);
      expect(PlaytimeTracker.elapsedSeconds(0, 1500), 2);
    });

    test('isProcessAlive retrouve le processus courant', () async {
      expect(await PlaytimeTracker.isProcessAlive(pid), isTrue);
      expect(await PlaytimeTracker.isProcessAlive(0), isFalse);
      expect(await PlaytimeTracker.isProcessAlive(-5), isFalse);
    });
  });

  group('SaveHelper', () {
    late Directory tmp;
    late String oldRoot;

    setUp(() async {
      tmp = await Directory.systemTemp.createTemp('yalin_saves_test_');
      oldRoot = SaveHelper.rootOverride ?? '';
      SaveHelper.rootOverride = p.join(tmp.path, 'saves');
    });

    tearDown(() async {
      SaveHelper.rootOverride = oldRoot.isEmpty ? null : oldRoot;
      try {
        await tmp.delete(recursive: true);
      } catch (_) {}
    });

    test('safeName nettoie le nom du jeu', () {
      expect(SaveHelper.safeName('My Game: Deluxe / Edition'), 'My_Game__Deluxe___Edition');
      expect(SaveHelper.safeName('  '), 'game');
      expect(SaveHelper.safeName('..'), 'game');
    });

    test('prefixForEntry lit WINEPREFIX avec guillemets ou sans', () {
      final prefix = p.join(tmp.path, 'prefix');
      Directory(prefix).createSync(recursive: true);
      final e1 = AppEntry(
        name: 'Jeu',
        exec: "env WINEPREFIX='$prefix' wine \"C:\\game.exe\"",
      );
      expect(SaveHelper.prefixForEntry(e1), prefix);
      final e2 = AppEntry(
        name: 'Jeu',
        exec: 'env WINEPREFIX="$prefix" wine game.exe',
      );
      expect(SaveHelper.prefixForEntry(e2), prefix);
      final e3 = AppEntry(
        name: 'Jeu',
        exec: 'env WINEPREFIX=$prefix wine game.exe',
      );
      expect(SaveHelper.prefixForEntry(e3), prefix);
      const e4 = AppEntry(name: 'Jeu', exec: 'wine game.exe');
      expect(SaveHelper.prefixForEntry(e4), isNull);
    });

    test('détecte les dossiers, sauvegarde puis restaure', () async {
      final prefix = p.join(tmp.path, 'prefix');
      final saveDir = p.join(
        prefix,
        'drive_c',
        'users',
        'steamuser',
        'Documents',
        'My Games',
        'Test Game',
      );
      await Directory(saveDir).create(recursive: true);
      await File(p.join(saveDir, 'slot1.sav')).writeAsString('original');
      final roamingDir = p.join(
        prefix,
        'drive_c',
        'users',
        'steamuser',
        'AppData',
        'Roaming',
        'TestGame',
      );
      await Directory(roamingDir).create(recursive: true);
      await File(p.join(roamingDir, 'config.ini')).writeAsString('v1');

      final candidates = await SaveHelper.candidateDirs(prefix);
      expect(candidates, contains(saveDir));
      expect(candidates, contains(roamingDir));

      final entry = AppEntry(
        name: 'Test Game',
        exec: "env WINEPREFIX='$prefix' wine game.exe",
      );
      expect(await SaveHelper.backup(entry, [saveDir]), isTrue);
      final backups = await SaveHelper.backupsForEntry(entry);
      expect(backups, hasLength(1));

      // Le jeu modifie puis perd ses fichiers.
      await File(p.join(saveDir, 'slot1.sav')).writeAsString('modifié');
      await File(p.join(saveDir, 'extra.sav')).writeAsString('nouveau');

      expect(await SaveHelper.restore(entry, backups.first), isTrue);
      expect(
        await File(p.join(saveDir, 'slot1.sav')).readAsString(),
        'original',
      );
      expect(await File(p.join(saveDir, 'extra.sav')).exists(), isFalse);
      // Un dossier non sauvegardé n'est pas touché.
      expect(
        await File(p.join(roamingDir, 'config.ini')).readAsString(),
        'v1',
      );

      await SaveHelper.deleteBackup(backups.first);
      expect(await SaveHelper.backupsForEntry(entry), isEmpty);
    });

    test('refuse un dossier hors du préfixe', () async {
      final prefix = p.join(tmp.path, 'prefix');
      await Directory(prefix).create(recursive: true);
      final outside = p.join(tmp.path, 'outside');
      await Directory(outside).create(recursive: true);
      await File(p.join(outside, 'x.sav')).writeAsString('x');
      final entry = AppEntry(
        name: 'Jeu',
        exec: "env WINEPREFIX='$prefix' wine game.exe",
      );
      expect(await SaveHelper.backup(entry, [outside]), isFalse);
    });
  });
}
