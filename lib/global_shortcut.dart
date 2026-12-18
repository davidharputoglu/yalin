part of 'main.dart';

// ---------------------------------------------------------------------------
// Raccourci clavier global multi-bureaux : enregistre un raccourci qui lance
// Yalın dans le gestionnaire de raccourcis du bureau actif.
//  - GNOME, Unity, Budgie, Pantheon : gsettings (media-keys)
//  - Cinnamon : gsettings (org.cinnamon.desktop.keybindings)
//  - MATE : gsettings (org.mate.control-center.keybinding)
//  - XFCE : xfconf-query (xfce4-keyboard-shortcuts)
//  - LXQt : ~/.config/lxqt/globalkeyshortcuts.conf
//  - KDE Plasma : raccourci de commande kglobalaccel
// Désactivé par défaut : seul l'utilisateur l'active dans Paramètres.
// ---------------------------------------------------------------------------

/// Bureau ciblé pour le raccourci clavier.
enum ShortcutBackend { gnome, cinnamon, mate, xfce, lxqt, kde, none }

class GlobalShortcutHelper {
  // --- GNOME -----------------------------------------------------------------
  static const String listSchema =
      'org.gnome.settings-daemon.plugins.media-keys';
  static const String listKey = 'custom-keybindings';
  static const String customSchema =
      'org.gnome.settings-daemon.plugins.media-keys.custom-keybinding';
  static const String path =
      '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/yalin-toggle/';

  // --- Cinnamon --------------------------------------------------------------
  static const String _cinnamonListSchema = 'org.cinnamon.desktop.keybindings';
  static const String _cinnamonListKey = 'custom-list';
  static const String _cinnamonCustomSchema =
      'org.cinnamon.desktop.keybindings.custom-keybinding';
  static const String _cinnamonId = 'yalin';
  static const String _cinnamonPath =
      '/org/cinnamon/desktop/keybindings/custom-keybindings/yalin/';

  // --- MATE ------------------------------------------------------------------
  static const String _mateSchema = 'org.mate.control-center.keybinding';
  static const String _matePath = '/org/mate/desktop/keybindings/yalin/';

  // --- XFCE ------------------------------------------------------------------
  static const String _xfceChannel = 'xfce4-keyboard-shortcuts';

  // --- KDE -------------------------------------------------------------------
  static const String _kdeGroup = 'yalin.desktop';

  // --- Réglages enregistrés ---------------------------------------------------
  static const String _settingBinding = 'global_shortcut_binding';
  static const String _settingBackend = 'global_shortcut_backend';

  static const List<String> choices = [
    '<Super>y',
    '<Ctrl><Alt>y',
    '<Super>space',
  ];

  static ShortcutBackend? _cachedBackend;

  static String get _home => Platform.environment['HOME'] ?? '';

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

  // --- Conversion des touches selon le bureau --------------------------------

  static String _splitBinding(String binding) {
    var rest = binding.trim();
    final mods = <String>[];
    while (rest.startsWith('<')) {
      final end = rest.indexOf('>');
      if (end <= 1) break;
      mods.add(rest.substring(1, end).toLowerCase());
      rest = rest.substring(end + 1);
    }
    return '${mods.join('+')}|$rest';
  }

  /// Raccourci au format KDE (ex: `<Ctrl><Alt>y` -> `Ctrl+Alt+Y`).
  static String kdeBinding(String binding) {
    final parts = _splitBinding(binding).split('|');
    final mods = parts.first.isEmpty ? <String>[] : parts.first.split('+');
    final key = parts.length > 1 ? parts[1] : '';
    String mod(String m) => switch (m) {
          'ctrl' || 'control' || 'primary' => 'Ctrl',
          'alt' => 'Alt',
          'shift' => 'Shift',
          'super' || 'meta' || 'mod4' => 'Meta',
          _ => m,
        };
    String k = key.length == 1 ? key.toUpperCase() : key;
    if (k.toLowerCase() == 'space') k = 'Space';
    return [...mods.map(mod), if (k.isNotEmpty) k].join('+');
  }

  /// Raccourci au format LXQt (nom de section, ex: `Meta%2BY`).
  static String lxqtBinding(String binding) {
    final parts = _splitBinding(binding).split('|');
    final mods = parts.first.isEmpty ? <String>[] : parts.first.split('+');
    final key = parts.length > 1 ? parts[1] : '';
    String mod(String m) => switch (m) {
          'ctrl' || 'control' || 'primary' => 'Control',
          'alt' => 'Alt',
          'shift' => 'Shift',
          'super' || 'meta' || 'mod4' => 'Meta',
          _ => m,
        };
    String k = key.length == 1 ? key.toUpperCase() : key;
    if (k.toLowerCase() == 'space') k = 'Space';
    return [...mods.map(mod), if (k.isNotEmpty) k].join('%2B');
  }

  /// Raccourci au format XFCE (accélérateur GTK, Ctrl devient Primary).
  static String xfceBinding(String binding) {
    return binding.trim().replaceAll('<Ctrl>', '<Primary>');
  }

  // --- Outils ----------------------------------------------------------------

  static Future<bool> _runOk(String cmd, List<String> args) async {
    try {
      final res = await SystemHelper.hostRun(cmd, args);
      return res.exitCode == 0;
    } catch (_) {
      return false;
    }
  }

  static Future<String?> _runOut(String cmd, List<String> args) async {
    try {
      final res = await SystemHelper.hostRun(cmd, args);
      if (res.exitCode != 0) return null;
      return '${res.stdout ?? ''}'.trim();
    } catch (_) {
      return null;
    }
  }

  static Future<bool> _gsettings(List<String> args) =>
      _runOk('gsettings', args);

  static Future<String?> _gsettingsGet(String schema, String key) =>
      _runOut('gsettings', ['get', schema, key]);

  static Future<String?> _gsettingsGetFull(String schemaKey) =>
      _runOut('gsettings', ['get', schemaKey]);

  static Future<String?> _command() async {
    final exe = Platform.resolvedExecutable.trim();
    if (exe.isEmpty) return 'yalin';
    return exe.contains(' ') ? shellQuote(exe) : exe;
  }

  static bool _hasSchema(Set<String> schemas, String schema) =>
      schemas.contains(schema);

  static ShortcutBackend _backendFromEnv(
    String env, {
    required Set<String> schemas,
    required bool hasXfconf,
  }) {
    final e = env.toLowerCase();
    if (e.contains('cinnamon') &&
        _hasSchema(schemas, _cinnamonListSchema)) {
      return ShortcutBackend.cinnamon;
    }
    if (e.contains('mate') && _hasSchema(schemas, _mateSchema)) {
      return ShortcutBackend.mate;
    }
    if (e.contains('xfce') && hasXfconf) return ShortcutBackend.xfce;
    if (e.contains('lxqt')) return ShortcutBackend.lxqt;
    if (e.contains('kde') || e.contains('plasma')) {
      return ShortcutBackend.kde;
    }
    if (e.contains('gnome') ||
        e.contains('unity') ||
        e.contains('budgie') ||
        e.contains('pantheon') ||
        e.contains('ubuntu')) {
      if (_hasSchema(schemas, listSchema)) return ShortcutBackend.gnome;
    }
    return ShortcutBackend.none;
  }

  /// Détecte le bureau actif (variables d'environnement puis outils
  /// présents sur la machine).
  static Future<ShortcutBackend> detectBackend() async {
    if (_cachedBackend != null) return _cachedBackend!;
    var schemas = <String>{};
    if (await SystemHelper.commandExists('gsettings')) {
      final out = await _runOut('gsettings', ['list-schemas']);
      if (out != null) {
        schemas = out
            .split('\n')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toSet();
      }
    }
    final hasXfconf = await SystemHelper.commandExists('xfconf-query');
    final hasKdeTools =
        await SystemHelper.commandExists('kwriteconfig6') ||
            await SystemHelper.commandExists('kwriteconfig5');
    final hasLxqtDir = Directory(p.join(_home, '.config', 'lxqt')).existsSync();
    final env = [
      Platform.environment['XDG_CURRENT_DESKTOP'] ?? '',
      Platform.environment['XDG_SESSION_DESKTOP'] ?? '',
      Platform.environment['DESKTOP_SESSION'] ?? '',
    ].join(' ');
    var backend = _backendFromEnv(
      env,
      schemas: schemas,
      hasXfconf: hasXfconf,
    );
    if (backend == ShortcutBackend.none) {
      // Bureau inconnu : on se rabat sur l'outil disponible.
      if (_hasSchema(schemas, listSchema)) {
        backend = ShortcutBackend.gnome;
      } else if (_hasSchema(schemas, _cinnamonListSchema)) {
        backend = ShortcutBackend.cinnamon;
      } else if (_hasSchema(schemas, _mateSchema)) {
        backend = ShortcutBackend.mate;
      } else if (hasXfconf) {
        backend = ShortcutBackend.xfce;
      } else if (hasKdeTools) {
        backend = ShortcutBackend.kde;
      } else if (hasLxqtDir) {
        backend = ShortcutBackend.lxqt;
      }
    }
    _cachedBackend = backend;
    return backend;
  }

  static Future<bool> isSupported() async =>
      await detectBackend() != ShortcutBackend.none;

  // --- GNOME ----------------------------------------------------------------

  static Future<String?> _gnomeActiveBinding() async {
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

  static Future<bool> _gnomeIsEnabled() async {
    try {
      final raw = await _gsettingsGet(listSchema, listKey);
      if (raw == null || !parseListValue(raw).contains(path)) return false;
      return (await _gnomeActiveBinding()) != null;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> _gnomeApply(String binding, String cmd) async {
    final raw = await _gsettingsGet(listSchema, listKey) ?? '@as []';
    final entries = parseListValue(raw);
    if (!entries.contains(path)) entries.add(path);
    final okName = await _gsettings(['set', '$customSchema:$path', 'name', 'Yalın']);
    final okCmd = await _gsettings(['set', '$customSchema:$path', 'command', cmd]);
    final okBinding =
        await _gsettings(['set', '$customSchema:$path', 'binding', binding]);
    final okList = await _gsettings(
      ['set', listSchema, listKey, buildListValue(entries)],
    );
    return okName && okCmd && okBinding && okList;
  }

  static Future<bool> _gnomeRemove() async {
    final raw = await _gsettingsGet(listSchema, listKey) ?? '@as []';
    final entries = parseListValue(raw)..remove(path);
    await _gsettings(['reset', '$customSchema:$path', 'name']);
    await _gsettings(['reset', '$customSchema:$path', 'command']);
    await _gsettings(['reset', '$customSchema:$path', 'binding']);
    return _gsettings(['set', listSchema, listKey, buildListValue(entries)]);
  }

  // --- Cinnamon --------------------------------------------------------------

  static Future<String?> _cinnamonActiveBinding() async {
    final raw = await _gsettingsGet(
      '$_cinnamonCustomSchema:$_cinnamonPath',
      'binding',
    );
    if (raw == null) return null;
    final list = parseListValue(raw);
    return list.isEmpty ? null : list.first;
  }

  static Future<bool> _cinnamonIsEnabled() async {
    final raw = await _gsettingsGet(_cinnamonListSchema, _cinnamonListKey);
    if (raw == null || !parseListValue(raw).contains(_cinnamonId)) return false;
    return (await _cinnamonActiveBinding()) != null;
  }

  static Future<bool> _cinnamonApply(String binding, String cmd) async {
    final raw = await _gsettingsGet(_cinnamonListSchema, _cinnamonListKey) ??
        '@as []';
    final entries = parseListValue(raw);
    if (!entries.contains(_cinnamonId)) entries.add(_cinnamonId);
    final schemaKey = '$_cinnamonCustomSchema:$_cinnamonPath';
    final okName = await _gsettings(['set', schemaKey, 'name', 'Yalın']);
    final okCmd = await _gsettings(['set', schemaKey, 'command', cmd]);
    final okBinding = await _gsettings([
      'set',
      schemaKey,
      'binding',
      buildListValue([binding]),
    ]);
    final okList = await _gsettings([
      'set',
      _cinnamonListSchema,
      _cinnamonListKey,
      buildListValue(entries),
    ]);
    return okName && okCmd && okBinding && okList;
  }

  static Future<bool> _cinnamonRemove() async {
    final raw = await _gsettingsGet(_cinnamonListSchema, _cinnamonListKey) ??
        '@as []';
    final entries = parseListValue(raw)..remove(_cinnamonId);
    final schemaKey = '$_cinnamonCustomSchema:$_cinnamonPath';
    await _gsettings(['reset', schemaKey, 'name']);
    await _gsettings(['reset', schemaKey, 'command']);
    await _gsettings(['reset', schemaKey, 'binding']);
    return _gsettings([
      'set',
      _cinnamonListSchema,
      _cinnamonListKey,
      buildListValue(entries),
    ]);
  }

  // --- MATE ------------------------------------------------------------------

  static Future<String?> _mateActiveBinding() async {
    final raw = await _gsettingsGetFull('$_mateSchema:$_matePath binding');
    if (raw == null) return null;
    if (raw.startsWith("'") && raw.endsWith("'") && raw.length >= 2) {
      final v = raw.substring(1, raw.length - 1).trim();
      return v.isEmpty ? null : v;
    }
    return raw.isEmpty ? null : raw;
  }

  static Future<bool> _mateApply(String binding, String cmd) async {
    final schemaKey = '$_mateSchema:$_matePath';
    final okAction = await _gsettings(['set', schemaKey, 'action', cmd]);
    final okName = await _gsettings(['set', schemaKey, 'name', 'Yalın']);
    final okBinding = await _gsettings(['set', schemaKey, 'binding', binding]);
    return okAction && okName && okBinding;
  }

  static Future<bool> _mateRemove() async {
    final schemaKey = '$_mateSchema:$_matePath';
    await _gsettings(['reset', schemaKey, 'action']);
    await _gsettings(['reset', schemaKey, 'name']);
    await _gsettings(['reset', schemaKey, 'binding']);
    return true;
  }

  // --- XFCE ------------------------------------------------------------------

  static String _xfceProperty(String binding) =>
      '/commands/custom/${xfceBinding(binding)}';

  static Future<bool> _xfceConfigured(String binding) async {
    final out = await _runOut('xfconf-query', [
      '-c',
      _xfceChannel,
      '-p',
      _xfceProperty(binding),
    ]);
    return out != null && out.isNotEmpty;
  }

  static Future<bool> _xfceApply(String binding, String cmd) async {
    final prop = _xfceProperty(binding);
    // Supprime d'abord une éventuelle ancienne valeur, puis crée la nouvelle.
    await SystemHelper.hostRun('xfconf-query', ['-c', _xfceChannel, '-p', prop, '-r']);
    final ok = await _runOk('xfconf-query', [
      '-c',
      _xfceChannel,
      '-p',
      prop,
      '-n',
      '-t',
      'string',
      '-s',
      cmd,
    ]);
    return ok;
  }

  static Future<bool> _xfceRemove(String binding) async {
    final prop = _xfceProperty(binding);
    await _runOk(
      'xfconf-query',
      ['-c', _xfceChannel, '-p', prop, '-r', '-R'],
    );
    return true;
  }

  // --- LXQt ------------------------------------------------------------------

  static String get _lxqtFile =>
      p.join(_home, '.config', 'lxqt', 'globalkeyshortcuts.conf');

  static bool _lxqtConfigured(String binding) {
    try {
      final f = File(_lxqtFile);
      if (!f.existsSync()) return false;
      final key = lxqtBinding(binding);
      return f.readAsStringSync().contains('[$key.');
    } catch (_) {
      return false;
    }
  }

  static Future<bool> _lxqtApply(String binding, String cmd) async {
    try {
      final f = File(_lxqtFile);
      await f.parent.create(recursive: true);
      final existing = await f.exists() ? await f.readAsString() : '';
      final key = lxqtBinding(binding);
      final id = DateTime.now().millisecondsSinceEpoch;
      // Retire nos anciennes sections pour la même touche.
      final kept = _removeIniSections(existing, (name) => name.startsWith('$key.'));
      final block = '[${key}.$id]\n'
          'Comment=Yalın\n'
          'Enabled=true\n'
          'Exec=$cmd\n';
      final out = kept.trim().isEmpty ? block : '${kept.trimRight()}\n\n$block';
      await f.writeAsString(out);
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> _lxqtRemove(String binding) async {
    try {
      final f = File(_lxqtFile);
      if (await f.exists()) {
        final existing = await f.readAsString();
        final key = lxqtBinding(binding);
        final kept = _removeIniSections(existing, (name) => name.startsWith('$key.'));
        await f.writeAsString(kept.trim().isEmpty ? '' : '${kept.trimRight()}\n');
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Retire d'un fichier INI simple les sections dont [match] est vrai.
  static String _removeIniSections(
    String content,
    bool Function(String name) match,
  ) {
    final lines = content.split('\n');
    final out = <String>[];
    var skip = false;
    for (final line in lines) {
      final t = line.trim();
      if (t.startsWith('[') && t.endsWith(']')) {
        final name = t.substring(1, t.length - 1);
        skip = match(name);
      }
      if (!skip) out.add(line);
    }
    return out.join('\n');
  }

  // --- KDE Plasma ------------------------------------------------------------

  static String get _kdeConfigFile =>
      p.join(_home, '.config', 'kglobalshortcutsrc');

  static String get _kdeDesktopFile =>
      p.join(_home, '.local', 'share', 'kglobalaccel', 'yalin.desktop');

  static String _kdeExecCommand() {
    final exe = Platform.resolvedExecutable.trim();
    if (exe.isEmpty) return 'yalin';
    return exe.contains(' ') ? '"$exe"' : exe;
  }

  static Future<String?> _kdeTool() async {
    if (await SystemHelper.commandExists('kwriteconfig6')) {
      return 'kwriteconfig6';
    }
    if (await SystemHelper.commandExists('kwriteconfig5')) {
      return 'kwriteconfig5';
    }
    return null;
  }

  static bool _kdeConfigured(String binding) {
    try {
      if (!File(_kdeDesktopFile).existsSync()) return false;
      final f = File(_kdeConfigFile);
      if (!f.existsSync()) return false;
      final text = f.readAsStringSync();
      var idx = text.indexOf('[services][$_kdeGroup]');
      if (idx < 0) idx = text.indexOf('[$_kdeGroup]');
      if (idx < 0) return false;
      final end = text.indexOf('\n[', idx + 1);
      final section = end < 0 ? text.substring(idx) : text.substring(idx, end);
      return section.contains('_launch=') &&
          section.contains(kdeBinding(binding));
    } catch (_) {
      return false;
    }
  }

  static Future<bool> _kdeApply(String binding, String cmd) async {
    try {
      final exe = _kdeExecCommand();
      final desktop = File(_kdeDesktopFile);
      await desktop.parent.create(recursive: true);
      await desktop.writeAsString(
        '[Desktop Entry]\n'
        'Type=Application\n'
        'Name=Yalın\n'
        'Exec=$exe\n'
        'X-KDE-GlobalAccel-CommandShortcut=true\n'
        'StartupNotify=false\n'
        'NoDisplay=true\n',
      );
      final value = '${kdeBinding(binding)},${kdeBinding(binding)},Yalın';
      final tool = await _kdeTool();
      var ok = false;
      if (tool != null) {
        ok = await _runOk(tool, [
          '--file',
          'kglobalshortcutsrc',
          '--group',
          'services',
          '--group',
          _kdeGroup,
          '--key',
          '_launch',
          value,
        ]);
      }
      if (!ok) {
        // Repli : modification directe du fichier kglobalshortcutsrc.
        final f = File(_kdeConfigFile);
        await f.parent.create(recursive: true);
        final existing = await f.exists() ? await f.readAsString() : '';
        await f.writeAsString(
          _setIniSectionValue(
            existing,
            'services][$_kdeGroup',
            '_launch',
            value,
          ),
        );
        ok = true;
      }
      // Recharge les raccourcis (échecs ignorés : certains bureaux
      // appliquent le changement à la prochaine connexion).
      for (final toolName in ['qdbus6', 'qdbus']) {
        if (await SystemHelper.commandExists(toolName)) {
          await SystemHelper.hostRun(toolName, [
            'org.kde.kglobalaccel',
            '/kglobalaccel',
            'org.kde.KGlobalAccel.reloadConfiguration',
          ]);
          break;
        }
      }
      for (final toolName in ['kbuildsycoca6', 'kbuildsycoca5']) {
        if (await SystemHelper.commandExists(toolName)) {
          await SystemHelper.hostRun(toolName, []);
          break;
        }
      }
      return ok;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> _kdeRemove() async {
    try {
      final desktop = File(_kdeDesktopFile);
      if (await desktop.exists()) await desktop.delete();
      final tool = await _kdeTool();
      var ok = false;
      if (tool != null) {
        ok = await _runOk(tool, [
          '--file',
          'kglobalshortcutsrc',
          '--group',
          'services',
          '--group',
          _kdeGroup,
          '--key',
          '_launch',
          '--delete',
        ]);
      }
      final f = File(_kdeConfigFile);
      if (await f.exists()) {
        final existing = await f.readAsString();
        final updated = _removeIniSections(
          existing,
          (name) => name == 'services][$_kdeGroup' || name == _kdeGroup,
        );
        if (updated != existing) await f.writeAsString(updated);
        ok = true;
      }
      for (final toolName in ['qdbus6', 'qdbus']) {
        if (await SystemHelper.commandExists(toolName)) {
          await SystemHelper.hostRun(toolName, [
            'org.kde.kglobalaccel',
            '/kglobalaccel',
            'org.kde.KGlobalAccel.reloadConfiguration',
          ]);
          break;
        }
      }
      return ok;
    } catch (_) {
      return false;
    }
  }

  /// Met à jour une clé dans une section INI (ex: `[services][yalin.desktop]`).
  static String _setIniSectionValue(
    String content,
    String group,
    String key,
    String value,
  ) {
    final sectionHeader = '[$group]';
    final lines = content.isEmpty ? <String>[] : content.split('\n');
    var start = lines.indexWhere((l) => l.trim() == sectionHeader);
    if (start < 0) {
      final out = <String>[...lines];
      if (out.isNotEmpty && out.last.trim().isNotEmpty) out.add('');
      out.add(sectionHeader);
      out.add('$key=$value');
      return out.join('\n');
    }
    var end = start + 1;
    while (end < lines.length &&
        !(lines[end].trim().startsWith('[') && lines[end].trim().endsWith(']'))) {
      end++;
    }
    var found = false;
    for (var i = start + 1; i < end; i++) {
      if (lines[i].trimLeft().startsWith('$key=')) {
        lines[i] = '$key=$value';
        found = true;
        break;
      }
    }
    if (!found) lines.insert(start + 1, '$key=$value');
    return lines.join('\n');
  }

  // --- API publique ----------------------------------------------------------

  static Future<String?> _savedBinding() async {
    final v = await AppDatabase.instance.getSetting(_settingBinding);
    return (v == null || v.trim().isEmpty) ? null : v.trim();
  }

  static Future<String?> _savedBackendName() =>
      AppDatabase.instance.getSetting(_settingBackend);

  static Future<bool> _configuredFor(
    ShortcutBackend backend,
    String binding,
  ) async {
    switch (backend) {
      case ShortcutBackend.gnome:
        return _gnomeIsEnabled();
      case ShortcutBackend.cinnamon:
        return _cinnamonIsEnabled();
      case ShortcutBackend.mate:
        return (await _mateActiveBinding()) != null;
      case ShortcutBackend.xfce:
        return _xfceConfigured(binding);
      case ShortcutBackend.lxqt:
        return _lxqtConfigured(binding);
      case ShortcutBackend.kde:
        return _kdeConfigured(binding);
      case ShortcutBackend.none:
        return false;
    }
  }

  static Future<String?> currentBinding() async {
    final backend = await detectBackend();
    final saved = await _savedBinding();
    final savedName = await _savedBackendName();
    if (saved != null && savedName == backend.name) return saved;
    // Ancien réglage GNOME enregistré avant cette version.
    if (backend == ShortcutBackend.gnome) return _gnomeActiveBinding();
    return saved;
  }

  static Future<bool> isEnabled() async {
    final backend = await detectBackend();
    if (backend == ShortcutBackend.none) return false;
    final saved = await _savedBinding();
    final savedName = await _savedBackendName();
    if (saved != null && savedName == backend.name) {
      return _configuredFor(backend, saved);
    }
    // Ancien réglage GNOME enregistré avant cette version.
    if (backend == ShortcutBackend.gnome) return _gnomeIsEnabled();
    return false;
  }

  static Future<bool> apply(String binding, {String? command}) async {
    if (binding.trim().isEmpty) return false;
    final backend = await detectBackend();
    if (backend == ShortcutBackend.none) return false;
    final cmd = (command != null && command.trim().isNotEmpty)
        ? command.trim()
        : await _command();
    if (cmd == null || cmd.isEmpty) return false;
    var ok = false;
    try {
      switch (backend) {
        case ShortcutBackend.gnome:
          ok = await _gnomeApply(binding, cmd);
        case ShortcutBackend.cinnamon:
          ok = await _cinnamonApply(binding, cmd);
        case ShortcutBackend.mate:
          ok = await _mateApply(binding, cmd);
        case ShortcutBackend.xfce:
          ok = await _xfceApply(binding, cmd);
        case ShortcutBackend.lxqt:
          ok = await _lxqtApply(binding, cmd);
        case ShortcutBackend.kde:
          ok = await _kdeApply(binding, cmd);
        case ShortcutBackend.none:
          ok = false;
      }
      if (ok) {
        await AppDatabase.instance.setSetting(_settingBinding, binding);
        await AppDatabase.instance.setSetting(_settingBackend, backend.name);
      }
    } catch (_) {
      ok = false;
    }
    return ok;
  }

  static Future<bool> remove() async {
    final backend = await detectBackend();
    final saved = await _savedBinding();
    final savedName = await _savedBackendName();
    ShortcutBackend target = backend;
    for (final b in ShortcutBackend.values) {
      if (b.name == savedName) target = b;
    }
    var ok = true;
    try {
      switch (target) {
        case ShortcutBackend.gnome:
          ok = await _gnomeRemove();
        case ShortcutBackend.cinnamon:
          ok = await _cinnamonRemove();
        case ShortcutBackend.mate:
          ok = await _mateRemove();
        case ShortcutBackend.xfce:
          if (saved != null) ok = await _xfceRemove(saved);
        case ShortcutBackend.lxqt:
          if (saved != null) ok = await _lxqtRemove(saved);
        case ShortcutBackend.kde:
          ok = await _kdeRemove();
        case ShortcutBackend.none:
          ok = false;
      }
    } catch (_) {
      ok = false;
    }
    try {
      await AppDatabase.instance.setSetting(_settingBinding, '');
      await AppDatabase.instance.setSetting(_settingBackend, '');
    } catch (_) {}
    return ok;
  }
}
