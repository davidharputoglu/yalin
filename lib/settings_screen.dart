part of 'main.dart';

// ---------------------------------------------------------------------------
// Écran de paramètres complet : navigation par sections à gauche, contenu à
// droite. Tous les réglages sont enregistrés immédiatement.
// ---------------------------------------------------------------------------
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _section = 0;
  bool _loaded = false;
  String _language = 'system';
  bool _shTerminal = false;
  bool _shTermInDir = true;
  bool _autoBanner = true;
  bool _checkUpdates = true;
  String? _qbasicExe; // QBASIC.EXE / QB.EXE enregistré, ou null
  String? _dosbox; // DOSBox détecté (dosbox-staging, dosbox...), ou null
  bool _gogLoggedIn = false;
  String? _gogVersion;
  SteamAccount? _steamAccount;
  String? _epicAccount;
  String? _itchAccount;
  bool _eaInstalled = false;
  bool _ubisoftInstalled = false;
  // Fonctions activées par l'utilisateur (désactivées par défaut).
  bool _steamAuto = false;
  bool _epicAuto = false;
  bool _featurePlaytime = false;
  bool _featureSaves = false;
  bool _featureGamepad = false;
  bool _featureGamepadNav = false;
  bool _featurePerf = false;
  bool _featureUpdates = false;
  bool _syncingGames = false;
  List<DetectedEmulator> _emulators = const [];
  bool _scanningEmulators = false;
  bool _shortcutSupported = false;
  bool _shortcutEnabled = false;
  String? _shortcutBinding;
  final TextEditingController _rawgController = TextEditingController();
  final TextEditingController _itchKeyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _rawgController.dispose();
    _itchKeyController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final db = AppDatabase.instance;
    _language = await db.getSetting('language') ?? 'system';
    _shTerminal = (await db.getSetting('sh_terminal')) == 'true';
    _shTermInDir = (await db.getSetting('sh_term_in_dir')) != 'false';
    _autoBanner = (await db.getSetting('auto_banner')) != 'false';
    _checkUpdates = (await db.getSetting('check_updates')) != 'false';
    _rawgController.text = await db.getSetting('rawg_api_key') ?? '';
    _qbasicExe = await QBasicHelper.installedExeName();
    _dosbox = await DosHelper.findDosbox();
    _gogLoggedIn = await GogHelper.isLoggedIn();
    _gogVersion = await GogHelper.installedVersion();
    _steamAccount = await SteamAccountHelper.load();
    _epicAccount = await EpicHelper.accountName();
    _itchAccount = await ItchHelper.accountName();
    _eaInstalled = (await EaHelper.findLauncherExe()) != null;
    _ubisoftInstalled = (await UbisoftHelper.findLauncherExe()) != null;
    _steamAuto = await db.getSetting('steam_auto') == 'true';
    _epicAuto = await db.getSetting('epic_auto') == 'true';
    _featurePlaytime = await db.getSetting('feature_playtime') == 'true';
    _featureSaves = await db.getSetting('feature_saves') == 'true';
    _featureGamepad = await db.getSetting('feature_gamepad') == 'true';
    _featureGamepadNav =
        await db.getSetting('feature_gamepad_nav') == 'true';
    _featurePerf = await db.getSetting('feature_performance') == 'true';
    _featureUpdates = await db.getSetting('check_game_updates') == 'true';
    _emulators = await EmulatorHelper.detect();
    _shortcutSupported = await GlobalShortcutHelper.isSupported();
    _shortcutEnabled =
        _shortcutSupported && await GlobalShortcutHelper.isEnabled();
    _shortcutBinding =
        _shortcutEnabled ? await GlobalShortcutHelper.currentBinding() : null;
    if (mounted) setState(() => _loaded = true);
  }

  void _toast(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: YalinColors.textPrimary)),
        backgroundColor: YalinColors.container,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // --- Petits éléments de mise en page -----------------------------------

  Widget _page(String title, List<Widget> children) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  color: YalinColors.accent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  color: YalinColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: YalinColors.container.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: YalinColors.divider),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  TextStyle get _sectionLabelStyle => TextStyle(
        color: YalinColors.accent,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
      );

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: TextStyle(color: YalinColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600),
        ),
      );

  Widget _hint(String text) => Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 4),
        child: Text(
          text,
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 12, height: 1.4),
        ),
      );

  Widget _gap([double h = 22]) => SizedBox(height: h);

  Widget _link(String text, VoidCallback onPressed) => Align(
        alignment: Alignment.centerLeft,
        child: TextButton(
          onPressed: () {
            SoundHelper.play(SoundCue.click);
            onPressed();
          },
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 6),
            minimumSize: const Size(0, 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(text, style: TextStyle(color: YalinColors.turquoise, fontSize: 13)),
        ),
      );

  Widget _switch(
    String title,
    bool value,
    ValueChanged<bool> onChanged, {
    bool sound = true,
  }) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      activeThumbColor: YalinColors.turquoise,
      title: Text(title, style: TextStyle(color: YalinColors.textPrimary, fontSize: 14)),
      value: value,
      onChanged: (v) {
        if (sound) {
          SoundHelper.play(v ? SoundCue.toggleOn : SoundCue.toggleOff);
        }
        onChanged(v);
      },
    );
  }

  // --- Sections ------------------------------------------------------------

  Future<void> _selectTheme(YalinTheme theme) async {
    SoundHelper.play(SoundCue.click);
    await ThemeController.select(theme);
    if (mounted) setState(() {});
  }

  Future<void> _applyAccent(Color color) async {
    SoundHelper.play(SoundCue.click);
    final l = AppLocalizations.of(context)!;
    await ThemeController.applyAccent(
      color,
      name: '${l.quickAccentLabel} ${colorToHex(color)}',
    );
    if (mounted) setState(() {});
  }

  Future<void> _setBannerSize(String size) async {
    SoundHelper.play(SoundCue.click);
    await ThemeController.setBannerSize(size);
    if (mounted) setState(() {});
  }

  Future<void> _toggleGlobalShortcut(bool enable) async {
    final l = AppLocalizations.of(context)!;
    if (!_shortcutSupported) {
      _toast(l.globalShortcutFailed);
      return;
    }
    if (enable) {
      final binding = _shortcutBinding ?? GlobalShortcutHelper.choices.first;
      final ok = await GlobalShortcutHelper.apply(binding);
      if (!mounted) return;
      if (ok) {
        SoundHelper.play(SoundCue.success);
        setState(() {
          _shortcutEnabled = true;
          _shortcutBinding = binding;
        });
        _toast(l.globalShortcutSaved);
      } else {
        SoundHelper.play(SoundCue.error);
        _toast(l.globalShortcutFailed);
      }
    } else {
      await GlobalShortcutHelper.remove();
      if (!mounted) return;
      setState(() => _shortcutEnabled = false);
    }
  }

  Future<void> _applyShortcut(String binding) async {
    final l = AppLocalizations.of(context)!;
    if (!_shortcutSupported) {
      _toast(l.globalShortcutFailed);
      return;
    }
    final ok = await GlobalShortcutHelper.apply(binding);
    if (!mounted) return;
    if (ok) {
      SoundHelper.play(SoundCue.success);
      setState(() {
        _shortcutBinding = binding;
        _shortcutEnabled = true;
      });
      _toast(l.globalShortcutSaved);
    } else {
      SoundHelper.play(SoundCue.error);
      _toast(l.globalShortcutFailed);
    }
  }

  Future<void> _syncGamesNow() async {
    final l = AppLocalizations.of(context)!;
    setState(() => _syncingGames = true);
    final result = await AutoStoreSync.sync();
    SoundHelper.play(SoundCue.success);
    if (!mounted) return;
    setState(() => _syncingGames = false);
    _toast(l.featureSyncDone(result.added));
  }

  Future<void> _checkGameUpdatesNow() async {
    final l = AppLocalizations.of(context)!;
    final entries = await AppDatabase.instance.listLibrary();
    final result = await GameUpdateChecker.checkNow(entries);
    SoundHelper.play(result.isEmpty ? SoundCue.click : SoundCue.notify);
    if (!mounted) return;
    _toast(
      result.isEmpty ? l.gameUpdatesNone : l.gameUpdatesFound(result.length),
    );
  }

  /// Dialogue listant les mises à jour Steam/Epic en attente et les jeux
  /// GOG, avec installation à l'unité ou en lot.
  Future<void> _openGameUpdatesDialog() async {
    final l = AppLocalizations.of(context)!;
    final entries = await AppDatabase.instance.listLibrary();
    await GameUpdateChecker.checkNow(entries);
    if (!mounted) return;
    final pending = GameUpdateChecker.pendingEntries(entries);
    final gog = GameUpdateChecker.gogEntries(entries);
    if (pending.isEmpty && gog.isEmpty) {
      _toast(l.gameUpdatesNoneFound);
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (_) => _GameUpdatesDialog(pending: pending, gog: gog),
    );
  }

  Future<void> _scanEmulatorFolder() async {
    final l = AppLocalizations.of(context)!;
    final folder = await nativePick(context, folder: true);
    if (folder == null || folder.isEmpty || !mounted) return;
    setState(() => _scanningEmulators = true);
    final count = await EmulatorHelper.importFolder(folder);
    SoundHelper.play(count == 0 ? SoundCue.click : SoundCue.success);
    if (!mounted) return;
    setState(() => _scanningEmulators = false);
    _toast(count == 0 ? l.emulatorsScanNone : l.emulatorsScanDone(count));
  }

  Future<void> _importApplications() async {
    final l = AppLocalizations.of(context)!;
    final folder = await nativePick(context, folder: true);
    if (folder == null || folder.isEmpty || !mounted) return;
    final count = await ImportHelper.importApplications(folder);
    if (count == null) {
      SoundHelper.play(SoundCue.error);
    } else if (count == 0) {
      SoundHelper.play(SoundCue.click);
    } else {
      SoundHelper.play(SoundCue.success);
    }
    if (!mounted) return;
    if (count == null) {
      _toast(l.importAppsFailed);
      return;
    }
    if (count == 0) {
      _toast(l.importAppsNone);
      return;
    }
    _toast(l.importAppsDone(count));
  }

  Future<void> _importConfig() async {
    final l = AppLocalizations.of(context)!;
    final folder = await nativePick(context, folder: true);
    if (folder == null || folder.isEmpty || !mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(
          l.importConfigConfirmTitle,
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: Text(
          l.importConfigConfirmBody,
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l.validate, style: TextStyle(color: YalinColors.turquoise)),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final count = await ImportHelper.importConfig(folder);
    SoundHelper.play(count == null ? SoundCue.error : SoundCue.success);
    if (!mounted) return;
    if (count == null) {
      _toast(l.importConfigFailed);
      return;
    }
    await WindowController.loadSavedSettings();
    await _load();
    if (!mounted) return;
    _toast(l.importConfigDone(count));
  }

  Future<void> _createTheme() async {
    final l = AppLocalizations.of(context)!;
    final theme = await showThemeEditorDialog(context);
    if (theme == null || !mounted) return;
    await ThemeController.saveCustom(theme);
    if (!mounted) return;
    setState(() {});
    _toast(l.themeSaved(theme.name));
  }

  Future<void> _editTheme(YalinTheme theme) async {
    final l = AppLocalizations.of(context)!;
    final updated = await showThemeEditorDialog(context, existing: theme);
    if (updated == null || !mounted) return;
    await ThemeController.saveCustom(updated);
    if (!mounted) return;
    setState(() {});
    _toast(l.themeSaved(updated.name));
  }

  Future<void> _deleteTheme(YalinTheme theme) async {
    final l = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          l.themeDeleteConfirmTitle,
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: Text(
          l.themeDeleteConfirmBody(theme.name),
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              l.themeDeleteButton,
              style: TextStyle(color: YalinColors.danger),
            ),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await ThemeController.deleteCustom(theme.id);
    SoundHelper.play(SoundCue.delete);
    if (!mounted) return;
    setState(() {});
    _toast(l.themeDeleted);
  }

  Widget _dot(Color c) => Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          color: c,
          shape: BoxShape.circle,
          border: Border.all(color: YalinColors.divider),
        ),
      );

  Widget _miniIcon(
    IconData icon,
    String tooltip,
    VoidCallback onTap, {
    bool danger = false,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: Icon(
            icon,
            size: 16,
            color: danger ? YalinColors.danger : YalinColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _themeCard(YalinTheme t, AppLocalizations l, {required bool selected}) {
    final name = themeDisplayName(t, l);
    return SizedBox(
      width: 190,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _selectTheme(t),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: t.background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? t.accent : YalinColors.divider,
              width: selected ? 2 : 1,
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: t.accent.withValues(alpha: 0.22),
                      blurRadius: 14,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 46,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: t.container,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: t.divider),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: t.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 5,
                            width: 72,
                            decoration: BoxDecoration(
                              color: t.textPrimary.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Container(
                            height: 5,
                            width: 48,
                            decoration: BoxDecoration(
                              color: t.textSecondary.withValues(alpha: 0.8),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 22,
                      height: 16,
                      decoration: BoxDecoration(
                        color: t.accent,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: t.textPrimary,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (selected)
                    Icon(Icons.check_circle_rounded, color: t.accent, size: 17),
                ],
              ),
              const SizedBox(height: 7),
              Row(
                children: [
                  _dot(t.accent),
                  const SizedBox(width: 5),
                  _dot(t.container),
                  const SizedBox(width: 5),
                  _dot(t.background),
                  const Spacer(),
                  if (t.custom) ...[
                    _miniIcon(
                      Icons.edit_outlined,
                      l.themeEditButton,
                      () => _editTheme(t),
                    ),
                    _miniIcon(
                      Icons.delete_outline,
                      l.themeDeleteButton,
                      () => _deleteTheme(t),
                      danger: true,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _appearanceSection(AppLocalizations l) {
    final activeId = appTheme.value.id;
    final custom = ThemeController.customThemes;
    return _page(l.settingsSectionAppearance, [
      _hint(l.appearanceHint),
      _gap(8),
      Text(l.themeSectionPresets, style: _sectionLabelStyle),
      _gap(8),
      Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final t in YalinTheme.presets)
            _themeCard(t, l, selected: activeId == t.id),
        ],
      ),
      _gap(20),
      Text(l.themeSectionCustom, style: _sectionLabelStyle),
      _gap(8),
      if (custom.isEmpty)
        Text(
          l.themeCustomEmpty,
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5, height: 1.4),
        )
      else
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final t in custom)
              _themeCard(t, l, selected: activeId == t.id),
          ],
        ),
      _gap(14),
      FilledButton.icon(
        onPressed: _createTheme,
        icon: const Icon(Icons.palette_outlined, size: 18),
        label: Text(l.themeCreateButton),
      ),
      _gap(22),
      Text(l.quickAccentLabel, style: _sectionLabelStyle),
      _gap(8),
      Text(
        l.quickAccentHint,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5, height: 1.4),
      ),
      _gap(8),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final c in kAccentSuggestions)
            Tooltip(
              message: colorToHex(c),
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => _applyAccent(c),
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border: Border.all(color: YalinColors.divider),
                  ),
                ),
              ),
            ),
        ],
      ),
      _gap(22),
      Text(l.bannerSizeLabel, style: _sectionLabelStyle),
      _gap(8),
      Wrap(
        spacing: 8,
        children: [
          for (final s in [
            ('small', l.bannerSizeSmall),
            ('normal', l.bannerSizeNormal),
            ('large', l.bannerSizeLarge),
          ])
            ChoiceChip(
              showCheckmark: false,
              label: Text(s.$2),
              selected: ThemeController.bannerSize == s.$1,
              onSelected: (_) => _setBannerSize(s.$1),
            ),
        ],
      ),
    ]);
  }

  Widget _generalSection(AppLocalizations l) {
    // (code de langue, nom dans sa propre langue, drapeau)
    final languages = <(String, String, String?)>[
      ('system', l.languageSystem, null),
      ('fr', 'Français', 'fr'),
      ('en', 'English', 'gb'),
      ('it', 'Italiano', 'it'),
      ('pt', 'Português', 'pt'),
      ('es', 'Español', 'es'),
      ('tr', 'Türkçe', 'tr'),
      ('ar', 'العربية', 'sa'),
    ];
    return _page(l.settingsSectionGeneral, [
      _label(l.languageLabel),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final lang in languages)
            ChoiceChip(
              showCheckmark: false,
              selected: _language == lang.$1,
              onSelected: (_) async {
                setState(() => _language = lang.$1);
                await WindowController.setLanguage(lang.$1);
              },
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (lang.$3 != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: Image.asset(
                        'assets/flags/${lang.$3}.png',
                        width: 24,
                        height: 18,
                        fit: BoxFit.cover,
                      ),
                    )
                  else
                    const Icon(Icons.language, size: 18),
                  const SizedBox(width: 8),
                  Text(lang.$2),
                ],
              ),
            ),
        ],
      ),
      _gap(22),
      Divider(color: YalinColors.divider, height: 1),
      _gap(16),
      _label(l.globalShortcutTitle),
      Text(
        l.globalShortcutHint,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5, height: 1.4),
      ),
      _switch(l.globalShortcutEnable, _shortcutEnabled, _toggleGlobalShortcut),
      if (_shortcutEnabled) ...[
        _gap(4),
        _label(l.globalShortcutKeyLabel),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final b in GlobalShortcutHelper.choices)
              ChoiceChip(
                showCheckmark: false,
                label: Text(GlobalShortcutHelper.displayLabel(b)),
                selected:
                    (_shortcutBinding ?? GlobalShortcutHelper.choices.first) == b,
                onSelected: (_) => _applyShortcut(b),
              ),
          ],
        ),
      ],
      _gap(18),
      Divider(color: YalinColors.divider, height: 1),
      _gap(4),
      _switch(l.uiSoundsTitle, SoundHelper.enabled.value, (v) async {
        await SoundHelper.setEnabled(v);
        if (mounted) setState(() {});
      }, sound: false),
      _hint(l.uiSoundsHint),
      _gap(14),
      Divider(color: YalinColors.divider, height: 1),
      _gap(8),
      OutlinedButton.icon(
        onPressed: () => showDiagnosticsDialog(context),
        icon: const Icon(Icons.fact_check_outlined, size: 17),
        label: Text(l.diagnosticsButton),
      ),
      _hint(l.diagnosticsHint),
    ]);
  }

  Widget _emulatorsSection(AppLocalizations l) {
    return _page(l.settingsSectionEmulators, [
      _hint(l.emulatorsHint),
      _gap(8),
      _label(l.emulatorsDetected),
      if (_emulators.isEmpty)
        Text(
          l.emulatorsNone,
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        )
      else
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final e in _emulators)
              Chip(
                label: Text(
                  e.def.name,
                  style: TextStyle(color: YalinColors.textPrimary, fontSize: 12),
                ),
              ),
          ],
        ),
      _gap(12),
      OutlinedButton.icon(
        onPressed: _scanningEmulators ? null : _scanEmulatorFolder,
        icon: const Icon(Icons.create_new_folder_outlined, size: 17),
        label: Text(l.emulatorsAddFolder),
      ),
      _gap(6),
      OutlinedButton.icon(
        onPressed: () => showEmulatorsDialog(context),
        icon: const Icon(Icons.sports_esports_outlined, size: 17),
        label: Text(l.settingsSectionEmulators),
      ),
    ]);
  }

  Widget _extrasSection(AppLocalizations l) {
    return _page(l.settingsSectionExtras, [
      _hint(l.extrasHint),
      _gap(8),
      _switch(l.featureSteamAutoTitle, _steamAuto, (v) async {
        setState(() => _steamAuto = v);
        await AppDatabase.instance.setSetting('steam_auto', v ? 'true' : 'false');
      }),
      _hint(l.featureSteamAutoHint),
      _switch(l.featureEpicAutoTitle, _epicAuto, (v) async {
        setState(() => _epicAuto = v);
        await AppDatabase.instance.setSetting('epic_auto', v ? 'true' : 'false');
      }),
      _hint(l.featureEpicAutoHint),
      _gap(8),
      OutlinedButton.icon(
        onPressed: _syncingGames ? null : _syncGamesNow,
        icon: const Icon(Icons.sync, size: 17),
        label: Text(l.featureSyncButton),
      ),
      _gap(18),
      Divider(color: YalinColors.divider, height: 1),
      _gap(8),
      _switch(l.featurePlaytimeTitle, _featurePlaytime, (v) async {
        setState(() => _featurePlaytime = v);
        await AppDatabase.instance.setSetting('feature_playtime', v ? 'true' : 'false');
      }),
      _hint(l.featurePlaytimeHint),
      _switch(l.featureSavesTitle, _featureSaves, (v) async {
        setState(() => _featureSaves = v);
        await AppDatabase.instance.setSetting('feature_saves', v ? 'true' : 'false');
      }),
      _hint(l.featureSavesHint),
      _switch(l.featureGamepadTitle, _featureGamepad, (v) async {
        setState(() => _featureGamepad = v);
        await AppDatabase.instance.setSetting('feature_gamepad', v ? 'true' : 'false');
      }),
      _hint(l.featureGamepadHint),
      if (_featureGamepad)
        _link(l.gamepadTestButton, () => showGamepadTestDialog(context)),
      _switch(l.featureGamepadNavTitle, _featureGamepadNav, (v) async {
        setState(() => _featureGamepadNav = v);
        GamepadNav.enabled.value = v;
        await AppDatabase.instance
            .setSetting('feature_gamepad_nav', v ? 'true' : 'false');
      }),
      _hint(l.featureGamepadNavHint),
      _switch(l.featurePerformanceTitle, _featurePerf, (v) async {
        setState(() => _featurePerf = v);
        await AppDatabase.instance.setSetting('feature_performance', v ? 'true' : 'false');
      }),
      _hint(l.featurePerformanceHint),
      _switch(l.featureGameUpdatesTitle, _featureUpdates, (v) async {
        setState(() => _featureUpdates = v);
        if (!v) GameUpdateChecker.updates.value = <String>{};
        await AppDatabase.instance.setSetting('check_game_updates', v ? 'true' : 'false');
      }),
      _hint(l.featureGameUpdatesHint),
      if (_featureUpdates) ...[
        _gap(8),
        OutlinedButton.icon(
          onPressed: _checkGameUpdatesNow,
          icon: const Icon(Icons.system_update_alt, size: 17),
          label: Text(l.checkGameUpdatesButton),
        ),
        _gap(8),
        OutlinedButton.icon(
          onPressed: _openGameUpdatesDialog,
          icon: const Icon(Icons.download_outlined, size: 17),
          label: Text(l.gameUpdatesInstallButton),
        ),
      ],
    ]);
  }

  Widget _launchSection(AppLocalizations l) {
    return _page(l.settingsSectionLaunch, [
      _label(l.shDefaultsTitle),
      _switch(l.optTerminalShow, _shTerminal, (v) async {
        setState(() => _shTerminal = v);
        await AppDatabase.instance.setSetting('sh_terminal', v ? 'true' : 'false');
      }),
      _switch(l.optTerminalInDir, _shTermInDir, (v) async {
        setState(() => _shTermInDir = v);
        await AppDatabase.instance.setSetting('sh_term_in_dir', v ? 'true' : 'false');
      }),
      _hint(l.shDefaultsHint),
    ]);
  }

  Widget _librarySection(AppLocalizations l) {
    return _page(l.settingsSectionLibrary, [
      _hint(l.libraryHint),
      _gap(8),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: YalinColors.turquoise,
          foregroundColor: YalinColors.onAccent,
        ),
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const LibraryScreen()),
        ),
        child: Text(l.libraryManageButton),
      ),
      _gap(14),
      _link(l.openDataFolder, () {
        final home = Platform.environment['HOME'] ?? '';
        SystemHelper.openUrl(p.join(home, '.local', 'share', 'yalin'));
      }),
    ]);
  }

  Future<void> _showLinuxOnlyDialog(AppLocalizations l) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(
          l.exportLinuxOnlyTitle,
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: Text(
          l.exportLinuxOnlyBody,
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.close),
          ),
        ],
      ),
    );
  }

  Future<void> _exportApplications() async {
    final l = AppLocalizations.of(context)!;
    final entries = await AppDatabase.instance.listLibrary();
    if (!mounted) return;
    if (entries.isEmpty) {
      _toast(l.exportEmptyLibrary);
      return;
    }
    final dest = await nativePick(context, folder: true);
    if (dest == null || dest.isEmpty || !mounted) return;
    if (!await ExportHelper.isOnLinuxFilesystem(dest)) {
      if (!mounted) return;
      await _showLinuxOnlyDialog(l);
      return;
    }
    if (!mounted) return;
    final progress = TaskProgressNotifier(
      TaskProgress(message: l.exportAppsProgress('')),
    );
    // ignore: unawaited_futures
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => TaskProgressDialog(
        title: l.exportAppsTitle,
        progress: progress,
      ),
    );
    final result = await ExportHelper.exportApplications(
      destination: dest,
      entries: entries,
      onProgress: (v, name) => progress.update(v, l.exportAppsProgress(name)),
    );
    if (mounted) Navigator.of(context, rootNavigator: true).pop();
    SoundHelper.play(result.ok ? SoundCue.success : SoundCue.error);
    if (!mounted) return;
    if (!result.ok) {
      _toast(l.exportFailed(result.message));
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(
          l.exportAppsTitle,
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: Text(
          result.metadataOnly > 0
              ? l.exportAppsDoneMissing(
                  result.exported,
                  result.folder,
                  result.metadataOnly,
                )
              : l.exportAppsDone(result.exported, result.folder),
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.close),
          ),
        ],
      ),
    );
  }

  Future<void> _exportConfig() async {
    final l = AppLocalizations.of(context)!;
    final dest = await nativePick(context, folder: true);
    if (dest == null || dest.isEmpty || !mounted) return;
    if (!await ExportHelper.isOnLinuxFilesystem(dest)) {
      if (!mounted) return;
      await _showLinuxOnlyDialog(l);
      return;
    }
    if (!mounted) return;
    final progress = TaskProgressNotifier(
      TaskProgress(message: l.exportConfigProgress),
    );
    // ignore: unawaited_futures
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => TaskProgressDialog(
        title: l.exportConfigTitle,
        progress: progress,
      ),
    );
    final result = await ExportHelper.exportConfig(
      destination: dest,
      onProgress: (v, _) => progress.update(v, l.exportConfigProgress),
    );
    if (mounted) Navigator.of(context, rootNavigator: true).pop();
    SoundHelper.play(result.ok ? SoundCue.success : SoundCue.error);
    if (!mounted) return;
    if (!result.ok) {
      _toast(l.exportFailed(result.message));
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        scrollable: true,
        title: Text(
          l.exportConfigTitle,
          style: TextStyle(color: YalinColors.textPrimary),
        ),
        content: Text(
          l.exportConfigDone(result.folder),
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.close),
          ),
        ],
      ),
    );
  }

  Widget _exportSection(AppLocalizations l) {
    return _page(l.settingsSectionExport, [
      _hint(l.exportHint),
      _gap(14),
      _label(l.exportAppsTitle),
      Text(
        l.exportAppsSubtitle,
        style: TextStyle(
          color: YalinColors.textSecondary,
          fontSize: 12.5,
          height: 1.4,
        ),
      ),
      _gap(8),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: YalinColors.turquoise,
          foregroundColor: YalinColors.onAccent,
        ),
        onPressed: _exportApplications,
        child: Text(l.exportAppsButton),
      ),
      _gap(22),
      _label(l.exportConfigTitle),
      Text(
        l.exportConfigSubtitle,
        style: TextStyle(
          color: YalinColors.textSecondary,
          fontSize: 12.5,
          height: 1.4,
        ),
      ),
      _gap(8),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: YalinColors.turquoise,
          foregroundColor: YalinColors.onAccent,
        ),
        onPressed: _exportConfig,
        child: Text(l.exportConfigButton),
      ),
      _gap(10),
      _hint(l.exportConfigNote),
      _gap(18),
      Divider(color: YalinColors.divider, height: 1),
      _gap(18),
      _label(l.importAppsTitle),
      Text(
        l.importAppsSubtitle,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5, height: 1.4),
      ),
      _gap(8),
      OutlinedButton.icon(
        onPressed: _importApplications,
        icon: const Icon(Icons.file_download_outlined, size: 18),
        label: Text(l.importAppsButton),
      ),
      _gap(18),
      _label(l.importConfigTitle),
      Text(
        l.importConfigSubtitle,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5, height: 1.4),
      ),
      _gap(8),
      OutlinedButton.icon(
        onPressed: _importConfig,
        icon: const Icon(Icons.settings_backup_restore_outlined, size: 18),
        label: Text(l.importConfigButton),
      ),
    ]);
  }

  Widget _wineSection(AppLocalizations l) {
    return _page(l.settingsSectionWine, [
      _hint(l.wineRunnersHint),
      _gap(8),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: YalinColors.turquoise,
          foregroundColor: YalinColors.onAccent,
        ),
        onPressed: () => showDialog<void>(
          context: context,
          builder: (_) => const _WineRunnersDialog(),
        ),
        child: Text(l.wineRunnersManage),
      ),
    ]);
  }

  Widget _dosSection(AppLocalizations l) {
    return _page(l.settingsSectionDos, [
      _hint(l.qbasicHint),
      _gap(18),
      _label('DOSBox'),
      Text(
        _dosbox ?? l.qbasicNotSet,
        style: TextStyle(
          color: _dosbox != null ? YalinColors.turquoise : YalinColors.textSecondary,
          fontSize: 13,
        ),
      ),
      _gap(),
      _label(l.qbasicPathLabel),
      Text(
        _qbasicExe ?? l.qbasicNotSet,
        style: TextStyle(
          color: _qbasicExe != null ? YalinColors.turquoise : YalinColors.textSecondary,
          fontSize: 13,
        ),
      ),
      _gap(12),
      Row(
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YalinColors.turquoise,
              foregroundColor: YalinColors.onAccent,
            ),
            onPressed: () async {
              final src = await nativePick(context, folder: false);
              if (src == null || src.isEmpty) return;
              final ok = await QBasicHelper.install(src);
              if (!mounted) return;
              if (!ok) {
                _toast(l.qbasicBadFile);
                return;
              }
              final name = await QBasicHelper.installedExeName();
              if (mounted) setState(() => _qbasicExe = name);
            },
            child: Text(l.qbasicPickExe),
          ),
          const SizedBox(width: 12),
          if (_qbasicExe != null)
            TextButton(
              onPressed: () async {
                await QBasicHelper.remove();
                if (mounted) setState(() => _qbasicExe = null);
              },
              child: Text(
                l.qbasicRemove,
                style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
              ),
            ),
        ],
      ),
    ]);
  }

  Widget _onlineSection(AppLocalizations l) {
    return _page(l.settingsSectionOnline, [
      _hint(l.rawgExplanation),
      _gap(10),
      TextField(
        controller: _rawgController,
        style: TextStyle(color: YalinColors.textPrimary),
        decoration: InputDecoration(
          labelText: l.rawgApiKeyLabel,
          labelStyle: TextStyle(color: YalinColors.textSecondary),
        ),
      ),
      _gap(10),
      Row(
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YalinColors.turquoise,
              foregroundColor: YalinColors.onAccent,
            ),
            onPressed: () async {
              await AppDatabase.instance.setSetting('rawg_api_key', _rawgController.text.trim());
              SoundHelper.play(SoundCue.success);
              if (mounted) _toast(l.rawgKeySaved);
            },
            child: Text(l.save),
          ),
          const SizedBox(width: 12),
          _link(l.checkMyKey, () => SystemHelper.openUrl(RawgHelper.apiDocsUrl)),
        ],
      ),
      _gap(8),
      _switch(l.autoBannerToggle, _autoBanner, (v) async {
        setState(() => _autoBanner = v);
        await AppDatabase.instance.setSetting('auto_banner', v ? 'true' : 'false');
      }),
      _link(l.rawgCredit, () => SystemHelper.openUrl(RawgHelper.siteUrl)),
    ]);
  }

  Widget _updatesSection(AppLocalizations l) {
    return _page(l.settingsSectionUpdates, [
      _switch(l.checkUpdatesOnStart, _checkUpdates, (v) async {
        setState(() => _checkUpdates = v);
        await AppDatabase.instance.setSetting('check_updates', v ? 'true' : 'false');
      }),
      _gap(8),
      Text(
        l.yalinAutoUpdateHint,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 12, height: 1.4),
      ),
      _gap(12),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: YalinColors.turquoise,
          foregroundColor: YalinColors.onAccent,
        ),
        onPressed: () async {
          final version = await YalinUpdater.autoUpdateInBackground();
          if (!mounted) return;
          _toast(
            version == null
                ? l.yalinUpToDate(kYalinVersion)
                : l.yalinUpdateReady(version),
          );
        },
        child: Text(l.checkForUpdatesButton),
      ),
    ]);
  }

  Widget _gogSection(AppLocalizations l) {
    return _page(l.settingsSectionGog, [
      Text(
        l.gogHint,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13, height: 1.5),
      ),
      _gap(12),
      Text(
        _gogLoggedIn ? l.gogLoggedIn : l.gogNotLoggedIn,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600),
      ),
      if (_gogVersion != null) ...[
        _gap(4),
        Text(
          l.gogVersionLabel(_gogVersion!),
          style: TextStyle(color: YalinColors.textSecondary, fontSize: 12),
        ),
      ],
      _gap(14),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YalinColors.turquoise,
              foregroundColor: YalinColors.onAccent,
            ),
            onPressed: () async {
              final ok = await showGogLoginDialog(context);
              if (ok) SoundHelper.play(SoundCue.success);
              if (!mounted) return;
              if (ok) _toast(l.gogLoggedIn);
              await _load();
            },
            child: Text(l.gogLoginButton),
          ),
          if (_gogLoggedIn)
            OutlinedButton(
              onPressed: () async {
                await GogHelper.logout();
                if (!mounted) return;
                await _load();
              },
              child: Text(l.gogLogoutButton),
            ),
          OutlinedButton(
            onPressed: () async {
              final game = await showGogGamesDialog(context);
              if (game == null || !mounted) return;
              await installGogGame(context, game);
              await _load();
            },
            child: Text(l.gogGamesButton),
          ),
        ],
      ),
    ]);
  }

  Widget _steamSection(AppLocalizations l) {
    final connected = _steamAccount != null;
    return _page(l.settingsSectionSteam, [
      Text(
        l.steamAccountHint,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13, height: 1.5),
      ),
      _gap(12),
      Text(
        connected
            ? l.steamAccountConnected(_steamAccount!.name)
            : l.steamNotConnected,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600),
      ),
      _gap(6),
      _hint(l.steamProfilePublicHint),
      _gap(12),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YalinColors.turquoise,
              foregroundColor: YalinColors.onAccent,
            ),
            onPressed: () async {
              final ok = await showSteamConnectDialog(context);
              if (ok == true) SoundHelper.play(SoundCue.success);
              if (!mounted) return;
              if (ok == true) _toast(l.steamConnectedToast);
              await _load();
            },
            child: Text(l.steamConnectButton),
          ),
          if (connected)
            OutlinedButton(
              onPressed: () async {
                await SteamAccountHelper.logout();
                if (!mounted) return;
                await _load();
              },
              child: Text(l.steamDisconnectButton),
            ),
          OutlinedButton(
            onPressed: () => SystemHelper.openUrl(SteamAccountHelper.apiKeyPage),
            child: Text(l.steamOpenApiKey),
          ),
        ],
      ),
      _gap(10),
      _hint(l.steamMenuInAddHint),
    ]);
  }

  Widget _epicSection(AppLocalizations l) {
    final connected = _epicAccount != null;
    return _page(l.settingsSectionEpic, [
      Text(
        l.epicAccountHint,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13, height: 1.5),
      ),
      _gap(12),
      Text(
        connected
            ? l.epicConnected(_epicAccount!)
            : l.epicNotConnected,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600),
      ),
      _gap(12),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YalinColors.turquoise,
              foregroundColor: YalinColors.onAccent,
            ),
            onPressed: () async {
              final ok = await showEpicLoginDialog(context);
              if (ok == true) SoundHelper.play(SoundCue.success);
              if (!mounted) return;
              if (ok == true) _toast(l.epicConnectedToast);
              await _load();
            },
            child: Text(l.epicLoginAction),
          ),
          if (connected)
            OutlinedButton(
              onPressed: () async {
                await EpicHelper.logout();
                if (!mounted) return;
                await _load();
              },
              child: Text(l.epicLogout),
            ),
          OutlinedButton(
            onPressed: () async {
              if (_epicAccount == null) {
                final ok = await showEpicLoginDialog(context);
                if (ok != true || !mounted) return;
              }
              final game = await showEpicGamesDialog(context);
              if (game == null || !mounted) return;
              await installEpicGame(context, game);
              await _load();
            },
            child: Text(l.epicGamesButton),
          ),
        ],
      ),
      _gap(10),
      _hint(l.steamMenuInAddHint),
    ]);
  }

  Widget _itchSection(AppLocalizations l) {
    final connected = _itchAccount != null;
    return _page(l.settingsSectionItch, [
      Text(
        l.itchHint,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13, height: 1.5),
      ),
      _gap(12),
      Text(
        connected ? l.itchConnected(_itchAccount!) : l.itchNotConnected,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600),
      ),
      _gap(12),
      TextField(
        controller: _itchKeyController,
        style: TextStyle(color: YalinColors.textPrimary),
        decoration: InputDecoration(
          labelText: l.itchApiKeyLabel,
          labelStyle: TextStyle(color: YalinColors.textSecondary),
        ),
      ),
      _gap(8),
      _link(l.itchOpenApiKey, () => SystemHelper.openUrl(ItchHelper.apiKeyPage)),
      _gap(12),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YalinColors.turquoise,
              foregroundColor: YalinColors.onAccent,
            ),
            onPressed: () async {
              final result = await ItchHelper.connect(_itchKeyController.text);
              SoundHelper.play(
                result.name != null ? SoundCue.success : SoundCue.error,
              );
              if (!mounted) return;
              if (result.name != null) {
                _itchKeyController.clear();
                _toast(l.itchConnectedToast);
                await _load();
              } else {
                _toast(l.itchConnectFailed);
              }
            },
            child: Text(l.itchConnectButton),
          ),
          if (connected)
            OutlinedButton(
              onPressed: () async {
                await ItchHelper.logout();
                if (!mounted) return;
                await _load();
              },
              child: Text(l.itchLogoutButton),
            ),
          OutlinedButton(
            onPressed: () async {
              if (_itchAccount == null) {
                final ok = await showItchConnectDialog(context);
                if (ok != true || !mounted) return;
              }
              final game = await showItchGamesDialog(context);
              if (game == null || !mounted) return;
              await installItchGame(context, game);
              await _load();
            },
            child: Text(l.itchGamesButton),
          ),
        ],
      ),
      _gap(10),
      _hint(l.steamMenuInAddHint),
    ]);
  }

  Widget _eaSection(AppLocalizations l) {
    return _page(l.settingsSectionEa, [
      Text(
        l.eaInfoHint,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13, height: 1.5),
      ),
      _gap(12),
      Text(
        _eaInstalled ? l.eaInstalledStatus : l.eaNotInstalledStatus,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600),
      ),
      _gap(12),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YalinColors.turquoise,
              foregroundColor: YalinColors.onAccent,
            ),
            onPressed: () async {
              await installEaApp(context);
              if (!mounted) return;
              await _load();
            },
            child: Text(_eaInstalled ? l.eaAddButton : l.eaInstallButton),
          ),
          OutlinedButton(
            onPressed: () => SystemHelper.openUrl(EaHelper.eaSiteUrl),
            child: Text(l.eaWebsiteButton),
          ),
        ],
      ),
    ]);
  }

  Widget _ubisoftSection(AppLocalizations l) {
    return _page(l.settingsSectionUbisoft, [
      Text(
        l.ubisoftInfoHint,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13, height: 1.5),
      ),
      _gap(12),
      Text(
        _ubisoftInstalled ? l.ubisoftInstalledStatus : l.ubisoftNotInstalledStatus,
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600),
      ),
      _gap(12),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YalinColors.turquoise,
              foregroundColor: YalinColors.onAccent,
              ),
            onPressed: () async {
              await installUbisoftConnect(context);
              if (!mounted) return;
              await _load();
            },
            child: Text(
              _ubisoftInstalled ? l.ubisoftAddButton : l.ubisoftInstallButton,
            ),
          ),
          OutlinedButton(
            onPressed: () => SystemHelper.openUrl(UbisoftHelper.siteUrl),
            child: Text(l.ubisoftWebsiteButton),
          ),
        ],
      ),
    ]);
  }

  Widget _aboutSection(AppLocalizations l) {
    return _page(l.settingsSectionAbout, [
      Text(
        l.yalinVersionLabel(kYalinVersion),
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 15),
      ),
      _gap(10),
      Text(
        l.aboutBody,
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13, height: 1.5),
      ),
      _gap(10),
      _link(l.rawgCredit, () => SystemHelper.openUrl(RawgHelper.siteUrl)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    // Une seule liste : icône, titre et contenu de chaque section.
    final sections = <(IconData, String, Widget Function())>[
      (Icons.tune, l.settingsSectionGeneral, () => _generalSection(l)),
      (Icons.palette_outlined, l.settingsSectionAppearance, () => _appearanceSection(l)),
      (Icons.play_circle_outline, l.settingsSectionLaunch, () => _launchSection(l)),
      (Icons.auto_awesome_outlined, l.settingsSectionExtras, () => _extrasSection(l)),
      (Icons.collections_bookmark_outlined, l.settingsSectionLibrary, () => _librarySection(l)),
      (Icons.save_alt, l.settingsSectionExport, () => _exportSection(l)),
      (Icons.layers_outlined, l.settingsSectionWine, () => _wineSection(l)),
      (Icons.sports_esports_outlined, l.settingsSectionDos, () => _dosSection(l)),
      (Icons.cloud_outlined, l.settingsSectionOnline, () => _onlineSection(l)),
      (Icons.storefront_outlined, l.settingsSectionGog, () => _gogSection(l)),
      (Icons.account_circle_outlined, l.settingsSectionSteam, () => _steamSection(l)),
      (Icons.extension_outlined, l.settingsSectionEpic, () => _epicSection(l)),
      (Icons.storefront_outlined, l.settingsSectionItch, () => _itchSection(l)),
      (Icons.videogame_asset_outlined, l.settingsSectionEa, () => _eaSection(l)),
      (Icons.sports_esports_outlined, l.settingsSectionUbisoft, () => _ubisoftSection(l)),
      (Icons.videogame_asset_outlined, l.settingsSectionEmulators, () => _emulatorsSection(l)),
      (Icons.system_update_alt, l.settingsSectionUpdates, () => _updatesSection(l)),
      (Icons.info_outline, l.settingsSectionAbout, () => _aboutSection(l)),
    ];
    final current = _section < sections.length ? _section : 0;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).maybePop(),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          backgroundColor: YalinColors.background,
          appBar: AppBar(
            backgroundColor: YalinColors.container,
            foregroundColor: YalinColors.textPrimary,
            elevation: 0,
            scrolledUnderElevation: 0,
            shape: Border(bottom: BorderSide(color: YalinColors.divider)),
            // Pas de bouton retour à gauche : en mode sans bordure, le haut
            // de la fenêtre sert à la déplacer. Le bouton de sortie est à
            // droite.
            automaticallyImplyLeading: false,
            title: Text(l.settingsTitle),
            actions: [
              IconButton(
                tooltip: l.close,
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              const SizedBox(width: 6),
            ],
          ),
          body: !_loaded
              ? Center(
                  child: CircularProgressIndicator(color: YalinColors.turquoise),
                )
              : Row(
                  children: [
                    SizedBox(
                      width: 200,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(18, 14, 16, 10),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.auto_awesome_rounded,
                                  color: YalinColors.accent,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Yalın',
                                    style: TextStyle(
                                      color: YalinColors.textPrimary,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: YalinColors.accent.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    kYalinVersion,
                                    style: TextStyle(
                                      color: YalinColors.accent,
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Divider(height: 1, color: YalinColors.divider),
                          Expanded(
                            child: ListView(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              children: [
                                for (var i = 0; i < sections.length; i++)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 2),
                                    child: ListTile(
                                      dense: true,
                                      visualDensity: VisualDensity.compact,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      selected: _section == i,
                                      selectedTileColor: YalinColors.turquoise
                                          .withValues(alpha: 0.14),
                                      selectedColor: YalinColors.turquoise,
                                      textColor: YalinColors.textSecondary,
                                      iconColor: YalinColors.textSecondary,
                                      leading: Icon(sections[i].$1, size: 18),
                                      title: Text(
                                        sections[i].$2,
                                        style: const TextStyle(fontSize: 13),
                                      ),
                                      onTap: () {
                                        SoundHelper.play(SoundCue.click);
                                        setState(() => _section = i);
                                      },
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    VerticalDivider(width: 1, color: YalinColors.divider),
                    Expanded(child: sections[current].$3()),
                  ],
                ),
        ),
      ),
    );
  }
}

/// Dialogue d'installation des mises à jour de jeux (Steam, Epic, GOG).
class _GameUpdatesDialog extends StatefulWidget {
  final List<AppEntry> pending;
  final List<AppEntry> gog;
  const _GameUpdatesDialog({required this.pending, required this.gog});

  @override
  State<_GameUpdatesDialog> createState() => _GameUpdatesDialogState();
}

class _GameUpdatesDialogState extends State<_GameUpdatesDialog> {
  final Set<String> _busy = <String>{};
  final Set<String> _done = <String>{};
  String? _status;

  String _key(AppEntry e) => e.path ?? e.name;

  String _store(AppEntry e) {
    if (GameUpdateChecker.isSteamEntry(e)) return 'Steam';
    if (GameUpdateChecker.isEpicEntry(e)) return 'Epic Games';
    return 'GOG';
  }

  Future<void> _updateOne(AppEntry e, AppLocalizations l) async {
    final key = _key(e);
    if (_busy.contains(key)) return;
    setState(() {
      _busy.add(key);
      _status = l.gameUpdateWorking(e.name);
    });
    final res = await GameUpdateChecker.applyUpdate(e);
    if (!mounted) return;
    setState(() {
      _busy.remove(key);
      switch (res) {
        case GameUpdateResult.ok:
          _done.add(key);
          _status = l.gameUpdateDone(e.name);
          break;
        case GameUpdateResult.steamOpened:
          _done.add(key);
          _status = l.gameUpdateSteam;
          break;
        case GameUpdateResult.failed:
          _status = l.gameUpdateFailed(e.name);
          break;
        case GameUpdateResult.unsupported:
          _status = l.gameUpdateNotSupported(e.name);
          break;
      }
    });
    SoundHelper.play(
      res == GameUpdateResult.ok || res == GameUpdateResult.steamOpened
          ? SoundCue.success
          : SoundCue.error,
    );
  }

  Future<void> _updateAll(AppLocalizations l) async {
    final all = <AppEntry>[...widget.pending, ...widget.gog];
    for (final e in all) {
      if (_done.contains(_key(e))) continue;
      await _updateOne(e, l);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final all = <AppEntry>[...widget.pending, ...widget.gog];
    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Row(
        children: [
          Icon(Icons.system_update_alt, color: YalinColors.accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l.gameUpdatesInstallButton,
              style: TextStyle(color: YalinColors.textPrimary, fontSize: 16),
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: 460,
        height: 330,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView(
                children: [
                  for (final e in all)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        e.name,
                        style: TextStyle(
                          color: YalinColors.textPrimary,
                          fontSize: 13.5,
                        ),
                      ),
                      subtitle: Text(
                        _store(e),
                        style: TextStyle(
                          color: YalinColors.textSecondary,
                          fontSize: 11.5,
                        ),
                      ),
                      trailing: _busy.contains(_key(e))
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : _done.contains(_key(e))
                              ? Icon(
                                  Icons.check_circle_outline,
                                  color: YalinColors.accent,
                                  size: 20,
                                )
                              : TextButton(
                                  onPressed: () => _updateOne(e, l),
                                  child: Text(
                                    l.update,
                                    style: TextStyle(
                                      color: YalinColors.accent,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ),
                    ),
                ],
              ),
            ),
            if (_status != null) ...[
              const SizedBox(height: 6),
              Text(
                _status!,
                style: TextStyle(
                  color: YalinColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy.isEmpty
              ? () => Navigator.of(context).pop()
              : null,
          child: Text(l.close),
        ),
        TextButton(
          onPressed: _busy.isEmpty ? () => _updateAll(l) : null,
          child: Text(
            l.gameUpdatesAll,
            style: TextStyle(color: YalinColors.accent),
          ),
        ),
      ],
    );
  }
}
