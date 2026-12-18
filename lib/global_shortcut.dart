part of 'main.dart';

// ---------------------------------------------------------------------------
// Raccourci clavier global (GNOME) : enregistre un raccourci personnalisé
// dans gsettings qui lance Yalın. Désactivé par défaut, uniquement activé
// par l'utilisateur dans Paramètres.
// ---------------------------------------------------------------------------

class GlobalShortcutHelper {
  static const String listSchema =
      'org.gnome.settings-daemon.plugins.media-keys';
  static const String listKey = 'custom-keybindings';
  static const String customSchema =
      'org.gnome.settings-daemon.plugins.media-keys.custom-keybinding';
  static const String path =
      '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/yalin-toggle/';
  static const List<String> choices = [
    '<Super>y',
    '<Ctrl><Alt>y',
    '<Super>space',
  ];

  static String displayLabel(String binding) {
    switch (binding) {
      case '<Super>y':
        return 'Super + Y';
      case '<Ctrl><Alt>y':
        return 'Ctrl + Alt + Y';
      case '<Super>space':
        return 'Super + Space';
      default:
        return binding;
    }
  }

  /// Formate une liste de chemins au format GVariant attendu par gsettings.
  static String buildListValue(List<String> paths) {
    if (paths.isEmpty) return '@as []';
    final unique = <String>[];
    for (final item in paths) {
      if (item.isNotEmpty && !unique.contains(item)) unique.add(item);
    }
    if (unique.isEmpty) return '@as []';
    return "['${unique.join("', '")}']";
  }

  /// Extrait les chemins d'une valeur gsettings du type
  /// "['/org/.../a/', '/org/.../b/']" ou "@as []".
  static List<String> parseListValue(String raw) {
    final out = <String>[];
    for (final m in RegExp(r"'([^']*)'").allMatches(raw)) {
      final v = m.group(1) ?? '';
      if (v.isNotEmpty && !out.contains(v)) out.add(v);
    }
    return out;
  }

  static Future<bool> _gsettings(List<String> args) async {
    try {
      final res = await SystemHelper.hostRun('gsettings', args);
      return res.exitCode == 0;
    } catch (_) {
      return false;
    }
  }

  static Future<String?> _gsettingsGet(String schema, String key) async {
    try {
      final res = await SystemHelper.hostRun('gsettings', ['get', schema, key]);
      if (res.exitCode != 0) return null;
      return '${res.stdout ?? ''}'.trim();
    } catch (_) {
      return null;
    }
  }

  static Future<bool> isSupported() async {
    try {
      if (!await SystemHelper.commandExists('gsettings')) return false;
      final res = await SystemHelper.hostRun('gsettings', ['list-schemas']);
      if (res.exitCode != 0) return false;
      final out = '${res.stdout ?? ''}';
      return out.contains(listSchema);
    } catch (_) {
      return false;
    }
  }

  static Future<String?> currentBinding() async {
    try {
      final res = await SystemHelper.hostRun(
        'gsettings',
        ['get', '$customSchema:$path', 'binding'],
      );
      if (res.exitCode != 0) return null;
      final text = '${res.stdout ?? ''}'.trim();
      if (text.startsWith("'") && text.endsWith("'") && text.length >= 2) {
        final v = text.substring(1, text.length - 1).trim();
        return v.isEmpty ? null : v;
      }
      return text.isEmpty ? null : text;
    } catch (_) {
      return null;
    }
  }

  static Future<bool> isEnabled() async {
    try {
      final raw = await _gsettingsGet(listSchema, listKey);
      if (raw == null || !parseListValue(raw).contains(path)) return false;
      return (await currentBinding()) != null;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> apply(String binding, {String? command}) async {
    if (binding.trim().isEmpty) return false;
    try {
      final raw = await _gsettingsGet(listSchema, listKey) ?? '@as []';
      final entries = parseListValue(raw);
      if (!entries.contains(path)) entries.add(path);
      var cmd = command;
      if (cmd == null || cmd.trim().isEmpty) {
        final exe = Platform.resolvedExecutable.trim();
        cmd = exe.isEmpty
            ? 'yalin'
            : (exe.contains(' ') ? shellQuote(exe) : exe);
      }
      final okName = await _gsettings([
        'set',
        '$customSchema:$path',
        'name',
        'Yalın',
      ]);
      final okCmd = await _gsettings([
        'set',
        '$customSchema:$path',
        'command',
        cmd,
      ]);
      final okBinding = await _gsettings([
        'set',
        '$customSchema:$path',
        'binding',
        binding,
      ]);
      final okList = await _gsettings([
        'set',
        listSchema,
        listKey,
        buildListValue(entries),
      ]);
      return okName && okCmd && okBinding && okList;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> remove() async {
    try {
      final raw = await _gsettingsGet(listSchema, listKey) ?? '@as []';
      final entries = parseListValue(raw)..remove(path);
      // Réinitialise les propriétés du raccourci (échecs ignorés).
      await _gsettings(['reset', '$customSchema:$path', 'name']);
      await _gsettings(['reset', '$customSchema:$path', 'command']);
      await _gsettings(['reset', '$customSchema:$path', 'binding']);
      return await _gsettings([
        'set',
        listSchema,
        listKey,
        buildListValue(entries),
      ]);
    } catch (_) {
      return false;
    }
  }
}
