import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:yalin/main.dart';

void main() {
  group('UninstallHelper', () {
    late Directory tmp;
    late String home;

    setUp(() async {
      tmp = await Directory.systemTemp.createTemp('yalin_uninstall_test_');
      home = tmp.path;
    });

    tearDown(() async {
      try {
        await tmp.delete(recursive: true);
      } catch (_) {}
    });

    Future<Directory> dir(String path) async {
      final d = Directory(path);
      await d.create(recursive: true);
      return d;
    }

    Future<File> file(String path, [String content = '']) async {
      await Directory(p.dirname(path)).create(recursive: true);
      final f = File(path);
      await f.writeAsString(content);
      return f;
    }

    test('protège les dossiers partagés et les racines Yalın', () {
      final data = p.join(home, '.local', 'share', 'yalin');
      expect(UninstallHelper.isSafeTarget(p.join(home, 'Downloads'), home), false);
      expect(UninstallHelper.isSafeTarget(p.join(home, 'Documents'), home), false);
      expect(UninstallHelper.isSafeTarget(p.join(home, '.wine'), home), false);
      expect(UninstallHelper.isSafeTarget(data, home), false);
      expect(UninstallHelper.isSafeTarget(p.join(data, 'prefixes'), home), false);
      expect(UninstallHelper.isSafeTarget('/etc', home), false);
      expect(
        UninstallHelper.isSafeTarget(
          p.join(data, 'prefixes', 'apps', 'MonJeu'),
          home,
        ),
        true,
      );
    });

    test('programme Windows dans un préfixe dédié', () async {
      final data = p.join(home, '.local', 'share', 'yalin');
      final prefix = p.join(data, 'prefixes', 'apps', 'MonApp');
      final exe = p.join(
        prefix,
        'drive_c',
        'Program Files',
        'MonApp',
        'app.exe',
      );
      await file(exe);
      final entry = AppEntry(
        name: 'MonApp',
        exec: "env WINEPREFIX='$prefix' wine '$exe'",
        path: exe,
        extension: 'exe',
        handler: 'wine',
      );
      final plan = await UninstallHelper.planFor(entry, homeDir: home);
      expect(plan.targets.map((t) => t.kind).toList(), ['prefix']);
      expect(plan.targets.first.path, p.normalize(prefix));
      final failed = await UninstallHelper.execute(plan, homeDir: home);
      expect(failed, isEmpty);
      expect(Directory(prefix).existsSync(), false);
      expect(
        await UninstallHelper.findRemaining(entry, plan, homeDir: home),
        isEmpty,
      );
    });

    test('jeu d\'archive dans le dossier géré par Yalın', () async {
      final data = p.join(home, '.local', 'share', 'yalin');
      final gameDir = p.join(data, 'games', 'MonJeu');
      final exe = p.join(gameDir, 'MonJeu.x86_64');
      await file(exe);
      await file(p.join(data, 'games', 'Autre', 'autre.bin'));
      final entry = AppEntry(
        name: 'MonJeu',
        exec: "'$exe'",
        path: exe,
        extension: 'bin',
        handler: 'native',
      );
      final plan = await UninstallHelper.planFor(entry, homeDir: home);
      expect(plan.targets.length, 1);
      expect(plan.targets.first.kind, 'game');
      expect(plan.targets.first.path, p.normalize(gameDir));
      await UninstallHelper.execute(plan, homeDir: home);
      expect(Directory(gameDir).existsSync(), false);
      expect(File(p.join(data, 'games', 'Autre', 'autre.bin')).existsSync(), true);
      expect(
        await UninstallHelper.findRemaining(entry, plan, homeDir: home),
        isEmpty,
      );
    });

    test('jeu GOG hors dossier par défaut : dossier du jeu et préfixe', () async {
      final data = p.join(home, '.local', 'share', 'yalin');
      final gameRoot = p.join(home, 'Games', 'MonJeuGog');
      final exe = p.join(gameRoot, 'bin', 'game.exe');
      await file(exe);
      await file(p.join(gameRoot, 'goggame-123.info'), '{}');
      final prefix = p.join(data, 'prefixes', 'gog-123');
      await dir(prefix);
      final entry = AppEntry(
        name: 'MonJeuGog',
        exec: "env WINEPREFIX='$prefix' wine '$exe'",
        path: exe,
        extension: 'exe',
        handler: 'wine',
        keywords: 'Jeux gog MonJeuGog 123',
      );
      final plan = await UninstallHelper.planFor(entry, homeDir: home);
      final paths = plan.targets.map((t) => t.path).toSet();
      expect(paths, {
        p.normalize(gameRoot),
        p.normalize(prefix),
      });
      final failed = await UninstallHelper.execute(plan, homeDir: home);
      expect(failed, isEmpty);
      expect(Directory(gameRoot).existsSync(), false);
      expect(Directory(prefix).existsSync(), false);
      expect(Directory(p.join(home, 'Games')).existsSync(), true);
    });

    test('script : fichier et dossier de travail, sans le dossier Téléchargements', () async {
      final data = p.join(home, '.local', 'share', 'yalin');
      final script = p.join(home, 'Downloads', 'outil.sh');
      await file(script, '#!/bin/sh\n');
      final work = p.join(data, 'scripts', 'outil');
      await file(p.join(work, 'sauvegarde.txt'));
      final entry = AppEntry(
        name: 'Outil',
        exec: "sh '$script'",
        path: script,
        extension: 'sh',
        handler: 'shell',
      );
      final plan = await UninstallHelper.planFor(entry, homeDir: home);
      final paths = plan.targets.map((t) => t.path).toSet();
      expect(paths, {p.normalize(script), p.normalize(work)});
      await UninstallHelper.execute(plan, homeDir: home);
      expect(File(script).existsSync(), false);
      expect(Directory(work).existsSync(), false);
      expect(Directory(p.join(home, 'Downloads')).existsSync(), true);
    });

    test('jeu Epic : dossier installé et préfixe dédié', () async {
      final data = p.join(home, '.local', 'share', 'yalin');
      final installDir = p.join(data, 'epic', 'games', 'MonJeuEpic');
      await file(p.join(installDir, 'Game.exe'));
      final prefix = p.join(data, 'prefixes', 'apps', 'epic-MonJeuEpic');
      await dir(prefix);
      await file(
        p.join(data, 'epic', 'config', 'installed.json'),
        jsonEncode([
          {'app_name': 'MonJeuEpic', 'install_path': installDir},
        ]),
      );
      final entry = AppEntry(
        name: 'Mon Jeu Epic',
        exec:
            "LEGENDARY_CONFIG_PATH='${p.join(data, 'epic', 'config')}' legendary launch MonJeuEpic --wine wine --wine-prefix '$prefix'",
        path: 'epic:MonJeuEpic',
        extension: 'epic',
        handler: 'epic',
        keywords: 'Jeux epic Mon Jeu Epic MonJeuEpic',
      );
      final plan = await UninstallHelper.planFor(entry, homeDir: home);
      final paths = plan.targets.map((t) => t.path).toSet();
      expect(paths, {p.normalize(installDir), p.normalize(prefix)});
      await UninstallHelper.execute(plan, homeDir: home);
      expect(Directory(installDir).existsSync(), false);
      expect(Directory(prefix).existsSync(), false);
      expect(
        await UninstallHelper.findRemaining(entry, plan, homeDir: home),
        isEmpty,
      );
    });

    test('signale un préfixe partagé restant (~/.wine)', () async {
      final prefix = p.join(home, '.wine');
      final exe = p.join(prefix, 'drive_c', 'Game', 'game.exe');
      await file(exe);
      final entry = AppEntry(
        name: 'Game',
        exec: "env WINEPREFIX='$prefix' wine '$exe'",
        path: exe,
        extension: 'exe',
        handler: 'wine',
      );
      final plan = await UninstallHelper.planFor(entry, homeDir: home);
      expect(plan.targets.any((t) => t.kind == 'prefix'), false);
      await UninstallHelper.execute(plan, homeDir: home);
      final remaining =
          await UninstallHelper.findRemaining(entry, plan, homeDir: home);
      expect(remaining.map((t) => t.path).toSet(), {p.normalize(prefix)});
      expect(remaining.first.kind, 'prefix');
    });

    test('supprime le raccourci .desktop créé par Yalın', () async {
      final launcher = p.join(
        home,
        '.local',
        'share',
        'applications',
        'yalin-monapp.desktop',
      );
      await file(
        launcher,
        "[Desktop Entry]\nExec=sh -c 'steam -applaunch 10'\nX-Created-By=Yalin\n",
      );
      const entry = AppEntry(
        name: 'MonApp',
        exec: 'steam -applaunch 10',
        path: 'steam:10',
        extension: 'steam',
        handler: 'steam',
      );
      final plan = await UninstallHelper.planFor(entry, homeDir: home);
      expect(plan.targets.map((t) => t.path).toSet(), {p.normalize(launcher)});
      expect(plan.targets.first.kind, 'launcher');
      final failed = await UninstallHelper.execute(plan, homeDir: home);
      expect(failed, isEmpty);
      expect(File(launcher).existsSync(), false);
      expect(
        await UninstallHelper.findRemaining(entry, plan, homeDir: home),
        isEmpty,
      );
    });

    test('trouve le raccourci .desktop Yalın même après renommage de l\'entrée', () async {
      final launcher = p.join(
        home,
        '.local',
        'share',
        'applications',
        'yalin-ancien_nom.desktop',
      );
      await file(
        launcher,
        "[Desktop Entry]\nExec=sh -c 'steam -applaunch 10'\nX-Created-By=Yalin\n",
      );
      const entry = AppEntry(
        name: 'Nouveau nom',
        exec: 'steam -applaunch 10',
        path: 'steam:10',
        extension: 'steam',
        handler: 'steam',
      );
      final plan = await UninstallHelper.planFor(entry, homeDir: home);
      expect(plan.targets.map((t) => t.path).toSet(), {p.normalize(launcher)});
      expect(plan.targets.first.kind, 'launcher');
    });

    test('signale un dossier de jeu GOG hors dossier personnel', () async {
      final external =
          await Directory.systemTemp.createTemp('yalin_uninstall_ext_');
      try {
        final gameRoot = p.join(external.path, 'MonJeuGog');
        final exe = p.join(gameRoot, 'bin', 'game.exe');
        await file(exe);
        await file(p.join(gameRoot, 'goggame-123.info'), '{}');
        final data = p.join(home, '.local', 'share', 'yalin');
        final prefix = p.join(data, 'prefixes', 'gog-123');
        await dir(prefix);
        final entry = AppEntry(
          name: 'MonJeuGog',
          exec: "env WINEPREFIX='$prefix' wine '$exe'",
          path: exe,
          extension: 'exe',
          handler: 'wine',
          keywords: 'Jeux gog MonJeuGog 123',
        );
        final plan = await UninstallHelper.planFor(entry, homeDir: home);
        expect(plan.targets.map((t) => t.path).toSet(), {p.normalize(prefix)});
        await UninstallHelper.execute(plan, homeDir: home);
        final remaining =
            await UninstallHelper.findRemaining(entry, plan, homeDir: home);
        expect(remaining.map((t) => t.path).toSet(), {p.normalize(gameRoot)});
        expect(remaining.first.kind, 'game');
      } finally {
        await external.delete(recursive: true);
      }
    });

    test('signale le dossier parent restant après suppression d\'un exe isolé', () async {
      final folder = p.join(home, 'Apps', 'MonJeu');
      final exe = p.join(folder, 'MonJeu.exe');
      await file(exe);
      await file(p.join(folder, 'data.pak'));
      final entry = AppEntry(
        name: 'MonJeu',
        exec: "wine '$exe'",
        path: exe,
        extension: 'exe',
        handler: 'wine',
      );
      final plan = await UninstallHelper.planFor(entry, homeDir: home);
      expect(plan.targets.map((t) => t.path).toSet(), {p.normalize(exe)});
      await UninstallHelper.execute(plan, homeDir: home);
      final remaining =
          await UninstallHelper.findRemaining(entry, plan, homeDir: home);
      expect(remaining.map((t) => t.path).toSet(), {p.normalize(folder)});
      expect(remaining.first.kind, 'game');
    });

    test('classe les restes supprimables sans risque', () async {
      final data = p.join(home, '.local', 'share', 'yalin');
      expect(
        UninstallHelper.canDeleteSafely(
          DeleteTarget(path: p.join(home, '.wine'), kind: 'prefix'),
          homeDir: home,
        ),
        false,
      );
      expect(
        UninstallHelper.canDeleteSafely(
          DeleteTarget(
            path: p.join(data, 'prefixes', 'wine-9.0'),
            kind: 'prefix',
          ),
          homeDir: home,
        ),
        false,
      );
      expect(
        UninstallHelper.canDeleteSafely(
          DeleteTarget(
            path: p.join(data, 'prefixes', 'apps', 'MonApp'),
            kind: 'prefix',
          ),
          homeDir: home,
        ),
        true,
      );
      expect(
        UninstallHelper.canDeleteSafely(
          DeleteTarget(
            path: p.join(data, 'prefixes', 'gog-123'),
            kind: 'prefix',
          ),
          homeDir: home,
        ),
        true,
      );
      expect(
        UninstallHelper.canDeleteSafely(
          DeleteTarget(
            path: p.join(home, 'Downloads', 'file.exe'),
            kind: 'file',
          ),
          homeDir: home,
        ),
        true,
      );
      expect(
        UninstallHelper.canDeleteSafely(
          const DeleteTarget(path: '/etc/passwd', kind: 'file'),
          homeDir: home,
        ),
        false,
      );

      // Un dossier parent restant peut être effacé sans risque.
      final folder = p.join(home, 'Apps', 'MonJeu');
      final exe = p.join(folder, 'MonJeu.exe');
      await file(exe);
      await file(p.join(folder, 'data.pak'));
      final entry = AppEntry(
        name: 'MonJeu',
        exec: "wine '$exe'",
        path: exe,
        extension: 'exe',
        handler: 'wine',
      );
      final plan = await UninstallHelper.planFor(entry, homeDir: home);
      await UninstallHelper.execute(plan, homeDir: home);
      final remaining =
          await UninstallHelper.findRemaining(entry, plan, homeDir: home);
      expect(remaining.length, 1);
      expect(
        UninstallHelper.canDeleteSafely(remaining.first, homeDir: home),
        true,
      );
      final failed = await UninstallHelper.execute(
        DeletePlan(targets: remaining),
        homeDir: home,
      );
      expect(failed, isEmpty);
      expect(Directory(folder).existsSync(), false);
    });

    test('Steam / Lutris virtuels : aucun fichier local supprimé', () async {
      for (final entry in [
        const AppEntry(
          name: 'Steam Game',
          exec: 'steam -applaunch 10',
          path: 'steam:10',
          extension: 'steam',
          handler: 'steam',
        ),
        const AppEntry(
          name: 'Lutris Game',
          exec: 'lutris lutris:foo',
          path: 'lutris:foo',
          extension: 'lutris',
          handler: 'lutris',
        ),
      ]) {
        final plan = await UninstallHelper.planFor(entry, homeDir: home);
        expect(plan.isEmpty, true);
      }
    });
  });
}
