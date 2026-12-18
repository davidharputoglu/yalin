part of 'main.dart';

// ---------------------------------------------------------------------------
// Barre de progression partagée pour les téléchargements et installations
// (GOG, Battle.net, installeurs...). [value] nul = progression indéterminée.
// ---------------------------------------------------------------------------

class TaskProgress {
  final double? value; // 0..1, ou null si indéterminée
  final String message;
  const TaskProgress({this.value, required this.message});
}

class TaskProgressNotifier extends ValueNotifier<TaskProgress> {
  TaskProgressNotifier([TaskProgress? initial])
      : super(initial ?? const TaskProgress(message: ''));

  void indeterminate(String message) {
    value = TaskProgress(message: message);
  }

  void update(double? value, String message) {
    this.value = TaskProgress(
      value: value == null ? null : value.clamp(0.0, 1.0).toDouble(),
      message: message,
    );
  }
}

class TaskProgressDialog extends StatelessWidget {
  final String title;
  final TaskProgressNotifier progress;
  const TaskProgressDialog({
    super.key,
    required this.title,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: YalinColors.container,
      scrollable: true,
      title: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 15),
      ),
      content: SizedBox(
        width: 420,
        child: ValueListenableBuilder<TaskProgress>(
          valueListenable: progress,
          builder: (context, p, _) {
            final pct = p.value != null
                ? ' ${(p.value! * 100).round().clamp(0, 100)} %'
                : '';
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LinearProgressIndicator(
                  color: YalinColors.turquoise,
                  minHeight: 4,
                  value: p.value,
                ),
                const SizedBox(height: 12),
                Text(
                  '${p.message}$pct',
                  style: const TextStyle(
                    color: YalinColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
