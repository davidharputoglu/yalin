import 'package:flutter_test/flutter_test.dart';
import 'package:yalin/main.dart';

void main() {
  group('parseJsEvent', () {
    test('décode un bouton enfoncé', () {
      final e = parseJsEvent([0, 0, 0, 0, 1, 0, 1, 3]);
      expect(e, isNotNull);
      expect(e!.type, 1);
      expect(e.value, 1);
      expect(e.number, 3);
    });

    test('décode un axe négatif (int16 signé)', () {
      final e = parseJsEvent([0, 0, 0, 0, 0x00, 0x80, 2, 0]);
      expect(e, isNotNull);
      expect(e!.type, 2);
      expect(e.value, -32768);
      expect(e.number, 0);
    });

    test('retourne null si moins de 8 octets', () {
      expect(parseJsEvent([1, 2, 3]), isNull);
    });
  });

  group('GamepadState', () {
    test('suit les boutons enfoncés/relâchés et les axes', () {
      final s = GamepadState();
      s.apply(const GamepadEvent(type: 1, number: 2, value: 1));
      s.apply(const GamepadEvent(type: 1, number: 5, value: 1));
      expect(s.buttons, {2, 5});
      s.apply(const GamepadEvent(type: 1, number: 2, value: 0));
      expect(s.buttons, {5});
      s.apply(const GamepadEvent(type: 2, number: 1, value: -1234));
      expect(s.axes[1], -1234);
    });
  });

  group('GamepadProfile.envPrefix', () {
    test('Nintendo active les libellés de boutons', () {
      expect(GamepadProfile.envPrefix('nintendo'),
          'SDL_GAMECONTROLLER_USE_BUTTON_LABELS=1');
    });

    test('Xbox et PlayStation forcent 0, auto ne fait rien', () {
      expect(GamepadProfile.envPrefix('xbox'),
          'SDL_GAMECONTROLLER_USE_BUTTON_LABELS=0');
      expect(GamepadProfile.envPrefix('playstation'),
          'SDL_GAMECONTROLLER_USE_BUTTON_LABELS=0');
      expect(GamepadProfile.envPrefix('auto'), '');
      expect(GamepadProfile.envPrefix(null), '');
    });
  });

  group('PerfHelper.wrapExec', () {
    test('sans option : commande inchangée', () {
      expect(PerfHelper.wrapExec('game', {}), 'game');
      expect(
        PerfHelper.wrapExec('game', {'mangohud': false, 'gamemode': false}),
        'game',
      );
    });

    test('MangoHud seul', () {
      expect(
        PerfHelper.wrapExec('game', {'mangohud': true}),
        'MANGOHUD=1 mangohud game',
      );
    });

    test('MangoHud sans binaire : variable seulement', () {
      expect(
        PerfHelper.wrapExec(
          'game',
          {'mangohud': true},
          mangohudAvailable: false,
        ),
        'MANGOHUD=1 game',
      );
    });

    test('GameMode seul', () {
      expect(
        PerfHelper.wrapExec('game', {'gamemode': true}),
        'gamemoderun game',
      );
    });

    test('GameMode sans binaire : ignoré', () {
      expect(
        PerfHelper.wrapExec(
          'game',
          {'gamemode': true},
          gamemodeAvailable: false,
        ),
        'game',
      );
    });

    test('les deux + manette Nintendo', () {
      expect(
        PerfHelper.wrapExec(
          'env WINEPREFIX=/p wine game.exe',
          {
            'mangohud': true,
            'gamemode': true,
            'gamepadProfile': 'nintendo',
          },
        ),
        'SDL_GAMECONTROLLER_USE_BUTTON_LABELS=1 MANGOHUD=1 '
        'gamemoderun mangohud env WINEPREFIX=/p wine game.exe',
      );
    });
  });
}
