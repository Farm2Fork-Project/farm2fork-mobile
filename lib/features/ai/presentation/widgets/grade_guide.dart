import 'package:farm2fork_mobile/core/localization/l10n_extension.dart';
import 'package:farm2fork_mobile/core/theme/app_colors.dart';
import 'package:farm2fork_mobile/core/theme/app_sizes.dart';
import 'package:farm2fork_mobile/core/theme/app_typography.dart';
import 'package:farm2fork_mobile/features/ai/data/models/ai_models.dart';
import 'package:farm2fork_mobile/features/ai/presentation/widgets/ai_assist_messages.dart';
import 'package:farm2fork_mobile/features/marketplace/data/models/product.dart';
import 'package:flutter/material.dart';

/// Helps the farmer grade by eye when there is no AI grade. The choice is
/// theirs, not the AI's.
class GradeGuide extends StatelessWidget {
  const GradeGuide({
    super.key,
    required this.crop,
    required this.chosen,
    required this.onChoose,
  });

  final GradableCrop crop;
  final QualityGrade? chosen;
  final ValueChanged<QualityGrade> onChoose;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (how, a, b, c, note) = switch (crop) {
      GradableCrop.mango => (
        l10n.aiGuideMangoHow,
        l10n.aiGuideMangoA,
        l10n.aiGuideMangoB,
        l10n.aiGuideMangoC,
        l10n.aiGuideMangoNote,
      ),
      GradableCrop.other => (
        l10n.aiGuideOtherHow,
        l10n.aiGuideOtherA,
        l10n.aiGuideOtherB,
        l10n.aiGuideOtherC,
        l10n.aiGuideOtherNote,
      ),
      GradableCrop.wheat || GradableCrop.rice || GradableCrop.maize => (
        l10n.aiGuideGrainHow,
        l10n.aiGuideGrainA,
        l10n.aiGuideGrainB,
        l10n.aiGuideGrainC,
        l10n.aiGuideGrainNote,
      ),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.aiGuideTitle, style: AppTextStyles.h3),
        const SizedBox(height: AppSpacing.xs),
        Text(how, style: AppTextStyles.small.copyWith(height: 1.4)),
        for (final (grade, text) in [
          (QualityGrade.a, a),
          (QualityGrade.b, b),
          (QualityGrade.c, c),
        ]) ...[
          const SizedBox(height: AppSpacing.sm),
          _Option(
            title: l10n.aiGuideGrade(grade.name.toUpperCase()),
            text: text,
            selected: chosen == grade,
            onTap: () => onChoose(grade),
          ),
        ],
        const SizedBox(height: AppSpacing.sm),
        AiNote(text: '$note ${l10n.aiGuideSource}'),
        if (chosen != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Semantics(
            liveRegion: true,
            child: Text(
              l10n.aiGuideChosen(chosen!.name.toUpperCase()),
              style: AppTextStyles.small.copyWith(
                color: AppColors.primaryGreenDark,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.title,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.sm);
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: selected ? AppColors.primaryGreen : AppColors.textMuted,
            width: selected ? 2 : 1,
          ),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTextStyles.small.copyWith(
                            color: AppColors.textDark,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          text,
                          style: AppTextStyles.small.copyWith(
                            color: AppColors.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (selected)
                    const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primaryGreen,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
