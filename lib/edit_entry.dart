part of 'main.dart';

// ---------------------------------------------------------------------------
// Édition libre d'un élément de la bibliothèque : nom, catégorie,
// sous-catégorie, commande de lancement, image, version de Wine, vitesse
// DOS, ouverture du dossier et suppression.
// ---------------------------------------------------------------------------

/// Ouvre le dialogue "Modifier" et applique les changements. Retourne true
/// si quelque chose a changé (ou si l'élément a été supprimé), pour que
/// l'appelant rafraîchisse sa liste.
Future<bool> showEditEntryDialog(BuildContext context, AppEntry entry) async {
  final key = await AppDatabase.instance.getSetting('rawg_api_key');
  final runners = await WineRunnerHelper.listInstalled();
  final nearby = await BannerHelper.imagesNear(entry.path ?? '');
  if (!context.mounted) return false;
  final result = await showDialog<Map<String, Object?>>(
    context: context,
    builder: (dialogContext) => _EditEntryDialog(
      entry: entry,
      rawgConfigured: key != null && key.trim().isNotEmpty,
      installedRunners: runners,
      nearbyImages: nearby,
      pickImage: () async {
        try {
          final src = await nativePick(dialogContext, folder: false);
          if (src == null || src.isEmpty) return null;
          return await BannerHelper.importFile(src, entry.name);
        } catch (_) {
          return null;
        }
      },
      autoBanner: () => BannerHelper.auto(entry.name, key),
    ),
  );
  if (result == null) return false;
  if (result['deleted'] == true) return true;
  await applyEntryEdit(entry, result);
  return true;
}

/// Demande confirmation puis retire [entries] de la bibliothèque (les
/// fichiers eux-mêmes ne sont jamais supprimés). Retourne true si fait.
Future<bool> confirmDeleteEntries(
  BuildContext context,
  List<AppEntry> entries,
) async {
  if (entries.isEmpty) return false;
  final l = AppLocalizations.of(context)!;
  final ok = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: YalinColors.container,
      scrollable: true,
      title: Text(l.deleteEntriesTitle, style: TextStyle(color: YalinColors.textPrimary)),
      content: Text(
        entries.length == 1
            ? l.deleteOneBody(entries.first.name)
            : l.deleteEntriesBody(entries.length),
        style: TextStyle(color: YalinColors.textSecondary, fontSize: 13),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l.deleteButton, style: TextStyle(color: YalinColors.danger)),
        ),
      ],
    ),
  );
  if (ok != true) return false;

  for (final e in entries) {
    final banner = e.bannerPath;
    if (banner != null) {
      try {
        File(banner).deleteSync();
      } catch (_) {}
    }
  }
  await AppDatabase.instance.deleteEntries(
    entries.map((e) => e.path).whereType<String>().toList(),
  );
  return true;
}

/// Enregistre dans la base les modifications faites dans le dialogue.
Future<void> applyEntryEdit(AppEntry entry, Map<String, Object?> result) async {
  final path = entry.path;
  if (path == null) return;

  final newName = ((result['name'] as String?) ?? entry.name).trim();
  final category = (result['category'] as String?) ?? (entry.category ?? 'Jeux');
  final subcategory = ((result['subcategory'] as String?) ?? '').trim();
  final execText = ((result['exec'] as String?) ?? entry.exec).trim();
  final execEdited = execText.isNotEmpty && execText != entry.exec;

  await AppDatabase.instance.updateEntryFields(
    entry,
    name: newName.isEmpty ? entry.name : newName,
    category: category,
    subcategory: subcategory,
    exec: execText.isEmpty ? entry.exec : execText,
  );

  // Image de bannière.
  final newBanner = result['bannerPath'] as String?;
  final speed = result['speed'] as String?;
  final clear = result['clearBanner'] == true && newBanner == null;
  await AppDatabase.instance.updateEntryExtras(
    path,
    speed: speed,
    bannerPath: newBanner,
    clearBanner: clear,
  );
  final old = entry.bannerPath;
  if (old != null && (clear || (newBanner != null && newBanner != old))) {
    try {
      File(old).deleteSync();
    } catch (_) {}
  }

  // Vitesse DOS : la config DOSBox du jeu est réécrite.
  if ((entry.extension == 'dos' || entry.extension == 'bas') &&
      speed != null &&
      speed != entry.speed) {
    final isQBasic = entry.extension == 'bas';
    final qExe = isQBasic ? await QBasicHelper.installedExeName() : null;
    // Programme QBasic sans QBASIC.EXE enregistré : rien à réécrire.
    if (!isQBasic || qExe != null) {
      await DosHelper.writeConfig(
        gameDir: p.dirname(path),
        exeName: p.basename(path),
        speed: speed,
        confName: entry.name,
        qbasicDir: isQBasic ? QBasicHelper.dirPath : null,
        qbasicExe: qExe,
      );
    }
  }

  // Réglages de lancement changés (terminal d'un script, réglages Ruffle) :
  // la commande est reconstruite — sauf si l'utilisateur a modifié la
  // commande lui-même dans le même enregistrement.
  final newOptions = result['options'];
  final askFile = result['askFile'] == true;
  final prevAskFile = entry.launchOptions['askFile'] == true;
  var optionsSaved = false;
  if (!execEdited &&
      result['optionsChanged'] == true &&
      newOptions is Map &&
      (entry.extension == 'swf' || entry.extension == 'sh')) {
    final opts = Map<String, Object?>.from(newOptions);
    opts.remove('askFile');
    if (askFile) opts['askFile'] = true;
    String? rebuilt;
    if (entry.extension == 'swf') {
      final ruffle = await RuffleLaunch.resolveCommand();
      if (ruffle != null) rebuilt = RuffleLaunch.buildExec(ruffle, path, opts);
    } else {
      final terminal = await SystemHelper.findTerminalEmulator();
      // Script lancé via l'enveloppe d'isolation : on la garde.
      final safe = p.basenameWithoutExtension(path).replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
      final wrapper = p.join(
        Platform.environment['HOME'] ?? '',
        '.local',
        'share',
        'yalin',
        'launchers',
        '$safe.sh',
      );
      final usesWrapper = entry.exec.contains(wrapper);
      rebuilt = ShellLaunch.buildExec(
        usesWrapper ? wrapper : path,
        opts,
        terminal,
        workDir: ShellLaunch.ensureWorkDir(path),
      );
    }
    await AppDatabase.instance.updateEntryExtras(path, exec: rebuilt, options: opts);
    optionsSaved = true;
  }
  // « Demander un fichier à chaque lancement » : valable pour tous les
  // types d'éléments.
  if (!optionsSaved && askFile != prevAskFile) {
    final opts = Map<String, Object?>.from(entry.launchOptions);
    if (askFile) {
      opts['askFile'] = true;
    } else {
      opts.remove('askFile');
    }
    await AppDatabase.instance.updateEntryExtras(path, options: opts);
  }

  // Version de Wine changée : la commande est reconstruite (en gardant
  // l'isolation du préfixe) — sauf si l'utilisateur a modifié la commande
  // lui-même dans le même enregistrement : sa commande a priorité.
  if (!execEdited && entry.handler == 'wine' && result['runnerChanged'] == true) {
    final folder = result['runner'] as String?;
    final isolated = entry.exec.contains('.yalin/wineprefix');
    // Préfixe personnalisé (programme installé par Yalın, ou dossier choisi) :
    // conservé tel quel. Le préfixe par défaut d'une version de Wine
    // (un dossier directement sous prefixes/) change avec la version.
    var keptPrefix = RegExp(r"WINEPREFIX='([^']*)'").firstMatch(entry.exec)?.group(1);
    if (keptPrefix != null && p.dirname(keptPrefix) == WineRunnerHelper.prefixesPath) {
      keptPrefix = null;
    }
    String? newExec;
    if (folder == null) {
      newExec = WineRunnerHelper.systemExec(path, isolated: isolated, prefix: keptPrefix);
    } else {
      final r = await WineRunnerHelper.findInstalled(folder);
      if (r != null) {
        newExec = WineRunnerHelper.execFor(
          runner: r,
          path: path,
          isolated: isolated,
          prefix: keptPrefix,
        );
      }
    }
    if (newExec != null) {
      await AppDatabase.instance.updateEntryExtras(
        path,
        exec: newExec,
        runner: folder,
        updateRunner: true,
      );
    }
  }

  // Options de performance et profil de manette (si activés dans
  // Paramètres) : relit les options déjà enregistrées pour ne rien écraser.
  final perfOptions = result['perfOptions'];
  if (perfOptions is Map) {
    final row = await AppDatabase.instance.getCategorization(path);
    final latest = <String, Object?>{};
    final raw = row?['options'];
    if (raw is String && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map) latest.addAll(Map<String, Object?>.from(decoded));
      } catch (_) {}
    }
    if (perfOptions['mangohud'] == true) {
      latest[PerfHelper.mangohudKey] = true;
    } else {
      latest.remove(PerfHelper.mangohudKey);
    }
    if (perfOptions['gamemode'] == true) {
      latest[PerfHelper.gamemodeKey] = true;
    } else {
      latest.remove(PerfHelper.gamemodeKey);
    }
    final profile = perfOptions['gamepadProfile'] as String? ?? 'auto';
    if (profile != 'auto') {
      latest[PerfHelper.gamepadKey] = profile;
    } else {
      latest.remove(PerfHelper.gamepadKey);
    }
    await AppDatabase.instance.updateEntryExtras(path, options: latest);
  }
}

class _EditEntryDialog extends StatefulWidget {
  final AppEntry entry;
  final bool rawgConfigured;
  final Future<String?> Function() pickImage;
  final Future<String?> Function() autoBanner;
  final List<InstalledRunner> installedRunners;
  final List<String> nearbyImages;
  const _EditEntryDialog({
    required this.entry,
    required this.rawgConfigured,
    required this.pickImage,
    required this.autoBanner,
    required this.installedRunners,
    required this.nearbyImages,
  });

  @override
  State<_EditEntryDialog> createState() => _EditEntryDialogState();
}

class _EditEntryDialogState extends State<_EditEntryDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _subcategoryController;
  late final TextEditingController _execController;
  late String _category;
  String? _bannerPath;
  bool _clearBanner = false;
  String? _speed;
  String? _runner; // Version privée de Wine (dossier), null = système
  bool _runnerChanged = false;
  late Map<String, Object?> _options; // Réglages de lancement (terminal, Ruffle)
  bool _optionsChanged = false;
  bool _askFile = false; // Demander un fichier à chaque lancement
  // Fonctions activées dans Paramètres (désactivées par défaut).
  bool _perfEnabled = false;
  bool _gamepadEnabled = false;
  bool _savesEnabled = false;
  bool _mangohud = false;
  bool _gamemode = false;
  bool _perfMissing = false;
  String _gamepadProfile = 'auto';
  final TextEditingController _bnGameController = TextEditingController();
  bool _busy = false;
  String? _message;
  String? _dxvkPrefix;
  String? _dxvkVersion;
  String? _vkd3dVersion;
  bool _dxvkBusy = false;
  // Copies créées pendant cette session d'édition (pour nettoyer celles
  // qui ne sont finalement pas retenues).
  final List<String> _created = [];

  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    _nameController = TextEditingController(text: e.name);
    _subcategoryController = TextEditingController(text: e.subcategory ?? '');
    _execController = TextEditingController(text: e.exec);
    _category = (e.category != null && e.category!.isNotEmpty) ? e.category! : 'Jeux';
    _bannerPath = e.bannerPath;
    _speed = e.speed ?? 'auto';
    _runner = e.runner;
    final saved = e.launchOptions;
    _options = (saved.isEmpty && e.extension == 'sh') ? ShellLaunch.guess(e.exec) : saved;
    _askFile = saved['askFile'] == true;
    _mangohud = saved[PerfHelper.mangohudKey] == true;
    _gamemode = saved[PerfHelper.gamemodeKey] == true;
    _gamepadProfile = (saved[PerfHelper.gamepadKey] as String?) ?? 'auto';
    _loadFeatureFlags();
    if (e.handler == 'wine') _loadDxvk();
  }

  Future<void> _loadDxvk() async {
    final prefix = await DxvkHelper.prefixFromExec(
      widget.entry.exec,
      runner: widget.entry.runner,
    );
    if (prefix == null) return;
    final dv = await DxvkHelper.installedVersion(prefix, DxvkKind.dxvk);
    final vv = await DxvkHelper.installedVersion(prefix, DxvkKind.vkd3d);
    if (!mounted) return;
    setState(() {
      _dxvkPrefix = prefix;
      _dxvkVersion = dv;
      _vkd3dVersion = vv;
    });
  }

  Future<void> _runDxvk(DxvkKind kind, String action) async {
    final l = AppLocalizations.of(context)!;
    final prefix = _dxvkPrefix;
    if (prefix == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l.dxvkNoPrefix),
          backgroundColor: YalinColors.container,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() => _dxvkBusy = true);
    var err = DxvkInstallError.none;
    var removeOk = true;
    if (action == 'remove') {
      removeOk = await DxvkHelper.remove(prefix, kind);
    } else {
      err = await DxvkHelper.install(prefix, kind);
    }
    await _loadDxvk();
    if (!mounted) return;
    setState(() => _dxvkBusy = false);
    final v = kind == DxvkKind.dxvk ? _dxvkVersion : _vkd3dVersion;
    final String msg;
    if (action == 'remove') {
      msg = removeOk ? l.dxvkRemoved : l.dxvkInvalidPrefix;
    } else {
      switch (err) {
        case DxvkInstallError.none:
          msg = l.dxvkInstalled(v ?? '');
          break;
        case DxvkInstallError.invalidPrefix:
          msg = l.dxvkInvalidPrefix;
          break;
        case DxvkInstallError.missingZstd:
          msg = l.dxvkZstdMissing;
          break;
        case DxvkInstallError.failed:
          msg = l.dxvkFailed;
          break;
      }
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: YalinColors.container,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  Future<void> _loadFeatureFlags() async {
    final db = AppDatabase.instance;
    final perf = await db.getSetting('feature_performance') == 'true';
    final pad = await db.getSetting('feature_gamepad') == 'true';
    final saves = await db.getSetting('feature_saves') == 'true';
    final missing = perf &&
        await PerfHelper.anyMissing({
          PerfHelper.mangohudKey: _mangohud,
          PerfHelper.gamemodeKey: _gamemode,
        });
    if (!mounted) return;
    setState(() {
      _perfEnabled = perf;
      _gamepadEnabled = pad;
      _savesEnabled = saves;
      _perfMissing = missing;
    });
  }

  Future<void> _refreshPerfMissing() async {
    if (!_perfEnabled) return;
    final missing = await PerfHelper.anyMissing({
      PerfHelper.mangohudKey: _mangohud,
      PerfHelper.gamemodeKey: _gamemode,
    });
    if (mounted) setState(() => _perfMissing = missing);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _subcategoryController.dispose();
    _execController.dispose();
    _bnGameController.dispose();
    super.dispose();
  }

  /// Ajoute --exec="launch CODE" à la commande (Battle.net).
  void _addBattleNetArg() {
    final code = _bnGameController.text.trim().replaceAll(RegExp(r'["\\]'), '');
    if (code.isEmpty) return;
    final arg = '--exec="launch $code"';
    final current = _execController.text.trimRight();
    if (current.contains(arg)) return;
    _execController.text = current.isEmpty ? arg : '$current $arg';
    setState(() {});
  }

  void _cleanup(String? keep) {
    for (final f in _created) {
      if (f != keep) {
        try {
          File(f).deleteSync();
        } catch (_) {}
      }
    }
  }

  Future<void> _choose() async {
    setState(() {
      _busy = true;
      _message = null;
    });
    final path = await widget.pickImage();
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (path != null) {
        _created.add(path);
        _bannerPath = path;
        _clearBanner = false;
      }
    });
  }

  Future<void> _auto() async {
    final l = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _message = null;
    });
    final path = await widget.autoBanner();
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (path != null) {
        _created.add(path);
        _bannerPath = path;
        _clearBanner = false;
      } else {
        _message = l.bannerAutoNotFound;
      }
    });
  }

  /// Laisse choisir une image déjà présente dans le dossier du jeu.
  Future<void> _pickFromFolder() async {
    final l = AppLocalizations.of(context)!;
    final picked = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: YalinColors.container,
        title: Text(
          l.bannerFromFolderTitle,
          style: TextStyle(color: YalinColors.textPrimary, fontSize: 15),
        ),
        content: SizedBox(
          width: 520,
          height: 340,
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 16 / 10,
            ),
            itemCount: widget.nearbyImages.length,
            itemBuilder: (context, i) {
              final path = widget.nearbyImages[i];
              return GestureDetector(
                onTap: () => Navigator.of(dialogContext).pop(path),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.file(
                    File(path),
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(
                      color: YalinColors.surface,
                      child: Icon(
                        Icons.broken_image_outlined,
                        color: YalinColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
    if (picked == null || !mounted) return;
    final imported = await BannerHelper.importFile(picked, widget.entry.name);
    if (!mounted) return;
    setState(() {
      if (imported != null) {
        _created.add(imported);
        _bannerPath = imported;
        _clearBanner = false;
        _message = null;
      } else {
        _message = l.bannerAutoNotFound;
      }
    });
  }

  /// Dossier à ouvrir : le dossier du fichier importé (ou le dossier
  /// lui-même), ou null si l'élément n'a pas de chemin réel.
  String? _folderToOpen() {
    final path = widget.entry.path;
    if (path == null || path.isEmpty) return null;
    try {
      if (FileSystemEntity.isDirectorySync(path)) return path;
      if (File(path).existsSync()) return p.dirname(path);
    } catch (_) {}
    return null;
  }

  Future<void> _delete() async {
    final done = await confirmDeleteEntries(context, [widget.entry]);
    if (!done) return;
    SoundHelper.play(SoundCue.delete);
    if (!mounted) return;
    _cleanup(null);
    Navigator.of(context).pop(<String, Object?>{'deleted': true});
  }

  Future<void> _deleteForever() async {
    final done =
        await confirmPermanentDeleteEntries(context, [widget.entry]);
    if (!done) return;
    SoundHelper.play(SoundCue.delete);
    if (!mounted) return;
    _cleanup(null);
    Navigator.of(context).pop(<String, Object?>{'deleted': true});
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final banner = _bannerPath;
    final hasBanner = banner != null && File(banner).existsSync();
    final isDos = widget.entry.extension == 'dos' || widget.entry.extension == 'bas';
    final isWine = widget.entry.handler == 'wine';
    final folder = _folderToOpen();
    final sectionStyle = TextStyle(
      color: YalinColors.turquoise,
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.8,
    );
    final linkStyle = TextStyle(color: YalinColors.turquoise, fontSize: 12.5);
    final greyStyle = TextStyle(color: YalinColors.textSecondary, fontSize: 11.5);
    final speeds = <(String, String)>[
      ('auto', l.dosSpeedAuto),
      ('slow', l.dosSpeedSlow),
      ('normal', l.dosSpeedNormal),
      ('fast', l.dosSpeedFast),
      ('max', l.dosSpeedMax),
    ];
    final categories = <String>['Jeux', 'Utilitaire'];
    if (!categories.contains(_category)) categories.add(_category);
    String categoryLabel(String c) => c == 'Jeux'
        ? l.categoryGames
        : c == 'Utilitaire'
            ? l.categoryUtility
            : c;

    Widget dxvkRow(String title, DxvkKind kind, String? version) {
      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: YalinColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    version == null
                        ? l.dxvkNotInstalled
                        : l.dxvkInstalled(version),
                    style: TextStyle(
                      color: version == null
                          ? YalinColors.textSecondary
                          : YalinColors.turquoise,
                      fontSize: 11.5,
                    ),
                  ),
                ),
              ],
            ),
            Wrap(
              spacing: 4,
              children: [
                TextButton(
                  onPressed:
                      _dxvkBusy ? null : () => _runDxvk(kind, 'install'),
                  child: Text(
                    version == null ? l.dxvkInstall : l.dxvkUpdate,
                    style: linkStyle,
                  ),
                ),
                if (version != null)
                  TextButton(
                    onPressed:
                        _dxvkBusy ? null : () => _runDxvk(kind, 'remove'),
                    child: Text(
                      l.dxvkRemove,
                      style: TextStyle(color: YalinColors.danger, fontSize: 12),
                    ),
                  ),
              ],
            ),
          ],
        ),
      );
    }

    return AlertDialog(
      backgroundColor: YalinColors.container,
      title: Text(
        l.editEntryTitle(widget.entry.name),
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 15),
      ),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _nameController,
                style: TextStyle(color: YalinColors.textPrimary),
                decoration: InputDecoration(
                  labelText: l.editNameLabel,
                  labelStyle: TextStyle(color: YalinColors.textSecondary),
                ),
              ),
              const SizedBox(height: 14),
              Text(l.categoryLabel, style: TextStyle(color: YalinColors.textSecondary)),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: [
                  for (final c in categories)
                    ChoiceChip(
                      label: Text(categoryLabel(c)),
                      selected: _category == c,
                      onSelected: (_) => setState(() => _category = c),
                    ),
                ],
              ),
              TextField(
                controller: _subcategoryController,
                style: TextStyle(color: YalinColors.textPrimary),
                decoration: InputDecoration(
                  labelText: l.subcategoryLabel,
                  labelStyle: TextStyle(color: YalinColors.textSecondary),
                ),
              ),
              const SizedBox(height: 18),
              Text(l.bannerSection, style: sectionStyle),
              const SizedBox(height: 8),
              Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: YalinColors.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                clipBehavior: Clip.antiAlias,
                child: hasBanner
                    ? Image.file(
                        File(banner),
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => const SizedBox.shrink(),
                      )
                    : Center(
                        child: Text(
                          l.bannerNone,
                          style: TextStyle(color: YalinColors.textSecondary, fontSize: 12),
                        ),
                      ),
              ),
              const SizedBox(height: 6),
              if (_busy)
                LinearProgressIndicator(color: YalinColors.turquoise, minHeight: 2),
              Wrap(
                spacing: 4,
                children: [
                  TextButton(
                    onPressed: _busy ? null : _choose,
                    child: Text(l.bannerChange, style: linkStyle),
                  ),
                  if (widget.nearbyImages.isNotEmpty)
                    TextButton(
                      onPressed: _busy ? null : _pickFromFolder,
                      child: Text(l.bannerFromFolder, style: linkStyle),
                    ),
                  TextButton(
                    onPressed: _busy ? null : _auto,
                    child: Text(l.bannerAuto, style: linkStyle),
                  ),
                  if (hasBanner)
                    TextButton(
                      onPressed: _busy
                          ? null
                          : () => setState(() {
                                _bannerPath = null;
                                _clearBanner = true;
                              }),
                      child: Text(
                        l.bannerRemove,
                        style: TextStyle(color: YalinColors.textSecondary, fontSize: 12.5),
                      ),
                    ),
                ],
              ),
              if (_message != null)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    _message!,
                    style: TextStyle(color: YalinColors.warning, fontSize: 11.5),
                  ),
                ),
              if (widget.rawgConfigured)
                TextButton(
                  onPressed: () => SystemHelper.openUrl(RawgHelper.siteUrl),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    l.rawgCredit,
                    style: TextStyle(color: YalinColors.textSecondary, fontSize: 11),
                  ),
                ),
              if (isDos) ...[
                const SizedBox(height: 14),
                Text(l.speedSection, style: sectionStyle),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final o in speeds)
                      ChoiceChip(
                        label: Text(o.$2, style: const TextStyle(fontSize: 12)),
                        selected: _speed == o.$1,
                        onSelected: (_) => setState(() => _speed = o.$1),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(l.dosSpeedHint, style: greyStyle),
              ],
              if (isWine && widget.installedRunners.isNotEmpty) ...[
                const SizedBox(height: 14),
                Text(l.wineVersionSection, style: sectionStyle),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    ChoiceChip(
                      label: Text(l.wineRunnersSystem, style: const TextStyle(fontSize: 12)),
                      selected: _runner == null,
                      onSelected: (_) => setState(() {
                        _runner = null;
                        _runnerChanged = true;
                      }),
                    ),
                    for (final r in widget.installedRunners)
                      ChoiceChip(
                        label: Text(r.label, style: const TextStyle(fontSize: 12)),
                        selected: _runner == r.folder,
                        onSelected: (_) => setState(() {
                          _runner = r.folder;
                          _runnerChanged = true;
                        }),
                      ),
                  ],
                ),
              ],
              if (_gamepadEnabled) ...[
                const SizedBox(height: 14),
                Text(l.gamepadProfileSection, style: sectionStyle),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final p in GamepadProfile.values)
                      ChoiceChip(
                        label: Text(
                          GamepadProfile.label(p, l),
                          style: const TextStyle(fontSize: 12),
                        ),
                        selected: _gamepadProfile == p,
                        onSelected: (_) => setState(() => _gamepadProfile = p),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(l.gamepadProfileHint, style: greyStyle),
              ],
              if (_perfEnabled) ...[
                const SizedBox(height: 14),
                Text(l.featurePerformanceTitle, style: sectionStyle),
                const SizedBox(height: 4),
                SwitchListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  activeThumbColor: YalinColors.turquoise,
                  title: Text(
                    l.perfMangoHud,
                    style: TextStyle(color: YalinColors.textPrimary, fontSize: 13.5),
                  ),
                  value: _mangohud,
                  onChanged: (v) async {
                    setState(() => _mangohud = v);
                    await _refreshPerfMissing();
                  },
                ),
                SwitchListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  activeThumbColor: YalinColors.turquoise,
                  title: Text(
                    l.perfGameMode,
                    style: TextStyle(color: YalinColors.textPrimary, fontSize: 13.5),
                  ),
                  value: _gamemode,
                  onChanged: (v) async {
                    setState(() => _gamemode = v);
                    await _refreshPerfMissing();
                  },
                ),
                Text(l.perfHint, style: greyStyle),
                if (_perfMissing) ...[
                  const SizedBox(height: 4),
                  Text(
                    l.perfMissingTools,
                    style: TextStyle(color: YalinColors.warning, fontSize: 11.5),
                  ),
                ],
              ],
              if (_savesEnabled) ...[
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => showSavesDialog(context, widget.entry),
                    icon: Icon(Icons.save_outlined, size: 17, color: YalinColors.turquoise),
                    label: Text(l.savesButton, style: linkStyle),
                  ),
                ),
              ],
              if (widget.entry.extension == 'swf' || widget.entry.extension == 'sh') ...[
                const SizedBox(height: 18),
                LaunchOptionsEditor(
                  kind: widget.entry.extension!,
                  initial: _options,
                  onChanged: (o) {
                    _options = o;
                    _optionsChanged = true;
                  },
                ),
              ],
              const SizedBox(height: 10),
              SwitchListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                activeThumbColor: YalinColors.turquoise,
                title: Text(
                  l.askFileAtLaunch,
                  style: TextStyle(color: YalinColors.textPrimary, fontSize: 13.5),
                ),
                subtitle: Text(l.askFileAtLaunchHint, style: greyStyle),
                value: _askFile,
                onChanged: (v) => setState(() => _askFile = v),
              ),
              if (isWine) ...[
                const SizedBox(height: 8),
                Text(l.battleNetSection, style: sectionStyle),
                const SizedBox(height: 6),
                Text(l.battleNetHint, style: greyStyle),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _bnGameController,
                        style: TextStyle(color: YalinColors.textPrimary),
                        decoration: InputDecoration(
                          labelText: l.battleNetGameLabel,
                          labelStyle: TextStyle(color: YalinColors.textSecondary),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: _addBattleNetArg,
                      child: Text(l.battleNetAddArg, style: linkStyle),
                    ),
                  ],
                ),
              ],
              if (isWine) ...[
                const SizedBox(height: 16),
                Text(l.dxvkSection, style: sectionStyle),
                const SizedBox(height: 4),
                Text(l.dxvkHint, style: greyStyle),
                if (_dxvkBusy)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      l.dxvkWorking,
                      style: TextStyle(
                        color: YalinColors.turquoise,
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                dxvkRow(l.dxvkName, DxvkKind.dxvk, _dxvkVersion),
                dxvkRow(l.vkd3dName, DxvkKind.vkd3d, _vkd3dVersion),
              ],
              const SizedBox(height: 18),
              Text(l.editCommandLabel, style: sectionStyle),
              const SizedBox(height: 6),
              TextField(
                controller: _execController,
                minLines: 1,
                maxLines: 4,
                style: TextStyle(
                  color: YalinColors.textPrimary,
                  fontSize: 12,
                  fontFamily: 'monospace',
                ),
              ),
              const SizedBox(height: 4),
              Text(l.editCommandHint, style: greyStyle),
              const SizedBox(height: 10),
              Wrap(
                spacing: 4,
                children: [
                  if (folder != null)
                    TextButton(
                      onPressed: () => SystemHelper.openUrl(folder),
                      child: Text(l.openFolderButton, style: linkStyle),
                    ),
                  TextButton(
                    onPressed: _delete,
                    child: Text(
                      l.deleteButton,
                      style: TextStyle(color: YalinColors.danger, fontSize: 12.5),
                    ),
                  ),
                  TextButton(
                    onPressed: _deleteForever,
                    child: Text(
                      l.deleteForeverButton,
                      style: TextStyle(
                        color: YalinColors.danger,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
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
          onPressed: () {
            _cleanup(null);
            Navigator.of(context).pop();
          },
          child: Text(l.cancel),
        ),
        TextButton(
          onPressed: () {
            _cleanup(_bannerPath);
            Navigator.of(context).pop(<String, Object?>{
              'name': _nameController.text,
              'category': _category,
              'subcategory': _subcategoryController.text,
              'exec': _execController.text,
              'bannerPath': _bannerPath,
              'clearBanner': _clearBanner,
              'speed': isDos ? _speed : null,
              'runner': _runner,
              'runnerChanged': _runnerChanged,
              'options': _options,
              'optionsChanged': _optionsChanged,
              'askFile': _askFile,
              'perfOptions': <String, Object?>{
                PerfHelper.mangohudKey: _mangohud,
                PerfHelper.gamemodeKey: _gamemode,
                PerfHelper.gamepadKey: _gamepadProfile,
              },
            });
          },
          child: Text(l.save, style: TextStyle(color: YalinColors.turquoise)),
        ),
      ],
    );
  }
}
