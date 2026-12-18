import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/disc_type_colors.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/content_width.dart';
import '../../core/widgets/gradient_header.dart';
import '../../core/widgets/icon_circle.dart';
import '../../data/models/result_record.dart';
import '../../data/models/test_kind.dart';
import '../../data/repositories/result_repository.dart';
import '../result/disc_result_screen.dart';
import '../result/export/result_image.dart';
import '../result/personality/personality_result_screen.dart';
import '../result/personality/type_profiles.dart';
import '../result/style_profiles.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    ResultRecord record,
  ) async {
    final id = record.id;
    if (id == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete this result?', style: AppTextStyles.h3),
        content: Text(
          '${record.name}\'s ${record.kind.title} result from '
          '${formatResultDateTime(record.createdAt)} will be removed from '
          'your history. This cannot be undone.',
          style: AppTextStyles.bodySmall,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(resultRepositoryProvider).delete(id);
      ref.invalidate(historyProvider);
      messenger.showSnackBar(const SnackBar(content: Text('Result deleted.')));
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text(
            'The result could not be deleted. Check your connection and '
            'try again.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(historyProvider);

    return Scaffold(
      body: Column(
        children: [
          const GradientHeader(
            icon: Symbols.history_rounded,
            title: 'Your past results',
            subtitle: 'Results saved from this device, newest first.',
          ),
          Expanded(
            child: history.when(
              data: (records) => records.isEmpty
                  ? const _EmptyHistory()
                  : RefreshIndicator(
                      onRefresh: () => ref.refresh(historyProvider.future),
                      child: ListView.separated(
                        padding: const EdgeInsets.all(AppSpacing.screenPadding),
                        itemCount: records.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.cardGap),
                        itemBuilder: (context, index) => ContentWidth(
                          child: _HistoryTile(
                            records[index],
                            onDelete: () =>
                                _delete(context, ref, records[index]),
                          ),
                        ),
                      ),
                    ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) =>
                  _HistoryError(onRetry: () => ref.invalidate(historyProvider)),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(AppSpacing.screenPadding),
        child: ContentWidth(
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Symbols.arrow_back_rounded),
              label: const Text('Back'),
            ),
          ),
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile(this.record, {required this.onDelete});

  final ResultRecord record;
  final VoidCallback onDelete;

  String get _styleTitle => switch (record.kind) {
    TestKind.disc => StyleProfiles.forProfile(record.discScores!.profile).title,
    TestKind.personality => TypeProfiles.forCode(record.dominantType).title,
  };

  void _open(BuildContext context) {
    final Widget screen = switch (record.kind) {
      TestKind.disc => DiscResultScreen(record: record, fromHistory: true),
      TestKind.personality => PersonalityResultScreen(
        record: record,
        fromHistory: true,
      ),
    };
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.card);
    final secondary = AppTextStyles.caption.copyWith(
      color: AppColors.textSecondary,
    );

    return AppCard(
      padding: EdgeInsets.zero,
      child: Material(
        type: MaterialType.transparency,
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                button: true,
                label:
                    '${record.name}, ${record.kind.title}, '
                    '${record.dominantType}, '
                    '${formatResultDateTime(record.createdAt)}',
                excludeSemantics: true,
                child: InkWell(
                  borderRadius: radius,
                  onTap: () => _open(context),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      AppSpacing.md,
                      0,
                      AppSpacing.md,
                    ),
                    child: Row(
                      children: [
                        _CodeBadge(record: record),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                record.name,
                                style: AppTextStyles.label.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                '${record.kind.title} · $_styleTitle',
                                style: AppTextStyles.bodySmall,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                formatResultDateTime(record.createdAt),
                                style: secondary,
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Symbols.chevron_right_rounded,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (record.id != null)
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.xs),
                child: IconButton(
                  onPressed: onDelete,
                  tooltip: 'Delete result',
                  icon: const Icon(
                    Symbols.delete_rounded,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CodeBadge extends StatelessWidget {
  const _CodeBadge({required this.record});

  final ResultRecord record;

  @override
  Widget build(BuildContext context) {
    final primary = record.discScores?.profile.primary;
    final (fill, onFill) = switch (record.kind) {
      TestKind.disc when primary != null => (primary.color, primary.onColor),
      _ => (AppColors.primary, AppColors.textOnPrimary),
    };
    final code = record.dominantType == 'Balanced'
        ? 'Bal'
        : record.dominantType;

    return Container(
      width: 56,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(AppRadius.button),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: Text(code, style: AppTextStyles.h3.copyWith(color: onFill)),
        ),
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const IconCircle(
              icon: Symbols.event_note_rounded,
              iconSize: AppSizes.iconEmptyState,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('No results yet', style: AppTextStyles.h3),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Finish a quiz and your result will appear here.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryError extends StatelessWidget {
  const _HistoryError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Your history could not be loaded.',
              textAlign: TextAlign.center,
              style: AppTextStyles.h3,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Check your connection and try again.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}
