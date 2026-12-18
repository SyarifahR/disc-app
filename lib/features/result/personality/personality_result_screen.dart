import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/accent_card.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/content_width.dart';
import '../../../core/widgets/gradient_header.dart';
import '../../../core/widgets/info_note.dart';
import '../../../data/models/result_record.dart';
import '../../../data/models/test_kind.dart';
import '../widgets/result_actions.dart';
import '../widgets/save_result_sheet.dart';
import '../widgets/tips_card.dart';
import 'type_profiles.dart';
import 'widgets/personality_share_card.dart';
import 'widgets/preference_bars.dart';
import 'widgets/type_card.dart';

class PersonalityResultScreen extends StatelessWidget {
  const PersonalityResultScreen({
    super.key,
    required this.record,
    this.questionCount,
    this.fromHistory = false,
  });

  final ResultRecord record;
  final int? questionCount;
  final bool fromHistory;

  @override
  Widget build(BuildContext context) {
    final scores = record.personalityScores!;
    final code = scores.code;
    final profile = TypeProfiles.forCode(code);
    final secondary = AppTextStyles.bodySmall.copyWith(
      color: AppColors.textSecondary,
    );

    return Scaffold(
      body: Column(
        children: [
          GradientHeader(
            icon: Symbols.fingerprint_rounded,
            title: 'Your personality type',
            subtitle: resultSubtitle(
              name: record.name,
              createdAt: record.createdAt,
              fromHistory: fromHistory,
              questionCount: questionCount,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: ContentWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TypeCard(code: code),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Your preferences', style: AppTextStyles.h2),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Each bar shows how far you lean towards one side of '
                      'the pair.',
                      style: secondary,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppCard(child: PreferenceBars(scores: scores)),
                    if (scores.hasCloseCall) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'A slight or even lean means that letter could '
                        'change if you take the quiz again. Read both sides '
                        'and see which fits you best.',
                        style: secondary,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    Text('Work tips', style: AppTextStyles.h2),
                    const SizedBox(height: AppSpacing.md),
                    TipsCard(tips: profile.tips),
                    const SizedBox(height: AppSpacing.cardGap),
                    AccentCard(
                      icon: Symbols.handshake_rounded,
                      title: 'How others can work well with you',
                      text: profile.workingWithYou,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const InfoNote(text: AppStrings.selfReflectionNote),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ResultActions(
        kind: TestKind.personality,
        fromHistory: fromHistory,
        onSave: () => showSaveResultSheet(
          context,
          filePrefix: 'personality-type',
          date: record.createdAt,
          cardBuilder: (date) => PersonalityShareCard(
            scores: scores,
            date: date,
            name: record.name,
          ),
        ),
      ),
    );
  }
}
