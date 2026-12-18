import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yalin/main.dart';

void main() {
  group('YalinTheme', () {
    test('inclut le turquoise par défaut et les thèmes demandés', () {
      expect(YalinTheme.presets.first.id, 'turquoise');
      final ids = YalinTheme.presets.map((t) => t.id).toList();
      expect(ids, containsAll(['turquoise', 'aquamarine', 'black', 'dark']));
      expect(ids.toSet().length, ids.length);
    });

    test('conversion hexadécimale des couleurs', () {
      expect(colorToHex(const Color(0xFF40E0D0)), '#40E0D0');
      expect(colorFromHex('#40e0d0'), const Color(0xFF40E0D0));
      expect(colorFromHex('abc'), const Color(0xFFAABBCC));
      expect(colorFromHex('xyz'), isNull);
      expect(colorFromHex('#12345'), isNull);
    });

    test('un thème personnalisé se convertit en JSON et revient identique', () {
      final custom = YalinTheme.createCustom(
        id: 'custom-test',
        name: 'Test',
        background: const Color(0xFF101010),
        container: const Color(0xFF1C1C1C),
        accent: const Color(0xFF00C2B2),
        textPrimary: const Color(0xFFF0F0F0),
      );
      final copy = YalinTheme.fromJson(custom.toJson());
      expect(copy.id, custom.id);
      expect(copy.name, custom.name);
      expect(copy.background, custom.background);
      expect(copy.container, custom.container);
      expect(copy.accent, custom.accent);
      expect(copy.textPrimary, custom.textPrimary);
      expect(copy.custom, isTrue);
      expect(copy.toThemeData().colorScheme.primary, custom.accent);
    });
  });
}
