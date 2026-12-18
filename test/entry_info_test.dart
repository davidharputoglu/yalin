import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:yalin/l10n/app_localizations.dart';
import 'package:yalin/main.dart';

void main() {
  final fr = lookupAppLocalizations(const Locale('fr'));

  group('EntryInfo', () {
    test('type de fichier', () {
      expect(EntryInfo.typeLabel(fr, 'sh'), 'Script shell (.sh)');
      expect(EntryInfo.typeLabel(fr, 'swf'), 'Animation Flash (.swf)');
      expect(EntryInfo.typeLabel(fr, 'exe'), 'Programme Windows (.exe)');
      expect(EntryInfo.typeLabel(fr, 'bin'), 'Binaire Linux');
      expect(EntryInfo.typeLabel(fr, 'dos'), 'Programme MS-DOS');
      expect(EntryInfo.typeLabel(fr, 'bas'), 'Programme QBasic (.bas)');
      expect(EntryInfo.typeLabel(fr, 'appimage'),
          'Application AppImage (.AppImage)');
    });

    test('origine GOG Linux et Windows', () {
      expect(
        EntryInfo.originLabel(
          fr,
          extension: 'bin',
          handler: 'native',
          keywords: 'Jeux gog linux 123',
        ),
        'GOG · Linux natif',
      );
      expect(
        EntryInfo.originLabel(fr, extension: 'exe', handler: 'wine', keywords: 'Jeux gog 123'),
        'GOG · Windows (Wine)',
      );
    });

    test('origine locale, Linux et Windows', () {
      expect(
        EntryInfo.originLabel(fr, extension: 'sh', handler: 'shell'),
        'Linux · Fichier local',
      );
      expect(
        EntryInfo.originLabel(fr, extension: 'appimage', handler: 'appimage'),
        'Linux · Fichier local',
      );
      expect(
        EntryInfo.originLabel(fr, extension: 'exe', handler: 'wine'),
        'Windows · Wine',
      );
      expect(
        EntryInfo.originLabel(fr, extension: 'exe', handler: 'crossover'),
        'Windows · CrossOver',
      );
      expect(
        EntryInfo.originLabel(fr, extension: 'swf', handler: 'ruffle'),
        'Fichier local · Ruffle',
      );
      expect(
        EntryInfo.originLabel(fr, extension: 'dos', handler: 'dosbox'),
        'MS-DOS · DOSBox',
      );
    });
  });
}
