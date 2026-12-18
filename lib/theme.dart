part of 'main.dart';

// ---------------------------------------------------------------------------
// Thèmes de Yalın : thèmes intégrés (turquoise par défaut, aigue-marine,
// noir, sombre, océan, émeraude, améthyste, ambre, rubis, rose) et thèmes
// personnalisés enregistrés dans la base (settings).
// ---------------------------------------------------------------------------

class YalinTheme {
  final String id;
  final String name;
  final Color background;
  final Color container;
  final Color surface;
  final Color accent;
  final Color onAccent;
  final Color textPrimary;
  final Color textSecondary;
  final Color divider;
  final Color danger;
  final Color warning;
  final bool custom;

  const YalinTheme({
    required this.id,
    required this.name,
    required this.background,
    required this.container,
    required this.surface,
    required this.accent,
    required this.onAccent,
    required this.textPrimary,
    required this.textSecondary,
    required this.divider,
    this.danger = const Color(0xFFFF6B6B),
    this.warning = const Color(0xFFFFB74D),
    this.custom = false,
  });

  static const YalinTheme turquoise = YalinTheme(
    id: 'turquoise',
    name: 'Turquoise',
    background: Color(0xFF101314),
    container: Color(0xFF191F21),
    surface: Color(0xFF222B2E),
    accent: Color(0xFF40E0D0),
    onAccent: Color(0xFF06201E),
    textPrimary: Color(0xFFECF3F2),
    textSecondary: Color(0xFF93A5A3),
    divider: Color(0xFF2A3538),
  );

  static const YalinTheme aquamarine = YalinTheme(
    id: 'aquamarine',
    name: 'Aigue-marine',
    background: Color(0xFF081413),
    container: Color(0xFF102221),
    surface: Color(0xFF17302D),
    accent: Color(0xFF7FFFD4),
    onAccent: Color(0xFF03241D),
    textPrimary: Color(0xFFEAFBF7),
    textSecondary: Color(0xFF8DB8B0),
    divider: Color(0xFF1E3A36),
  );

  static const YalinTheme black = YalinTheme(
    id: 'black',
    name: 'Noir',
    background: Color(0xFF000000),
    container: Color(0xFF0B0B0B),
    surface: Color(0xFF151515),
    accent: Color(0xFFE8E8E8),
    onAccent: Color(0xFF0A0A0A),
    textPrimary: Color(0xFFF5F5F5),
    textSecondary: Color(0xFF9E9E9E),
    divider: Color(0xFF232323),
  );

  static const YalinTheme dark = YalinTheme(
    id: 'dark',
    name: 'Sombre',
    background: Color(0xFF12141A),
    container: Color(0xFF1C202A),
    surface: Color(0xFF272C39),
    accent: Color(0xFF8AB4F8),
    onAccent: Color(0xFF0A1324),
    textPrimary: Color(0xFFF1F4F9),
    textSecondary: Color(0xFF99A4B6),
    divider: Color(0xFF2E3546),
  );

  static const YalinTheme ocean = YalinTheme(
    id: 'ocean',
    name: 'Océan',
    background: Color(0xFF07111C),
    container: Color(0xFF0E1D2F),
    surface: Color(0xFF162B44),
    accent: Color(0xFF38BDF8),
    onAccent: Color(0xFF04202F),
    textPrimary: Color(0xFFEAF5FF),
    textSecondary: Color(0xFF8CAAC8),
    divider: Color(0xFF1D3554),
  );

  static const YalinTheme emerald = YalinTheme(
    id: 'emerald',
    name: 'Émeraude',
    background: Color(0xFF091511),
    container: Color(0xFF10221B),
    surface: Color(0xFF173126),
    accent: Color(0xFF34D399),
    onAccent: Color(0xFF042116),
    textPrimary: Color(0xFFE9F9F1),
    textSecondary: Color(0xFF88B59F),
    divider: Color(0xFF1E3A2E),
  );

  static const YalinTheme amethyst = YalinTheme(
    id: 'amethyst',
    name: 'Améthyste',
    background: Color(0xFF120F1C),
    container: Color(0xFF1C1730),
    surface: Color(0xFF282046),
    accent: Color(0xFFA78BFA),
    onAccent: Color(0xFF150A33),
    textPrimary: Color(0xFFF2EEFF),
    textSecondary: Color(0xFFA79BC7),
    divider: Color(0xFF2D2550),
  );

  static const YalinTheme amber = YalinTheme(
    id: 'amber',
    name: 'Ambre',
    background: Color(0xFF17120C),
    container: Color(0xFF241C12),
    surface: Color(0xFF33281A),
    accent: Color(0xFFF5A524),
    onAccent: Color(0xFF2A1600),
    textPrimary: Color(0xFFFFF6E8),
    textSecondary: Color(0xFFC2AD8C),
    divider: Color(0xFF3C3020),
  );

  static const YalinTheme ruby = YalinTheme(
    id: 'ruby',
    name: 'Rubis',
    background: Color(0xFF190D11),
    container: Color(0xFF27161C),
    surface: Color(0xFF382129),
    accent: Color(0xFFFB7185),
    onAccent: Color(0xFF2C0710),
    textPrimary: Color(0xFFFFF0F3),
    textSecondary: Color(0xFFC79AA4),
    divider: Color(0xFF42252E),
  );

  static const YalinTheme rose = YalinTheme(
    id: 'rose',
    name: 'Rose',
    background: Color(0xFF181016),
    container: Color(0xFF251A23),
    surface: Color(0xFF352533),
    accent: Color(0xFFF472B6),
    onAccent: Color(0xFF2A0718),
    textPrimary: Color(0xFFFFF0F8),
    textSecondary: Color(0xFFC49AB4),
    divider: Color(0xFF3F2A3B),
  );

  static const YalinTheme light = YalinTheme(
    id: 'light',
    name: 'Clair',
    background: Color(0xFFF4F7F8),
    container: Color(0xFFFFFFFF),
    surface: Color(0xFFE6ECEE),
    accent: Color(0xFF0E9F92),
    onAccent: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF16211F),
    textSecondary: Color(0xFF5D6E6C),
    divider: Color(0xFFD3DDE0),
    danger: Color(0xFFD64545),
    warning: Color(0xFFB26A00),
  );

  static const List<YalinTheme> presets = [
    turquoise,
    aquamarine,
    black,
    dark,
    ocean,
    emerald,
    amethyst,
    amber,
    ruby,
    rose,
    light,
  ];

  /// Vrai si le fond du thème est clair (texte et composants sombres).
  bool get isLight => background.computeLuminance() > 0.45;

  /// Crée un thème personnalisé à partir de 4 couleurs choisies par
  /// l'utilisateur ; les autres teintes sont dérivées automatiquement.
  factory YalinTheme.createCustom({
    required String id,
    required String name,
    required Color background,
    required Color container,
    required Color accent,
    required Color textPrimary,
  }) {
    final surface = Color.lerp(container, accent, 0.08)!;
    final textSecondary = Color.lerp(textPrimary, background, 0.42)!;
    final divider = Color.lerp(container, textPrimary, 0.14)!;
    final onAccent = accent.computeLuminance() > 0.42
        ? const Color(0xFF07110F)
        : const Color(0xFFFFFFFF);
    return YalinTheme(
      id: id,
      name: name,
      background: background,
      container: container,
      surface: surface,
      accent: accent,
      onAccent: onAccent,
      textPrimary: textPrimary,
      textSecondary: textSecondary,
      divider: divider,
      danger: const Color(0xFFFF6B6B),
      warning: const Color(0xFFFFB74D),
      custom: true,
    );
  }

  YalinTheme copyWith({String? name, Color? background, Color? container, Color? accent, Color? textPrimary}) {
    if (!custom) return this;
    return YalinTheme.createCustom(
      id: id,
      name: name ?? this.name,
      background: background ?? this.background,
      container: container ?? this.container,
      accent: accent ?? this.accent,
      textPrimary: textPrimary ?? this.textPrimary,
    );
  }

  Map<String, Object?> toJson() => {
        'id': id,
        'name': name,
        'background': background.toARGB32(),
        'container': container.toARGB32(),
        'surface': surface.toARGB32(),
        'accent': accent.toARGB32(),
        'onAccent': onAccent.toARGB32(),
        'textPrimary': textPrimary.toARGB32(),
        'textSecondary': textSecondary.toARGB32(),
        'divider': divider.toARGB32(),
        'danger': danger.toARGB32(),
        'warning': warning.toARGB32(),
      };

  factory YalinTheme.fromJson(Map<String, dynamic> json) {
    Color c(Object? v, Color fallback) => v is int ? Color(v) : fallback;
    return YalinTheme(
      id: json['id'] as String? ?? 'custom',
      name: json['name'] as String? ?? 'Personnalisé',
      background: c(json['background'], turquoise.background),
      container: c(json['container'], turquoise.container),
      surface: c(json['surface'], turquoise.surface),
      accent: c(json['accent'], turquoise.accent),
      onAccent: c(json['onAccent'], turquoise.onAccent),
      textPrimary: c(json['textPrimary'], turquoise.textPrimary),
      textSecondary: c(json['textSecondary'], turquoise.textSecondary),
      divider: c(json['divider'], turquoise.divider),
      danger: c(json['danger'], turquoise.danger),
      warning: c(json['warning'], turquoise.warning),
      custom: true,
    );
  }

  /// Applique ce thème à l'ensemble des composants Material.
  ThemeData toThemeData() {
    final brightness = isLight ? Brightness.light : Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: brightness,
    ).copyWith(
      primary: accent,
      onPrimary: onAccent,
      secondary: accent,
      onSecondary: onAccent,
      surface: container,
      onSurface: textPrimary,
      surfaceContainerHighest: surface,
      surfaceContainer: container,
      outline: divider,
      error: danger,
      onError: Colors.white,
    );
    final baseText = (isLight ? ThemeData.light() : ThemeData.dark())
        .textTheme
        .apply(
          bodyColor: textPrimary,
          displayColor: textPrimary,
        );
    return ThemeData(
      brightness: brightness,
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      dividerColor: divider,
      primaryColor: accent,
      splashFactory: InkRipple.splashFactory,
      textTheme: baseText,
      iconTheme: IconThemeData(color: textSecondary),
      appBarTheme: AppBarThemeData(
        backgroundColor: container,
        foregroundColor: textPrimary,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: container,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: divider),
        ),
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
        contentTextStyle: TextStyle(color: textSecondary, fontSize: 13),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: surface,
        hintStyle: TextStyle(color: textSecondary, fontSize: 13.5),
        labelStyle: TextStyle(color: textSecondary),
        prefixIconColor: textSecondary,
        suffixIconColor: textSecondary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: accent, width: 1.6),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: onAccent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textPrimary,
          side: BorderSide(color: divider),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      listTileTheme: ListTileThemeData(
        textColor: textPrimary,
        iconColor: textSecondary,
        titleTextStyle: TextStyle(color: textPrimary, fontSize: 14, fontWeight: FontWeight.w500),
        subtitleTextStyle: TextStyle(color: textSecondary, fontSize: 12),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: container,
        selectedColor: accent.withValues(alpha: 0.18),
        checkmarkColor: accent,
        labelStyle: TextStyle(color: textPrimary, fontSize: 12.5),
        side: BorderSide(color: divider),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? accent : textSecondary,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? accent.withValues(alpha: 0.45)
              : surface,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? accent : Colors.transparent,
        ),
        checkColor: WidgetStatePropertyAll(onAccent),
        side: BorderSide(color: divider, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surface,
        contentTextStyle: TextStyle(color: textPrimary, fontSize: 13),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: divider),
        ),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: divider),
        ),
        textStyle: TextStyle(color: textPrimary, fontSize: 12),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: container,
        surfaceTintColor: Colors.transparent,
        textStyle: TextStyle(color: textPrimary, fontSize: 13),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: divider),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: accent),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: accent,
        selectionColor: accent.withValues(alpha: 0.3),
        selectionHandleColor: accent,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(textSecondary.withValues(alpha: 0.35)),
        radius: const Radius.circular(8),
        thickness: const WidgetStatePropertyAll(6),
      ),
    );
  }
}

/// Thème actif de l'application (mis à jour en direct par Paramètres).
final ValueNotifier<YalinTheme> appTheme =
    ValueNotifier<YalinTheme>(YalinTheme.turquoise);

/// Échelle des bannières dans la liste et la bibliothèque (0.85, 1.0, 1.25).
final ValueNotifier<double> appBannerScale = ValueNotifier<double>(1.0);

/// Convertit le réglage 'banner_size' en échelle d'affichage.
double bannerScaleFor(String? size) {
  switch (size) {
    case 'small':
      return 0.85;
    case 'large':
      return 1.25;
    default:
      return 1.0;
  }
}

/// Chargement, sélection et sauvegarde des thèmes (intégrés et
/// personnalisés) dans la table `settings` de la base SQLite.
class ThemeController {
  static const String _selectedKey = 'theme_id';
  static const String _customKey = 'custom_themes';
  static const String _bannerSizeKey = 'banner_size';

  static List<YalinTheme> _customThemes = [];
  static String _bannerSize = 'normal';

  /// Taille enregistrée des bannières : 'small', 'normal' ou 'large'.
  static String get bannerSize => _bannerSize;

  static List<YalinTheme> get customThemes => List.unmodifiable(_customThemes);
  static List<YalinTheme> get allThemes => [...YalinTheme.presets, ..._customThemes];

  static YalinTheme byId(String? id) {
    for (final t in allThemes) {
      if (t.id == id) return t;
    }
    return YalinTheme.turquoise;
  }

  static Future<void> load() async {
    final db = AppDatabase.instance;
    final raw = await db.getSetting(_customKey);
    _customThemes = _parseCustom(raw);
    final id = await db.getSetting(_selectedKey);
    appTheme.value = byId(id);
    final size = await db.getSetting(_bannerSizeKey);
    _bannerSize = _normalizeBannerSize(size);
    appBannerScale.value = bannerScaleFor(_bannerSize);
  }

  static String _normalizeBannerSize(String? size) {
    if (size == 'small' || size == 'large' || size == 'normal') return size!;
    return 'normal';
  }

  /// Enregistre et applique la taille des bannières.
  static Future<void> setBannerSize(String size) async {
    _bannerSize = _normalizeBannerSize(size);
    appBannerScale.value = bannerScaleFor(_bannerSize);
    await AppDatabase.instance.setSetting(_bannerSizeKey, _bannerSize);
  }

  /// Applique une couleur d'accent rapide : met à jour le thème personnalisé
  /// actif, ou crée un thème personnalisé à partir du thème intégré actif.
  static Future<YalinTheme> applyAccent(Color accent, {String? name}) async {
    final current = appTheme.value;
    if (current.custom) {
      final updated = current.copyWith(accent: accent);
      await saveCustom(updated);
      return updated;
    }
    final created = YalinTheme.createCustom(
      id: 'custom-${DateTime.now().millisecondsSinceEpoch}',
      name: name ?? 'Personnalisé ${colorToHex(accent)}',
      background: current.background,
      container: current.container,
      accent: accent,
      textPrimary: current.textPrimary,
    );
    await saveCustom(created);
    return created;
  }

  static List<YalinTheme> _parseCustom(String? raw) {
    if (raw == null || raw.trim().isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      final out = <YalinTheme>[];
      for (final item in decoded) {
        if (item is Map) {
          out.add(YalinTheme.fromJson(Map<String, dynamic>.from(item)));
        }
      }
      return out;
    } catch (_) {
      return [];
    }
  }

  static Future<void> select(YalinTheme theme) async {
    appTheme.value = theme;
    await AppDatabase.instance.setSetting(_selectedKey, theme.id);
  }

  static Future<void> saveCustom(YalinTheme theme) async {
    final idx = _customThemes.indexWhere((t) => t.id == theme.id);
    if (idx == -1) {
      _customThemes = [..._customThemes, theme];
    } else {
      _customThemes = [..._customThemes]..[idx] = theme;
    }
    await _persistCustom();
    await select(theme);
  }

  static Future<void> deleteCustom(String id) async {
    _customThemes = _customThemes.where((t) => t.id != id).toList();
    await _persistCustom();
    if (appTheme.value.id == id) {
      await select(YalinTheme.turquoise);
    }
  }

  static Future<void> _persistCustom() async {
    final json = jsonEncode(_customThemes.map((t) => t.toJson()).toList());
    await AppDatabase.instance.setSetting(_customKey, json);
  }
}

/// Nom traduit d'un thème intégré ; nom libre pour un thème personnalisé.
String themeDisplayName(YalinTheme t, AppLocalizations l) {
  switch (t.id) {
    case 'turquoise':
      return l.themeNameTurquoise;
    case 'aquamarine':
      return l.themeNameAquamarine;
    case 'black':
      return l.themeNameBlack;
    case 'dark':
      return l.themeNameDark;
    case 'ocean':
      return l.themeNameOcean;
    case 'emerald':
      return l.themeNameEmerald;
    case 'amethyst':
      return l.themeNameAmethyst;
    case 'amber':
      return l.themeNameAmber;
    case 'ruby':
      return l.themeNameRuby;
    case 'rose':
      return l.themeNameRose;
    case 'light':
      return l.themeNameLight;
    default:
      return t.name;
  }
}

// ---------------------------------------------------------------------------
// Couleurs : conversions hexadécimales et sélecteur (TLS + code hex)
// ---------------------------------------------------------------------------

String colorToHex(Color c) {
  final argb = c.toARGB32();
  final rgb = argb & 0xFFFFFF;
  return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
}

Color? colorFromHex(String text) {
  var s = text.trim();
  if (s.startsWith('#')) s = s.substring(1);
  if (s.length == 3) {
    s = s.split('').map((ch) => '$ch$ch').join();
  }
  if (s.length != 6) return null;
  final value = int.tryParse(s, radix: 16);
  if (value == null) return null;
  return Color(0xFF000000 | value);
}

const List<Color> kBackgroundSuggestions = [
  Color(0xFF000000),
  Color(0xFF0A0F14),
  Color(0xFF0F1418),
  Color(0xFF121212),
  Color(0xFF14161C),
  Color(0xFF101B16),
  Color(0xFF17120C),
  Color(0xFF190D11),
  Color(0xFF181016),
  Color(0xFF120F1C),
  Color(0xFF0A1414),
  Color(0xFF0C1624),
];

const List<Color> kContainerSuggestions = [
  Color(0xFF101010),
  Color(0xFF171B1E),
  Color(0xFF1E1E1E),
  Color(0xFF1E222C),
  Color(0xFF14231F),
  Color(0xFF241C12),
  Color(0xFF27161C),
  Color(0xFF1C1730),
  Color(0xFF11201F),
  Color(0xFF162B44),
  Color(0xFF252A2E),
  Color(0xFF0F1E30),
];

const List<Color> kAccentSuggestions = [
  Color(0xFF40E0D0),
  Color(0xFF7FFFD4),
  Color(0xFF22D3EE),
  Color(0xFF60A5FA),
  Color(0xFF818CF8),
  Color(0xFFA78BFA),
  Color(0xFFF472B6),
  Color(0xFFFB7185),
  Color(0xFFF87171),
  Color(0xFFFB923C),
  Color(0xFFF5A524),
  Color(0xFFFACC15),
  Color(0xFFA3E635),
  Color(0xFF4ADE80),
  Color(0xFF34D399),
  Color(0xFF2DD4BF),
];

const List<Color> kTextSuggestions = [
  Color(0xFFFFFFFF),
  Color(0xFFF5F7FA),
  Color(0xFFECECEC),
  Color(0xFFEAFBF7),
  Color(0xFFE8F0FF),
  Color(0xFFFFF6E8),
  Color(0xFFF2EEFF),
  Color(0xFFD8DEE9),
  Color(0xFFB8C2CC),
  Color(0xFFF1F4F9),
  Color(0xFFE9F9F1),
  Color(0xFFFFF0F3),
];

Future<Color?> showThemeColorPicker(
  BuildContext context, {
  required String title,
  required Color initial,
  required List<Color> suggestions,
}) {
  return showDialog<Color>(
    context: context,
    builder: (_) => _ThemeColorPickerDialog(
      title: title,
      initial: initial,
      suggestions: suggestions,
    ),
  );
}

class _ThemeColorPickerDialog extends StatefulWidget {
  final String title;
  final Color initial;
  final List<Color> suggestions;
  const _ThemeColorPickerDialog({
    required this.title,
    required this.initial,
    required this.suggestions,
  });

  @override
  State<_ThemeColorPickerDialog> createState() => _ThemeColorPickerDialogState();
}

class _ThemeColorPickerDialogState extends State<_ThemeColorPickerDialog> {
  late HSVColor _hsv;
  late final TextEditingController _hex;
  bool _syncing = false;

  @override
  void initState() {
    super.initState();
    _hsv = HSVColor.fromColor(widget.initial);
    _hex = TextEditingController(text: colorToHex(widget.initial));
  }

  @override
  void dispose() {
    _hex.dispose();
    super.dispose();
  }

  void _setColor(Color c) {
    setState(() {
      _hsv = HSVColor.fromColor(c);
      _syncing = true;
      _hex.text = colorToHex(c);
      _syncing = false;
    });
  }

  void _setHsv(HSVColor hsv) {
    setState(() => _hsv = hsv);
    _syncing = true;
    _hex.text = colorToHex(hsv.toColor());
    _syncing = false;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final color = _hsv.toColor();
    return AlertDialog(
      title: Text(
        widget.title,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
      ),
      content: SizedBox(
        width: 380,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 54,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: YalinColors.divider),
                ),
                alignment: Alignment.center,
                child: Text(
                  colorToHex(color),
                  style: TextStyle(
                    color: color.computeLuminance() > 0.5
                        ? const Color(0xFF101010)
                        : Colors.white,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(l.themeHue, style: TextStyle(color: YalinColors.textSecondary, fontSize: 12)),
              Slider(
                value: _hsv.hue.clamp(0, 360).toDouble(),
                min: 0,
                max: 360,
                activeColor: color,
                onChanged: (v) => _setHsv(_hsv.withHue(v)),
              ),
              Text(l.themeSaturation, style: TextStyle(color: YalinColors.textSecondary, fontSize: 12)),
              Slider(
                value: _hsv.saturation.clamp(0, 1).toDouble(),
                activeColor: color,
                onChanged: (v) => _setHsv(_hsv.withSaturation(v)),
              ),
              Text(l.themeBrightness, style: TextStyle(color: YalinColors.textSecondary, fontSize: 12)),
              Slider(
                value: _hsv.value.clamp(0, 1).toDouble(),
                activeColor: color,
                onChanged: (v) => _setHsv(_hsv.withValue(v)),
              ),
              const SizedBox(height: 4),
              TextField(
                controller: _hex,
                style: TextStyle(color: YalinColors.textPrimary, fontFamily: 'monospace'),
                decoration: InputDecoration(labelText: l.themeHexLabel),
                onChanged: (text) {
                  if (_syncing) return;
                  final parsed = colorFromHex(text);
                  if (parsed != null) {
                    setState(() => _hsv = HSVColor.fromColor(parsed));
                  }
                },
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  for (final c in widget.suggestions)
                    InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => _setColor(c),
                      child: Container(
                        width: 30,
                        height: 26,
                        decoration: BoxDecoration(
                          color: c,
                          borderRadius: BorderRadius.circular(7),
                          border: Border.all(
                            color: colorToHex(c) == colorToHex(color)
                                ? YalinColors.accent
                                : YalinColors.divider,
                            width: colorToHex(c) == colorToHex(color) ? 2 : 1,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(color),
          child: Text(l.validate),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Éditeur de thème personnalisé (nom + 4 couleurs + aperçu en direct)
// ---------------------------------------------------------------------------

Future<YalinTheme?> showThemeEditorDialog(
  BuildContext context, {
  YalinTheme? existing,
}) {
  return showDialog<YalinTheme>(
    context: context,
    builder: (_) => _ThemeEditorDialog(existing: existing),
  );
}

class _ThemeEditorDialog extends StatefulWidget {
  final YalinTheme? existing;
  const _ThemeEditorDialog({this.existing});

  @override
  State<_ThemeEditorDialog> createState() => _ThemeEditorDialogState();
}

class _ThemeEditorDialogState extends State<_ThemeEditorDialog> {
  late final TextEditingController _name;
  late Color _background;
  late Color _container;
  late Color _accent;
  late Color _text;
  bool _nameError = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _name = TextEditingController(text: e?.name ?? '');
    _background = e?.background ?? const Color(0xFF121212);
    _container = e?.container ?? const Color(0xFF1E1E1E);
    _accent = e?.accent ?? YalinTheme.turquoise.accent;
    _text = e?.textPrimary ?? const Color(0xFFECECEC);
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  YalinTheme get _previewTheme => YalinTheme.createCustom(
        id: widget.existing?.id ?? 'preview',
        name: _name.text.trim().isEmpty ? 'Aperçu' : _name.text.trim(),
        background: _background,
        container: _container,
        accent: _accent,
        textPrimary: _text,
      );

  Widget _colorRow(
    String label,
    Color color,
    ValueChanged<Color> onChanged,
    List<Color> suggestions,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 13),
            ),
          ),
          Text(
            colorToHex(color),
            style: TextStyle(
              color: YalinColors.textSecondary,
              fontSize: 12,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () async {
              final picked = await showThemeColorPicker(
                context,
                title: label,
                initial: color,
                suggestions: suggestions,
              );
              if (picked != null) onChanged(picked);
            },
            child: Container(
              width: 36,
              height: 28,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(color: YalinColors.divider),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final preview = _previewTheme;
    return AlertDialog(
      title: Text(
        widget.existing == null ? l.themeEditorTitleNew : l.themeEditorTitleEdit,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
      ),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _name,
                autofocus: true,
                style: TextStyle(color: YalinColors.textPrimary),
                decoration: InputDecoration(
                  labelText: l.themeNameLabel,
                  errorText: _nameError ? l.themeNameRequired : null,
                ),
                onChanged: (_) => setState(() => _nameError = false),
              ),
              const SizedBox(height: 14),
              Text(
                l.themePreview.toUpperCase(),
                style: TextStyle(
                  color: YalinColors.accent,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: preview.background,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: preview.divider),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: preview.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Yalın',
                          style: TextStyle(
                            color: preview.accent,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: preview.container,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: preview.divider),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: preview.surface,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: preview.divider),
                            ),
                            child: Icon(
                              Icons.play_arrow_rounded,
                              color: preview.accent,
                              size: 19,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 7,
                                  width: 130,
                                  decoration: BoxDecoration(
                                    color: preview.textPrimary.withValues(alpha: 0.85),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  height: 6,
                                  width: 85,
                                  decoration: BoxDecoration(
                                    color: preview.textSecondary.withValues(alpha: 0.8),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: preview.accent,
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              l.launchTooltip,
                              style: TextStyle(
                                color: preview.onAccent,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              _colorRow(
                l.themeColorBackground,
                _background,
                (c) => setState(() => _background = c),
                kBackgroundSuggestions,
              ),
              _colorRow(
                l.themeColorContainer,
                _container,
                (c) => setState(() => _container = c),
                kContainerSuggestions,
              ),
              _colorRow(
                l.themeColorAccent,
                _accent,
                (c) => setState(() => _accent = c),
                kAccentSuggestions,
              ),
              _colorRow(
                l.themeColorText,
                _text,
                (c) => setState(() => _text = c),
                kTextSuggestions,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
        FilledButton(
          onPressed: () {
            final name = _name.text.trim();
            if (name.isEmpty) {
              setState(() => _nameError = true);
              return;
            }
            final id = widget.existing?.id ??
                'custom-${DateTime.now().millisecondsSinceEpoch}';
            Navigator.of(context).pop(
              YalinTheme.createCustom(
                id: id,
                name: name,
                background: _background,
                container: _container,
                accent: _accent,
                textPrimary: _text,
              ),
            );
          },
          child: Text(l.save),
        ),
      ],
    );
  }
}
