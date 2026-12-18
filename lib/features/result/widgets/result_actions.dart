import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/content_width.dart';
import '../../../data/models/test_kind.dart';
import '../../quiz/quiz_screen.dart';
import '../export/result_image.dart';

class ResultActions extends StatelessWidget {
  const ResultActions({
    super.key,
    required this.kind,
    required this.onSave,
    required this.fromHistory,
  });

  final TestKind kind;
  final VoidCallback onSave;
  final bool fromHistory;

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);

    return SafeArea(
      minimum: const EdgeInsets.all(AppSpacing.screenPadding),
      child: ContentWidth(
        child: Row(
          children: [
            Tooltip(
              message: 'Save as image',
              child: OutlinedButton(
                onPressed: onSave,
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size.square(AppSizes.buttonHeight),
                ),
                child: const Icon(
                  Symbols.download_rounded,
                  semanticLabel: 'Save as image',
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            if (fromHistory)
              Expanded(
                child: FilledButton.icon(
                  onPressed: navigator.pop,
                  icon: const Icon(Symbols.arrow_back_rounded),
                  label: const Text('Back to history'),
                ),
              )
            else ...[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => navigator.pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) => QuizScreen(kind: kind),
                    ),
                  ),
                  icon: const Icon(Symbols.refresh_rounded),
                  label: const Text('Retake'),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => navigator.popUntil((route) => route.isFirst),
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Symbols.check_rounded),
                  label: const Text('Done'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

String resultSubtitle({
  required String name,
  required DateTime createdAt,
  required bool fromHistory,
  int? questionCount,
}) {
  if (fromHistory || questionCount == null) {
    return '$name · ${formatResultDateTime(createdAt)}';
  }
  return 'Based on your answers to all $questionCount questions.';
}
