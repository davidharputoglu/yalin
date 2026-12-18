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
  final TextEditingController _rawgController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _rawgController.dispose();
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
    if (mounted) setState(() => _loaded = true);
  }

  void _toast(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: YalinColors.container,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // --- Petits éléments de mise en page -----------------------------------

  Widget _page(String title, List<Widget> children) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
        ),
      );

  Widget _hint(String text) => Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 4),
        child: Text(
          text,
          style: const TextStyle(color: YalinColors.textSecondary, fontSize: 12, height: 1.4),
        ),
      );

  Widget _gap([double h = 22]) => SizedBox(height: h);

  Widget _link(String text, VoidCallback onPressed) => Align(
        alignment: Alignment.centerLeft,
        child: TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 6),
            minimumSize: const Size(0, 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(text, style: const TextStyle(color: YalinColors.turquoise, fontSize: 13)),
        ),
      );

  Widget _switch(String title, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      activeThumbColor: YalinColors.turquoise,
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
      value: value,
      onChanged: onChanged,
    );
  }

  // --- Sections ------------------------------------------------------------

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
          foregroundColor: Colors.black,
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
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          l.exportLinuxOnlyBody,
          style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13),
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
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          result.metadataOnly > 0
              ? l.exportAppsDoneMissing(
                  result.exported,
                  result.folder,
                  result.metadataOnly,
                )
              : l.exportAppsDone(result.exported, result.folder),
          style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13),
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
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          l.exportConfigDone(result.folder),
          style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13),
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
        style: const TextStyle(
          color: YalinColors.textSecondary,
          fontSize: 12.5,
          height: 1.4,
        ),
      ),
      _gap(8),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: YalinColors.turquoise,
          foregroundColor: Colors.black,
        ),
        onPressed: _exportApplications,
        child: Text(l.exportAppsButton),
      ),
      _gap(22),
      _label(l.exportConfigTitle),
      Text(
        l.exportConfigSubtitle,
        style: const TextStyle(
          color: YalinColors.textSecondary,
          fontSize: 12.5,
          height: 1.4,
        ),
      ),
      _gap(8),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: YalinColors.turquoise,
          foregroundColor: Colors.black,
        ),
        onPressed: _exportConfig,
        child: Text(l.exportConfigButton),
      ),
      _gap(10),
      _hint(l.exportConfigNote),
    ]);
  }

  Widget _wineSection(AppLocalizations l) {
    return _page(l.settingsSectionWine, [
      _hint(l.wineRunnersHint),
      _gap(8),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: YalinColors.turquoise,
          foregroundColor: Colors.black,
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
              foregroundColor: Colors.black,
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
                style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13),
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
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: l.rawgApiKeyLabel,
          labelStyle: const TextStyle(color: YalinColors.textSecondary),
        ),
      ),
      _gap(10),
      Row(
        children: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: YalinColors.turquoise,
              foregroundColor: Colors.black,
            ),
            onPressed: () async {
              await AppDatabase.instance.setSetting('rawg_api_key', _rawgController.text.trim());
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
        style: const TextStyle(color: YalinColors.textSecondary, fontSize: 12, height: 1.4),
      ),
      _gap(12),
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: YalinColors.turquoise,
          foregroundColor: Colors.black,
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
        style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13, height: 1.5),
      ),
      _gap(12),
      Text(
        _gogLoggedIn ? l.gogLoggedIn : l.gogNotLoggedIn,
        style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
      ),
      if (_gogVersion != null) ...[
        _gap(4),
        Text(
          l.gogVersionLabel(_gogVersion!),
          style: const TextStyle(color: YalinColors.textSecondary, fontSize: 12),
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
              foregroundColor: Colors.black,
            ),
            onPressed: () async {
              final ok = await showGogLoginDialog(context);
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

  Widget _aboutSection(AppLocalizations l) {
    return _page(l.settingsSectionAbout, [
      Text(
        l.yalinVersionLabel(kYalinVersion),
        style: const TextStyle(color: Colors.white, fontSize: 15),
      ),
      _gap(10),
      Text(
        l.aboutBody,
        style: const TextStyle(color: YalinColors.textSecondary, fontSize: 13, height: 1.5),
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
      (Icons.play_circle_outline, l.settingsSectionLaunch, () => _launchSection(l)),
      (Icons.collections_bookmark_outlined, l.settingsSectionLibrary, () => _librarySection(l)),
      (Icons.save_alt, l.settingsSectionExport, () => _exportSection(l)),
      (Icons.layers_outlined, l.settingsSectionWine, () => _wineSection(l)),
      (Icons.sports_esports_outlined, l.settingsSectionDos, () => _dosSection(l)),
      (Icons.cloud_outlined, l.settingsSectionOnline, () => _onlineSection(l)),
      (Icons.storefront_outlined, l.settingsSectionGog, () => _gogSection(l)),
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
            foregroundColor: Colors.white,
            elevation: 0,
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
              ? const Center(
                  child: CircularProgressIndicator(color: YalinColors.turquoise),
                )
              : Row(
                  children: [
                    SizedBox(
                      width: 190,
                      child: ListView(
                        padding: const EdgeInsets.only(top: 16),
                        children: [
                          for (var i = 0; i < sections.length; i++)
                            ListTile(
                              dense: true,
                              selected: _section == i,
                              selectedTileColor: YalinColors.turquoise.withValues(alpha: 0.12),
                              selectedColor: YalinColors.turquoise,
                              textColor: YalinColors.textSecondary,
                              iconColor: YalinColors.textSecondary,
                              leading: Icon(sections[i].$1, size: 18),
                              title: Text(sections[i].$2),
                              onTap: () => setState(() => _section = i),
                            ),
                        ],
                      ),
                    ),
                    const VerticalDivider(width: 1, color: YalinColors.divider),
                    Expanded(child: sections[current].$3()),
                  ],
                ),
        ),
      ),
    );
  }
}
