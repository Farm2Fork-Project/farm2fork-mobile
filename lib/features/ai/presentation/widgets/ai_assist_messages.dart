import 'package:flutter/material.dart';
import 'package:farm2fork_mobile/core/localization/l10n_extension.dart';
import 'package:farm2fork_mobile/core/theme/app_colors.dart';
import 'package:farm2fork_mobile/core/theme/app_sizes.dart';
import 'package:farm2fork_mobile/core/theme/app_typography.dart';
import 'package:farm2fork_mobile/features/ai/data/models/ai_models.dart';

String aiErrorMessage(BuildContext context, AiErrorKind kind) => switch (kind) {
  AiErrorKind.unavailable => context.l10n.aiUnavailable,
  AiErrorKind.tooManyRequests => context.l10n.aiTooManyRequests,
  AiErrorKind.noPriceRule => context.l10n.aiPriceNoRule,
  AiErrorKind.invalidPhoto => context.l10n.aiInvalidPhoto,
  AiErrorKind.unsupportedCrop => context.l10n.aiOtherCropNoGrading,
  AiErrorKind.failed => context.l10n.aiFailed,
};

String aiCropLabel(BuildContext context, GradableCrop crop) => switch (crop) {
  GradableCrop.wheat => context.l10n.cropWheat,
  GradableCrop.rice => context.l10n.cropRice,
  GradableCrop.mango => context.l10n.cropMango,
  GradableCrop.maize => context.l10n.cropMaize,
  GradableCrop.other => context.l10n.cropOther,
};

/// Why there is no AI grade, most useful first. Only for results that cannot
/// be applied; anything unknown falls back to the general text.
List<String> aiReviewMessages(
  BuildContext context,
  QualityCheck result,
  GradableCrop crop,
) {
  final l10n = context.l10n;
  String name(GradableCrop crop) => aiCropLabel(context, crop).toLowerCase();
  final seen = result.detectedCrop;
  final messages = [
    if (result.reviewReason == 'crop_mismatch')
      seen != null && seen.supportsGrading && seen != crop
          ? l10n.aiReasonOtherCrop(name(seen), name(crop))
          : l10n.aiReasonCropNotSeen(name(crop)),
    for (final problem in result.photoProblems)
      switch (problem) {
        PhotoProblem.blurry => l10n.aiProblemBlurry,
        PhotoProblem.tooDark => l10n.aiProblemTooDark,
        PhotoProblem.tooBright => l10n.aiProblemTooBright,
        PhotoProblem.tooFar => l10n.aiProblemTooFar,
        PhotoProblem.obstructed => l10n.aiProblemObstructed,
        PhotoProblem.mixedProduce => l10n.aiProblemMixedProduce,
        PhotoProblem.watermarkOrGraphic => l10n.aiProblemWatermarkOrGraphic,
        PhotoProblem.lowResolution => l10n.aiProblemLowResolution,
      },
  ];
  if (messages.isNotEmpty) return messages.take(3).toList();
  if (result.modelGrade == 'D' &&
      result.reviewReason == null &&
      result.modelStatus == AiModelStatus.trained) {
    return [l10n.aiGradeD];
  }
  return [
    switch (result.reviewReason) {
      'low_confidence' => l10n.aiReasonUnsure,
      'unfamiliar_photo' => l10n.aiReasonUnfamiliar,
      _ => l10n.aiReviewRecovery,
    },
  ];
}

enum AiNoteTone { info, warning, error }

/// Small icon + text line used for every AI caveat so they read the same.
class AiNote extends StatelessWidget {
  const AiNote({super.key, required this.text, this.tone = AiNoteTone.info});

  final String text;
  final AiNoteTone tone;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (tone) {
      AiNoteTone.info => (Icons.info_outline_rounded, AppColors.textMuted),
      AiNoteTone.warning => (Icons.warning_amber_rounded, AppColors.textDark),
      AiNoteTone.error => (Icons.error_outline_rounded, AppColors.errorRed),
    };
    final note = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 16, color: color),
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.small.copyWith(color: color, height: 1.4),
          ),
        ),
      ],
    );
    if (tone != AiNoteTone.warning) return note;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.accentYellowSoft,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.accentYellow),
      ),
      child: note,
    );
  }
}
