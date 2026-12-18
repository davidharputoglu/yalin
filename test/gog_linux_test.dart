import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:yalin/main.dart';

void main() {
  group('GogHelper.downloadArgs', () {
    test('transmet la plateforme demandée à gogdl', () {
      final linux = GogHelper.downloadArgs('/tmp/gogdl', 42, '/tmp/games', 'linux');
      final i = linux.indexOf('--platform');
      expect(i, greaterThanOrEqualTo(0));
      expect(linux[i + 1], 'linux');
      expect(linux, contains('download'));
      expect(linux, contains('42'));

      final windows = GogHelper.downloadArgs('/tmp/gogdl', 42, '/tmp/games', 'windows');
      final j = windows.indexOf('--platform');
      expect(windows[j + 1], 'windows');
    });

    test('langue et DLC', () {
      final args = GogHelper.downloadArgs(
        '/tmp/gogdl',
        42,
        '/tmp/games',
        'windows',
        lang: 'fr-FR',
        includeDlcs: true,
      );
      expect(args[args.indexOf('--lang') + 1], 'fr-FR');
      expect(args, isNot(contains('--skip-dlcs')));

      final skip = GogHelper.downloadArgs('/tmp/gogdl', 42, '/tmp/games', 'windows');
      expect(skip[skip.indexOf('--lang') + 1], 'en-US');
      expect(skip, contains('--skip-dlcs'));
    });
  });

  group('GogHelper.localeForLanguage', () {
    test('convertit les codes GOG en locales gogdl', () {
      expect(GogHelper.localeForLanguage('fr'), 'fr-FR');
      expect(GogHelper.localeForLanguage('en'), 'en-US');
      expect(GogHelper.localeForLanguage('de'), 'de-DE');
      expect(GogHelper.localeForLanguage('pt'), 'pt-BR');
      expect(GogHelper.localeForLanguage('fr-FR'), 'fr-FR');
    });
  });

  group('GogHelper.findLinuxExecutables', () {
    late Directory tmp;

    setUp(() async {
      tmp = await Directory.systemTemp.createTemp('yalin_gog_linux_');
    });

    tearDown(() async {
      try {
        await tmp.delete(recursive: true);
      } catch (_) {}
    });

    Future<void> writeFile(String rel, List<int> bytes) async {
      final f = File(p.join(tmp.path, rel));
      await f.parent.create(recursive: true);
      await f.writeAsBytes(bytes);
    }

    test('garde les ELF et ignore les .sh et les bibliothèques', () async {
      const elf = [0x7F, 0x45, 0x4C, 0x46, 2, 1, 1, 0];
      await writeFile('Game/start.sh', '#!/bin/sh\n'.codeUnits);
      await writeFile('Game/game.sh', '#!/bin/sh\n'.codeUnits);
      await writeFile('Game/game.x86_64', elf);
      await writeFile('Game/Game', elf);
      await writeFile('Game/lib/libfoo.so', elf);
      await writeFile('Game/lib64/libbar.so.1', elf);
      await writeFile('Game/Game_Data/Plugins/libbaz.so', elf);
      await writeFile('Game/Game_Data/Plugins/libqux.so.2', elf);
      await writeFile('Game/Game_Data/Plugins/helper', elf);
      await writeFile('Game/readme.txt', 'hello'.codeUnits);
      await writeFile('Game/.gogdl-linux-manifest', '{}'.codeUnits);

      final found = await GogHelper.findLinuxExecutables(tmp.path);
      final rel = found.map((f) => p.relative(f, from: tmp.path)).toList();

      expect(rel, contains('Game/game.x86_64'));
      expect(rel, contains('Game/Game'));
      expect(rel, contains('Game/Game_Data/Plugins/helper'));
      expect(rel, isNot(contains('Game/start.sh')));
      expect(rel, isNot(contains('Game/game.sh')));
      expect(rel, isNot(contains('Game/lib/libfoo.so')));
      expect(rel, isNot(contains('Game/lib64/libbar.so.1')));
      expect(rel, isNot(contains('Game/Game_Data/Plugins/libbaz.so')));
      expect(rel, isNot(contains('Game/Game_Data/Plugins/libqux.so.2')));
      expect(rel, isNot(contains('Game/readme.txt')));
    });

    test('ne se laisse pas piéger par un dossier lib dans le chemin racine', () async {
      final root = Directory(p.join(tmp.path, 'lib', 'games'));
      await root.create(recursive: true);
      final exe = File(p.join(root.path, 'Game', 'game.x86_64'));
      await exe.parent.create(recursive: true);
      await exe.writeAsBytes(const [0x7F, 0x45, 0x4C, 0x46]);

      final found = await GogHelper.findLinuxExecutables(root.path);
      expect(found, [exe.path]);
    });
  });
}
