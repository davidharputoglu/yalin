import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:yalin/main.dart';

void main() {
  group('BannerHelper.imagesNear', () {
    late Directory tmp;

    setUp(() async {
      tmp = await Directory.systemTemp.createTemp('yalin_banner_nearby_');
    });

    tearDown(() async {
      try {
        await tmp.delete(recursive: true);
      } catch (_) {}
    });

    Future<void> writeFile(String rel, int size) async {
      final f = File(p.join(tmp.path, rel));
      await f.parent.create(recursive: true);
      await f.writeAsBytes(List<int>.filled(size, 0));
    }

    test('trouve les images du dossier et préfère cover/banner/logo', () async {
      await writeFile('game.sh', 10);
      await writeFile('shot.png', 500);
      await writeFile('cover.jpg', 300);
      await writeFile('logo.png', 100);
      await writeFile('sub/banner.png', 50);
      await writeFile('.hidden.png', 999);
      await writeFile('readme.txt', 10);

      final found = await BannerHelper.imagesNear(
        p.join(tmp.path, 'game.sh'),
      );
      final rel = found.map((f) => p.relative(f, from: tmp.path)).toList();

      expect(rel.first, p.join('sub', 'banner.png'));
      expect(rel, contains('cover.jpg'));
      expect(rel, contains('logo.png'));
      expect(rel, contains('shot.png'));
      expect(rel, isNot(contains('.hidden.png')));
      expect(rel, isNot(contains('readme.txt')));
    });

    test('retourne une liste vide si le dossier est vide', () async {
      final found = await BannerHelper.imagesNear(tmp.path);
      expect(found, isEmpty);
    });
  });
}
