import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:yalin/main.dart';

void main() {
  group('ExportHelper', () {
    test('accepte seulement les systèmes de fichiers Linux', () {
      for (final fs in [
        'ext4',
        'ext3',
        'ext2/ext3',
        'btrfs',
        'xfs',
        'f2fs',
        'zfs',
      ]) {
        expect(ExportHelper.isLinuxFilesystemType(fs), isTrue, reason: fs);
      }
      for (final fs in [
        'ntfs',
        'ntfs3',
        'exfat',
        'vfat',
        'fuseblk',
        'msdos',
        'iso9660',
        'overlay',
        null,
        '',
      ]) {
        expect(ExportHelper.isLinuxFilesystemType(fs), isFalse, reason: '$fs');
      }
    });

    test('exporte les applications, leurs fichiers et les bannières', () async {
      final tmp = await Directory.systemTemp.createTemp('yalin_export_');
      try {
        final home = Directory(p.join(tmp.path, 'home'));
        final dest = Directory(p.join(tmp.path, 'usb'));
        await dest.create(recursive: true);

        // Jeu géré par Yalın : dossier complet dans games/.
        final gameDir = Directory(
          p.join(home.path, '.local', 'share', 'yalin', 'games', 'MonJeu'),
        );
        await gameDir.create(recursive: true);
        final exe = File(p.join(gameDir.path, 'MonJeu.exe'));
        await exe.writeAsBytes([0x4D, 0x5A]);
        await File(p.join(gameDir.path, 'data.pak')).writeAsString('data');

        // Script .sh dans un dossier dédié + dossier de travail.
        final scriptDir = Directory(p.join(home.path, 'Jeux', 'MonScript'));
        await scriptDir.create(recursive: true);
        final script = File(p.join(scriptDir.path, 'run.sh'));
        await script.writeAsString('#!/bin/sh\necho ok\n');
        final workDir = Directory(
          p.join(home.path, '.local', 'share', 'yalin', 'scripts', 'run'),
        );
        await workDir.create(recursive: true);
        await File(p.join(workDir.path, 'save.dat')).writeAsString('save');

        final banner = File(p.join(tmp.path, 'banner.png'));
        await banner.writeAsBytes([1, 2, 3]);

        final entries = [
          AppEntry(
            name: 'Mon Jeu',
            exec: "wine '/x/MonJeu.exe'",
            path: exe.path,
            extension: 'exe',
            category: 'Jeux',
            handler: 'wine',
            bannerPath: banner.path,
          ),
          AppEntry(
            name: 'Mon Script',
            exec: "'${script.path}'",
            path: script.path,
            extension: 'sh',
            category: 'Utilitaire',
            handler: 'shell',
          ),
          const AppEntry(
            name: 'Application système',
            exec: '/usr/bin/foo',
            path: '/usr/share/applications/foo.desktop',
            extension: 'desktop',
            category: 'Utilitaire',
            handler: 'desktop',
          ),
        ];

        final result = await ExportHelper.exportApplications(
          destination: dest.path,
          entries: entries,
          homeDir: home.path,
          now: DateTime(2026, 12, 18, 16, 30, 45),
        );
        expect(result.ok, isTrue);
        expect(result.exported, 2);
        expect(result.metadataOnly, 1);
        expect(result.folder, endsWith('Yalin-Applications-20261218-163045'));

        final manifestFile = File(p.join(result.folder, 'manifest.json'));
        expect(manifestFile.existsSync(), isTrue);
        final manifest =
            jsonDecode(await manifestFile.readAsString()) as Map<String, dynamic>;
        expect(manifest['type'], 'yalin-applications');
        final list = manifest['entries'] as List<dynamic>;
        expect(list.length, 3);

        final gameEntry = list[0] as Map<String, dynamic>;
        final gameFiles = (gameEntry['files'] as List).cast<String>();
        expect(gameFiles, isNotEmpty);
        expect(
          File(p.join(result.folder, gameFiles.first, 'data.pak')).existsSync(),
          isTrue,
        );
        expect(gameEntry['banner'], isNotNull);
        expect(
          File(p.join(result.folder, gameEntry['banner'] as String)).existsSync(),
          isTrue,
        );

        final scriptEntry = list[1] as Map<String, dynamic>;
        final scriptFiles = (scriptEntry['files'] as List).cast<String>();
        expect(
          scriptFiles.any(
            (f) => File(p.join(result.folder, f, 'run.sh')).existsSync(),
          ),
          isTrue,
        );
        expect(
          scriptFiles.any(
            (f) => File(p.join(result.folder, f, 'save.dat')).existsSync(),
          ),
          isTrue,
        );

        final sysEntry = list[2] as Map<String, dynamic>;
        expect(sysEntry['files_exported'], isFalse);
      } finally {
        try {
          await tmp.delete(recursive: true);
        } catch (_) {}
      }
    });

    test('exporte la configuration avec la base, les bannières et GOG',
        () async {
      final tmp = await Directory.systemTemp.createTemp('yalin_export_cfg_');
      try {
        final home = Directory(p.join(tmp.path, 'home'));
        final dest = Directory(p.join(tmp.path, 'usb'));
        await dest.create(recursive: true);
        final dataDir = Directory(
          p.join(home.path, '.local', 'share', 'yalin'),
        );
        await Directory(p.join(dataDir.path, 'banners')).create(recursive: true);
        await File(p.join(dataDir.path, 'banners', 'b.png')).writeAsBytes([1]);
        await Directory(p.join(dataDir.path, 'scripts', 'run'))
            .create(recursive: true);
        await File(p.join(dataDir.path, 'scripts', 'run', 'save.dat'))
            .writeAsString('x');
        await Directory(p.join(dataDir.path, 'gog', 'config'))
            .create(recursive: true);
        await File(p.join(dataDir.path, 'gog', 'auth.json')).writeAsString('{}');
        await File(p.join(dataDir.path, 'gog', 'config', 'c.json'))
            .writeAsString('{}');
        await Directory(p.join(dataDir.path, 'gog', 'games', 'jeu'))
            .create(recursive: true);
        await File(p.join(dataDir.path, 'gog', 'games', 'jeu', 'g.exe'))
            .writeAsString('x');
        await Directory(p.join(dataDir.path, 'games', 'g')).create(recursive: true);
        await File(p.join(dataDir.path, 'games', 'g', 'g.exe')).writeAsString('x');
        await Directory(p.join(dataDir.path, 'wine', 'w')).create(recursive: true);
        await Directory(p.join(dataDir.path, 'tmp')).create(recursive: true);
        await File(p.join(dataDir.path, 'tmp', 't')).writeAsString('x');
        await File(p.join(dataDir.path, 'window_style')).writeAsString('normal');

        final support = Directory(p.join(tmp.path, 'support'));
        await support.create(recursive: true);
        await File(p.join(support.path, 'yalin.db')).writeAsString('db');

        final appsDir = Directory(
          p.join(home.path, '.local', 'share', 'applications'),
        );
        await appsDir.create(recursive: true);
        await File(p.join(appsDir.path, 'yalin-monjeu.desktop'))
            .writeAsString('[Desktop Entry]');

        final result = await ExportHelper.exportConfig(
          destination: dest.path,
          homeDir: home.path,
          supportDir: support.path,
          now: DateTime(2026, 12, 18, 16, 30, 45),
        );
        expect(result.ok, isTrue);
        expect(result.folder, endsWith('Yalin-Config-20261218-163045'));
        final root = result.folder;
        expect(File(p.join(root, 'database', 'yalin.db')).existsSync(), isTrue);
        expect(File(p.join(root, 'data', 'banners', 'b.png')).existsSync(), isTrue);
        expect(
          File(p.join(root, 'data', 'scripts', 'run', 'save.dat')).existsSync(),
          isTrue,
        );
        expect(
          File(p.join(root, 'data', 'gog', 'auth.json')).existsSync(),
          isTrue,
        );
        expect(
          File(p.join(root, 'data', 'gog', 'config', 'c.json')).existsSync(),
          isTrue,
        );
        expect(
          File(p.join(root, 'data', 'window_style')).existsSync(),
          isTrue,
        );
        expect(
          File(p.join(root, 'desktop-entries', 'yalin-monjeu.desktop'))
              .existsSync(),
          isTrue,
        );
        // Les applications et outils ne sont pas dans la configuration.
        expect(Directory(p.join(root, 'data', 'games')).existsSync(), isFalse);
        expect(
          Directory(p.join(root, 'data', 'gog', 'games')).existsSync(),
          isFalse,
        );
        expect(Directory(p.join(root, 'data', 'wine')).existsSync(), isFalse);
        expect(Directory(p.join(root, 'data', 'tmp')).existsSync(), isFalse);
        final manifest = jsonDecode(
          await File(p.join(root, 'manifest.json')).readAsString(),
        ) as Map<String, dynamic>;
        expect(manifest['type'], 'yalin-config');
      } finally {
        try {
          await tmp.delete(recursive: true);
        } catch (_) {}
      }
    });
  });
}
