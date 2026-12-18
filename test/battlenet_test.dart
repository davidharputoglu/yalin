import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:yalin/main.dart';

void main() {
  group('BattleNetHelper', () {
    test('trouve Battle.net.exe dans le préfixe Wine', () async {
      final tmp = await Directory.systemTemp.createTemp('yalin_battlenet_');
      addTearDown(() async {
        try {
          await tmp.delete(recursive: true);
        } catch (_) {}
      });

      final exe = p.join(
        tmp.path,
        'drive_c',
        'Program Files (x86)',
        'Battle.net',
        'Battle.net.exe',
      );
      await File(exe).parent.create(recursive: true);
      await File(exe).writeAsString('');

      expect(await BattleNetHelper.findLauncherExe(tmp.path), exe);
    });

    test('retourne null si le lanceur est absent', () async {
      final tmp = await Directory.systemTemp.createTemp('yalin_battlenet_');
      addTearDown(() async {
        try {
          await tmp.delete(recursive: true);
        } catch (_) {}
      });
      expect(await BattleNetHelper.findLauncherExe(tmp.path), isNull);
    });
  });
}
