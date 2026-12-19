part of 'main.dart';

// ---------------------------------------------------------------------------
// Gestion de la bibliothèque : tous les éléments importés dans une liste
// filtrable. Un clic ouvre l'édition libre ; la sélection multiple permet
// de changer la catégorie ou de supprimer plusieurs éléments d'un coup.
// ---------------------------------------------------------------------------
class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  List<AppEntry> _all = [];
  bool _loading = true;
  final Set<String> _selected = {}; // Chemins des éléments cochés
  final TextEditingController _filter = TextEditingController();

  @override
  void initState() {
    super.initState();
    _reload();
  }

  @override
  void dispose() {
    _filter.dispose();
    super.dispose();
  }

  bool _savesEnabled = false;

  Future<void> _reload() async {
    _savesEnabled =
        await AppDatabase.instance.getSetting('feature_saves') == 'true';
    final list = await AppDatabase.instance.listLibrary();
    if (!mounted) return;
    setState(() {
      _all = list;
      _loading = false;
      final existing = list.map((e) => e.path).whereType<String>().toSet();
      _selected.removeWhere((path) => !existing.contains(path));
    });
  }

  List<AppEntry> get _visible {
    final q = _filter.text.trim().toLowerCase();
    if (q.isEmpty) return _all;
    return _all.where((e) {
      final hay = '${e.name} ${e.category ?? ''} ${e.subcategory ?? ''}'.toLowerCase();
      return hay.contains(q);
    }).toList();
  }

  List<AppEntry> get _selectedEntries =>
      _all.where((e) => e.path != null && _selected.contains(e.path)).toList();

  Future<void> _edit(AppEntry entry) async {
    final changed = await showEditEntryDialog(context, entry);
    if (changed) await _reload();
  }

  Future<void> _deleteSelected() async {
    final done = await confirmDeleteEntries(context, _selectedEntries);
    if (done) {
      SoundHelper.play(SoundCue.delete);
      _selected.clear();
      await _reload();
    }
  }

  Future<void> _deleteForeverSelected() async {
    final done =
        await confirmPermanentDeleteEntries(context, _selectedEntries);
    if (done) {
      SoundHelper.play(SoundCue.delete);
      _selected.clear();
      await _reload();
    }
  }

  Future<void> _changeCategory() async {
    final entries = _selectedEntries;
    if (entries.isEmpty) return;
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => _BulkCategoryDialog(count: entries.length),
    );
    if (result == null) return;
    await AppDatabase.instance.setCategoryFor(
      entries,
      result['category'] ?? 'Jeux',
      (result['subcategory'] ?? '').trim(),
    );
    await _reload();
  }

  void _toggleAll(List<AppEntry> visible) {
    setState(() {
      final paths = visible.map((e) => e.path).whereType<String>().toSet();
      if (paths.isNotEmpty && paths.every(_selected.contains)) {
        _selected.removeAll(paths);
      } else {
        _selected.addAll(paths);
      }
    });
  }

  Widget _thumb(AppEntry e) {
    final scale = appBannerScale.value;
    final w = 48.0 * scale;
    final h = 28.0 * scale;
    final banner = e.bannerPath;
    if (banner != null && File(banner).existsSync()) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Image.file(
          File(banner),
          width: w,
          height: h,
          fit: BoxFit.cover,
          errorBuilder: (c, err, s) => SizedBox(width: w, height: h),
        ),
      );
    }
    final iconPath = IconResolver.resolve(e.icon);
    if (iconPath != null) {
      return SizedBox(
        width: 48,
        height: 28,
        child: Center(
          child: Image.file(
            File(iconPath),
            width: 24,
            height: 24,
            fit: BoxFit.contain,
            errorBuilder: (c, err, s) => Icon(
              Icons.apps,
              size: 20,
              color: YalinColors.textSecondary,
            ),
          ),
        ),
      );
    }
    return SizedBox(
      width: w,
      height: h,
      child: Icon(Icons.apps, size: 20, color: YalinColors.textSecondary),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final visible = _visible;
    final hasSelection = _selected.isNotEmpty;

    String categoryText(AppEntry e) {
      final cat = e.category ?? '';
      final label = cat == 'Jeux'
          ? l.categoryGames
          : cat == 'Utilitaire'
              ? l.categoryUtility
              : cat;
      final sub = e.subcategory ?? '';
      return [label, sub].where((s) => s.isNotEmpty).join(' · ');
    }

    String typeOriginText(AppEntry e) {
      final type = EntryInfo.typeLabel(l, e.extension);
      final origin = EntryInfo.originLabel(
        l,
        extension: e.extension,
        handler: e.handler,
        keywords: e.keywords,
      );
      return '${l.labelFileType}: $type · ${l.labelOrigin}: $origin';
    }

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
            // Boutons à droite : en mode sans bordure, le haut gauche de la
            // fenêtre sert à la déplacer.
            automaticallyImplyLeading: false,
            title: Text(hasSelection ? l.selectedCount(_selected.length) : l.libraryTitle),
            actions: [
              if (hasSelection) ...[
                IconButton(
                  tooltip: l.bulkCategoryButton,
                  icon: const Icon(Icons.drive_file_move_outline),
                  onPressed: _changeCategory,
                ),
                IconButton(
                  tooltip: l.deleteButton,
                  icon: Icon(Icons.delete_outline, color: YalinColors.danger),
                  onPressed: _deleteSelected,
                ),
                IconButton(
                  tooltip: l.deleteForeverButton,
                  icon: Icon(
                    Icons.delete_forever_outlined,
                    color: YalinColors.danger,
                  ),
                  onPressed: _deleteForeverSelected,
                ),
              ],
              IconButton(
                tooltip: l.close,
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              const SizedBox(width: 6),
            ],
          ),
          body: _loading
              ? Center(
                  child: CircularProgressIndicator(color: YalinColors.turquoise),
                )
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _filter,
                              onChanged: (_) => setState(() {}),
                              style: TextStyle(color: YalinColors.textPrimary),
                              decoration: InputDecoration(
                                hintText: l.librarySearchHint,
                                hintStyle: TextStyle(color: YalinColors.textSecondary),
                                prefixIcon: Icon(Icons.search_rounded, color: YalinColors.textSecondary),
                                suffixIcon: _filter.text.isEmpty
                                    ? null
                                    : IconButton(
                                        tooltip: l.clearSearch,
                                        icon: Icon(
                                          Icons.close_rounded,
                                          size: 18,
                                          color: YalinColors.textSecondary,
                                        ),
                                        onPressed: () {
                                          _filter.clear();
                                          setState(() {});
                                        },
                                      ),
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          TextButton(
                            onPressed: visible.isEmpty ? null : () => _toggleAll(visible),
                            child: Text(
                              l.selectAll,
                              style: TextStyle(color: YalinColors.turquoise, fontSize: 12.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 0, 16, 4),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          l.libraryCount(visible.length),
                          style: TextStyle(color: YalinColors.textSecondary, fontSize: 11.5),
                        ),
                      ),
                    ),
                    Expanded(
                      child: visible.isEmpty
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Text(
                                  l.libraryEmpty,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: YalinColors.textSecondary),
                                ),
                              ),
                            )
                          : ListView.builder(
                              itemCount: visible.length,
                              itemBuilder: (context, index) {
                                final e = visible[index];
                                final path = e.path;
                                final checked = path != null && _selected.contains(path);
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 2,
                                  ),
                                  child: ListTile(
                                  dense: true,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    side: BorderSide(
                                      color: checked
                                          ? YalinColors.accent.withValues(alpha: 0.45)
                                          : YalinColors.divider.withValues(alpha: 0.6),
                                    ),
                                  ),
                                  tileColor: checked
                                      ? YalinColors.accent.withValues(alpha: 0.08)
                                      : YalinColors.container.withValues(alpha: 0.55),
                                  leading: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Checkbox(
                                        value: checked,
                                        activeColor: YalinColors.turquoise,
                                        onChanged: path == null
                                            ? null
                                            : (v) => setState(() {
                                                  if (v == true) {
                                                    _selected.add(path);
                                                  } else {
                                                    _selected.remove(path);
                                                  }
                                                }),
                                      ),
                                      _thumb(e),
                                    ],
                                  ),
                                  title: Text(
                                    e.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(color: YalinColors.textPrimary),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        categoryText(e),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: YalinColors.textSecondary,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                      Text(
                                        typeOriginText(e),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: YalinColors.turquoise,
                                          fontSize: 11,
                                        ),
                                      ),
                                      if (PlaytimeTracker.summary(e, l) != null)
                                        Text(
                                          PlaytimeTracker.summary(e, l)!,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: YalinColors.textSecondary,
                                            fontSize: 11,
                                          ),
                                        ),
                                      if (GameUpdateChecker.hasUpdate(e.path))
                                        Padding(
                                          padding: const EdgeInsets.only(top: 2),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Icons.system_update_alt,
                                                size: 13,
                                                color: YalinColors.warning,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                l.gameUpdateBadge,
                                                style: TextStyle(
                                                  color: YalinColors.warning,
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (_savesEnabled)
                                        IconButton(
                                          tooltip: l.savesButton,
                                          icon: Icon(
                                            Icons.save_outlined,
                                            size: 18,
                                            color: YalinColors.textSecondary,
                                          ),
                                          onPressed: () => showSavesDialog(context, e),
                                        ),
                                      Icon(
                                        Icons.edit_outlined,
                                        size: 18,
                                        color: YalinColors.textSecondary,
                                      ),
                                    ],
                                  ),
                                  onTap: () => _edit(e),
                                ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

/// Choix de la nouvelle catégorie pour plusieurs éléments à la fois.
class _BulkCategoryDialog extends StatefulWidget {
  final int count;
  const _BulkCategoryDialog({required this.count});

  @override
  State<_BulkCategoryDialog> createState() => _BulkCategoryDialogState();
}

class _BulkCategoryDialogState extends State<_BulkCategoryDialog> {
  String _category = 'Jeux';
  final TextEditingController _sub = TextEditingController();

  @override
  void dispose() {
    _sub.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: YalinColors.container,
      scrollable: true,
      title: Text(
        l.bulkCategoryTitle(widget.count),
        style: TextStyle(color: YalinColors.textPrimary, fontSize: 15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: Text(l.categoryGames),
                selected: _category == 'Jeux',
                onSelected: (_) {
                  SoundHelper.play(SoundCue.click);
                  setState(() => _category = 'Jeux');
                },
              ),
              ChoiceChip(
                label: Text(l.categoryUtility),
                selected: _category == 'Utilitaire',
                onSelected: (_) {
                  SoundHelper.play(SoundCue.click);
                  setState(() => _category = 'Utilitaire');
                },
              ),
            ],
          ),
          TextField(
            controller: _sub,
            style: TextStyle(color: YalinColors.textPrimary),
            decoration: InputDecoration(
              labelText: l.subcategoryLabel,
              labelStyle: TextStyle(color: YalinColors.textSecondary),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(<String, String>{
            'category': _category,
            'subcategory': _sub.text,
          }),
          child: Text(l.validate, style: TextStyle(color: YalinColors.turquoise)),
        ),
      ],
    );
  }
}
