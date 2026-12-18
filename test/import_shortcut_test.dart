import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:yalin/main.dart';

void main() {
  group('ImportHelper.readManifest', () {
    test('lit un manifeste du bon type', () async {
      final dir = await Directory.systemTemp.createTemp('yalin_import_');
      try {
        await File(p.join(dir.path, 'manifest.json')).writeAsString(
          jsonEncode({'type': 'yalin-applications', 'format': 1, 'entries': []}),
        );
        final m = await ImportHelper.readManifest(
          dir.path,
          ImportHelper.appsManifestType,
        );
        expect(m, isNotNull);
        expect(m!['type'], 'yalin-applications');
        final wrong = await ImportHelper.readManifest(
          dir.path,
          ImportHelper.configManifestType,
        );
        expect(wrong, isNull);
      } finally {
        await dir.delete(recursive: true);
      }
    });

    test('retourne null sans manifeste ou JSON invalide', () async {
      final dir = await Directory.systemTemp.createTemp('yalin_import_');
      try {
        expect(
          await ImportHelper.readManifest(
            dir.path,
            ImportHelper.appsManifestType,
          ),
          isNull,
        );
        await File(p.join(dir.path, 'manifest.json')).writeAsString('{oops');
        expect(
          await ImportHelper.readManifest(
            dir.path,
            ImportHelper.appsManifestType,
          ),
          isNull,
        );
      } finally {
        await dir.delete(recursive: true);
      }
    });
  });

  group('ImportHelper helpers', () {
    test('safeEntryName nettoie le nom', () {
      expect(ImportHelper.safeEntryName('Super Jeu !'), 'super_jeu');
      expect(ImportHelper.safeEntryName('   '), 'app');
      expect(ImportHelper.safeEntryName('..'), 'app');
      expect(ImportHelper.safeEntryName('a/b'), 'a_b');
    });

    test('rewriteExecPath remplace l\'ancien chemin', () {
      expect(
        ImportHelper.rewriteExecPath(
          "env WINEPREFIX='/old/prefix' wine '/old/prefix/game.exe'",
          '/old/prefix',
          '/new/prefix',
        ),
        "env WINEPREFIX='/new/prefix' wine '/new/prefix/game.exe'",
      );
      expect(ImportHelper.rewriteExecPath('wine game.exe', '', '/new'), 'wine game.exe');
    });
  });

  group('GlobalShortcutHelper', () {
    test('displayLabel', () {
      expect(GlobalShortcutHelper.displayLabel('<Super>y'), 'Super + Y');
      expect(GlobalShortcutHelper.displayLabel('<Ctrl><Alt>y'), 'Ctrl + Alt + Y');
      expect(GlobalShortcutHelper.displayLabel('<Super>space'), 'Super + Space');
    });

    test('buildListValue et parseListValue', () {
      expect(GlobalShortcutHelper.buildListValue([]), '@as []');
      expect(
        GlobalShortcutHelper.buildListValue(['/a/', '/b/']),
        "['/a/', '/b/']",
      );
      expect(
        GlobalShortcutHelper.parseListValue("['/a/', '/b/', '/a/']"),
        ['/a/', '/b/'],
      );
      expect(GlobalShortcutHelper.parseListValue('@as []'), isEmpty);
      expect(
        GlobalShortcutHelper.parseListValue(
          GlobalShortcutHelper.buildListValue([
            GlobalShortcutHelper.path,
            '/x/',
          ]),
        ),
        [GlobalShortcutHelper.path, '/x/'],
      );
    });
  });
}
