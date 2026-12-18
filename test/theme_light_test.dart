import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yalin/main.dart';

void main() {
  test('le thème clair est reconnu comme clair', () {
    expect(YalinTheme.light.isLight, isTrue);
    expect(YalinTheme.turquoise.isLight, isFalse);
    expect(YalinTheme.light.toThemeData().brightness, Brightness.light);
    expect(
      YalinTheme.turquoise.toThemeData().brightness,
      Brightness.dark,
    );
  });

  test('le thème clair fait partie des thèmes intégrés', () {
    expect(YalinTheme.presets.any((t) => t.id == 'light'), isTrue);
  });

  test('bannerScaleFor convertit la taille des bannières', () {
    expect(bannerScaleFor('small'), 0.85);
    expect(bannerScaleFor('normal'), 1.0);
    expect(bannerScaleFor('large'), 1.25);
    expect(bannerScaleFor(null), 1.0);
    expect(bannerScaleFor('inconnu'), 1.0);
  });
}
