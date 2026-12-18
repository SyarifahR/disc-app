import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../export/image_saver.dart';
import '../export/result_image.dart';

Future<void> showSaveResultSheet(
  BuildContext context, {
  required Widget Function(DateTime date) cardBuilder,
  String filePrefix = 'disc-result',
  DateTime? date,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => SaveResultSheet(
      cardBuilder: cardBuilder,
      filePrefix: filePrefix,
      date: date,
    ),
  );
}

class SaveResultSheet extends StatefulWidget {
  const SaveResultSheet({
    super.key,
    required this.cardBuilder,
    this.filePrefix = 'disc-result',
    this.date,
  });

  final Widget Function(DateTime date) cardBuilder;
  final String filePrefix;
  final DateTime? date;

  @override
  State<SaveResultSheet> createState() => _SaveResultSheetState();
}

class _SaveResultSheetState extends State<SaveResultSheet> {
  final GlobalKey _cardKey = GlobalKey();
  late final DateTime _date = widget.date ?? DateTime.now();
  bool _busy = false;

  Rect? _sheetRect() {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _busy = true);
    try {
      final bytes = await captureAsPng(_cardKey);
      final outcome = await saveResultImage(
        bytes,
        resultFileName(_date, prefix: widget.filePrefix),
        origin: _sheetRect(),
      );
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
              !usesShareSheet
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
                        child: widget.cardBuilder(_date),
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
                      usesShareSheet
                          ? Symbols.share_rounded
                          : Symbols.download_rounded,
                    ),
              label: Text(usesShareSheet ? 'Share or save' : 'Download image'),
            ),
          ],
        ),
      ),
    );
  }
}
