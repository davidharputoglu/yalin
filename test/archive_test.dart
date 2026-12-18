import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:yalin/main.dart';

void main() {
  group('ArchiveHelper', () {
    test('reconnaît les formats d\'archive', () {
      expect(ArchiveHelper.isArchive('/tmp/game.zip'), isTrue);
      expect(ArchiveHelper.isArchive('/tmp/game.7z'), isTrue);
      expect(ArchiveHelper.isArchive('/tmp/game.rar'), isTrue);
      expect(ArchiveHelper.isArchive('/tmp/game.tar.gz'), isTrue);
      expect(ArchiveHelper.isArchive('/tmp/game.tgz'), isTrue);
      expect(ArchiveHelper.isArchive('/tmp/game.tar.xz'), isTrue);
      expect(ArchiveHelper.isArchive('/tmp/game.exe'), isFalse);
      expect(ArchiveHelper.isArchive('/tmp/game.sh'), isFalse);
    });

    test('nom de base sans extension d\'archive', () {
      expect(ArchiveHelper.baseName('/tmp/My Game.zip'), 'My Game');
      expect(ArchiveHelper.baseName('/tmp/My Game.tar.gz'), 'My Game');
      expect(ArchiveHelper.baseName('/tmp/My Game.7z'), 'My Game');
      expect(ArchiveHelper.baseName('/tmp/My Game.tgz'), 'My Game');
    });

    test('dossier par défaut dans les données de Yalın', () {
      final dir = ArchiveHelper.defaultInstallDir('/tmp/Mon Jeu.zip');
      expect(dir, endsWith('/.local/share/yalin/games/Mon_Jeu'));
    });

    test('détecte les programmes dans une archive décompressée', () async {
      final tmp = await Directory.systemTemp.createTemp('yalin_archive_');
      try {
        Future<void> writeFile(String rel, List<int> bytes) async {
          final f = File(p.join(tmp.path, rel));
          await f.parent.create(recursive: true);
          await f.writeAsBytes(bytes);
        }

        const elf = [0x7F, 0x45, 0x4C, 0x46, 2, 1, 1, 0];
        await writeFile('Game/run.sh', '#!/bin/sh\n'.codeUnits);
        await writeFile('Game/helper.exe', [0x4D, 0x5A]);
        await writeFile('Game/unins000.exe', [0x4D, 0x5A]);
        await writeFile('Game/Game.x86_64', elf);
        await writeFile('Game/readme.txt', 'hello'.codeUnits);
        await writeFile('Game/lib/libfoo.so', elf);
        await writeFile('__MACOSX/._Game', [0]);

        final found = await ArchiveHelper.findCandidates(tmp.path);
        final rel = found.map((c) => p.relative(c.path, from: tmp.path)).toList();
        expect(rel, contains('Game/run.sh'));
        expect(rel, contains('Game/helper.exe'));
        expect(rel, contains('Game/Game.x86_64'));
        expect(rel, isNot(contains('Game/unins000.exe')));
        expect(rel, isNot(contains('Game/readme.txt')));
        expect(rel, isNot(contains('Game/lib/libfoo.so')));
        expect(rel, isNot(contains('__MACOSX/._Game')));
      } finally {
        try {
          await tmp.delete(recursive: true);
        } catch (_) {}
      }
    });
  });
}
