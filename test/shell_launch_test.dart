import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:yalin/main.dart';

void main() {
  group('ShellLaunch', () {
    test('lance dans le dossier du programme par défaut', () {
      final exec = ShellLaunch.buildExec(
        '/tmp/game/run.sh',
        {'terminal': false, 'runInDir': true},
        null,
      );
      expect(exec, "cd '/tmp/game' && '/tmp/game/run.sh'");
    });

    test('sans dossier du programme : lance depuis le dossier personnel', () {
      final exec = ShellLaunch.buildExec(
        '/tmp/game/run.sh',
        {'terminal': false, 'runInDir': false},
        null,
      );
      expect(exec, startsWith(r'cd "$HOME" &&'));
      expect(exec, isNot(contains('cd \'/tmp/game\'')));
    });

    test('terminal sans dossier du programme', () {
      final exec = ShellLaunch.buildExec(
        '/tmp/game/run.sh',
        {'terminal': true, 'runInDir': false},
        'gnome-terminal',
      );
      expect(exec, "gnome-terminal -- '/tmp/game/run.sh'");
      expect(exec, isNot(contains('working-directory')));
    });

    test('ancien réglage terminalInDir est respecté', () {
      expect(ShellLaunch.runInDir({'terminalInDir': false}), isFalse);
      expect(
        ShellLaunch.runInDir({'runInDir': false, 'terminalInDir': true}),
        isFalse,
      );
      expect(ShellLaunch.runInDir({'runInDir': true}), isTrue);
      expect(ShellLaunch.runInDir({}), isTrue);
    });

    test('dossier dédié créé pour chaque script .sh', () {
      final dir = ShellLaunch.ensureWorkDir('/tmp/Mes jeux/Mon Jeu.sh');
      expect(dir, endsWith('/.local/share/yalin/scripts/Mon_Jeu'));
      expect(Directory(dir).existsSync(), isTrue);
      try {
        Directory(dir).deleteSync(recursive: true);
      } catch (_) {}
    });
  });
}
