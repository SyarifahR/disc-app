import 'package:flutter/foundation.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/disc_scores.dart';
import '../export/image_saver.dart';
import '../export/result_image.dart';
import 'result_share_card.dart';

Future<void> showSaveResultSheet(
  BuildContext context, {
  required DiscScores scores,
  required int maxScore,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => SaveResultSheet(scores: scores, maxScore: maxScore),
  );
}

class SaveResultSheet extends StatefulWidget {
  const SaveResultSheet({
    super.key,
    required this.scores,
    required this.maxScore,
  });

  final DiscScores scores;
  final int maxScore;

  @override
  State<SaveResultSheet> createState() => _SaveResultSheetState();
}

class _SaveResultSheetState extends State<SaveResultSheet> {
  final GlobalKey _cardKey = GlobalKey();
  final DateTime _date = DateTime.now();
  bool _busy = false;

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _busy = true);
    try {
      final bytes = await captureAsPng(_cardKey);
      final outcome = await saveResultImage(bytes, resultFileName(_date));
      if (outcome == SaveOutcome.dismissed) return;
      navigator.pop();
      if (outcome == SaveOutcome.downloaded) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Image saved to your downloads.')),
        );
      }
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('The image could not be created. Please try again.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxPreviewHeight = MediaQuery.sizeOf(context).height * 0.55;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenPadding,
          0,
          AppSpacing.screenPadding,
          AppSpacing.screenPadding,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Save your result', style: AppTextStyles.h3),
            const SizedBox(height: AppSpacing.xs),
            Text(
              kIsWeb
                  ? 'Download this picture of your result as a PNG file.'
                  : 'Save this picture to your phone or share it.',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: maxPreviewHeight),
              child: Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    child: FittedBox(
                      child: RepaintBoundary(
                        key: _cardKey,
                        child: ResultShareCard(
                          scores: widget.scores,
                          maxScore: widget.maxScore,
                          date: _date,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton.icon(
              onPressed: _busy ? null : _save,
              icon: _busy
                  ? const SizedBox.square(
                      dimension: AppSizes.iconList - AppSpacing.xs,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Icon(
                      kIsWeb ? Symbols.download_rounded : Symbols.share_rounded,
                    ),
              label: Text(kIsWeb ? 'Download image' : 'Share or save'),
            ),
          ],
        ),
      ),
    );
  }
}
