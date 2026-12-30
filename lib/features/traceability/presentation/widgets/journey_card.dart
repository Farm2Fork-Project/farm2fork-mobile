import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:farm2fork_mobile/core/localization/generated/app_localizations.dart';
import 'package:farm2fork_mobile/core/localization/l10n_extension.dart';
import 'package:farm2fork_mobile/core/theme/app_colors.dart';
import 'package:farm2fork_mobile/core/theme/app_sizes.dart';
import 'package:farm2fork_mobile/core/theme/app_typography.dart';
import 'package:farm2fork_mobile/core/widgets/app_card.dart';
import '../../data/models/journey.dart';
import 'journey_scene.dart';

enum JourneyKind { product, order }

/// The journey as a road from the farm to the buyer. The produce drives to
/// where the records say it is and stops there: it only keeps moving while a
/// transporter is moving, halts at a reported problem, and drives back to the
/// farm after a return. The picture is decorative; the heading and the stops
/// carry the same information as text.
class JourneyCard extends StatefulWidget {
  const JourneyCard({
    super.key,
    required this.journey,
    required this.kind,
    this.note,
  });

  final Journey journey;
  final JourneyKind kind;
  final String? note;

  @override
  State<JourneyCard> createState() => _JourneyCardState();
}

class _JourneyCardState extends State<JourneyCard>
    with TickerProviderStateMixin {
  static const _ease = Cubic(0.45, 0.05, 0.2, 1);
  static const _settleTime = Duration(milliseconds: 7200);

  /// The drive itself, once per state.
  late final _drive = AnimationController(vsync: this)
    ..addStatusListener((status) {
      if (status.isCompleted && _animate) {
        _settle.forward(from: 0);
        _remember();
      }
    });

  /// What follows it: the alert bubble, or three quiet rings on a stop.
  late final _settle = AnimationController(vsync: this, duration: _settleTime);

  /// Turning wheels, only while a transporter really is on the move.
  late final _loop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  bool _animate = true;
  bool _started = false;

  Journey get _journey => widget.journey;
  bool get _wentBack => _journey.position < _journey.reached;
  Object get _state => (_journey.phase, _journey.reached);
  Object get _storageId => ('journey', widget.key);

  /// A list drops this card when it scrolls away. Without this note the whole
  /// drive would run again every time the reader scrolls back up.
  void _remember() => PageStorage.maybeOf(
    context,
  )?.writeState(context, _state, identifier: _storageId);

  bool get _alreadyPlayed =>
      PageStorage.maybeOf(
        context,
      )?.readState(context, identifier: _storageId) ==
      _state;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final animate = !MediaQuery.disableAnimationsOf(context);
    if (_started && animate == _animate) return;
    final firstRun = !_started;
    _started = true;
    _animate = animate;
    if (animate && firstRun && !_alreadyPlayed) {
      _play();
    } else {
      _rest();
    }
  }

  @override
  void didUpdateWidget(JourneyCard old) {
    super.didUpdateWidget(old);
    if (old.journey.phase == _journey.phase &&
        old.journey.reached == _journey.reached) {
      return;
    }
    _animate ? _play() : _rest();
  }

  void _play() {
    _settle.value = 0;
    _drive.duration = _wentBack
        ? const Duration(milliseconds: 3200)
        : Duration(milliseconds: (500 + 1500 * _journey.reached).round());
    _drive.forward(from: 0);
    _updateLoop();
  }

  /// Everything in its final place, nothing running but a moving truck.
  void _rest() {
    _drive.value = 1;
    _settle.value = 1;
    _updateLoop();
  }

  void _updateLoop() {
    if (_animate && _journey.tone == JourneyTone.moving) {
      _loop.repeat();
    } else {
      _loop
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _drive.dispose();
    _settle.dispose();
    _loop.dispose();
    super.dispose();
  }

  JourneyFrame _frame() {
    final t = _drive.value;
    final to = _journey.reached;
    var drive = to * _ease.transform(t);
    var reach = drive;
    var facing = 1.0;
    if (_wentBack) {
      // Out to where the delivery stopped, a pause, then back to the barn.
      final out = _ease.transform((t / 0.45).clamp(0, 1));
      final back = _ease.transform(((t - 0.58) / 0.42).clamp(0, 1));
      reach = to * out;
      drive = reach - (to - _journey.position) * back;
      facing = 1 - 2 * ((t - 0.50) / 0.08).clamp(0.0, 1.0);
    }
    // Rolling matches the ground covered on the way in.
    final covered = _wentBack ? reach + (reach - drive) : drive;
    return JourneyFrame(
      drive: drive,
      reach: reach,
      facing: facing,
      wheelTurns: covered * 6 + _loop.value,
      lift: sin(_loop.value * pi),
      alert: Curves.easeOutQuart.transform(
        (_settle.value * _settleTime.inMilliseconds / 300).clamp(0, 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final (title, description) = _copy(l10n, _journey.phase);
    final (icon, soft, accent) = switch (_journey.tone) {
      JourneyTone.waiting => (
        Icons.hourglass_top_rounded,
        AppColors.accentYellowSoft,
        AppColors.textDark,
      ),
      JourneyTone.moving => (
        Icons.local_shipping_rounded,
        AppColors.primaryGreenSoft,
        AppColors.primaryGreen,
      ),
      JourneyTone.done => (
        Icons.check_rounded,
        AppColors.primaryGreenSoft,
        AppColors.primaryGreen,
      ),
      JourneyTone.problem => (
        Icons.warning_amber_rounded,
        AppColors.errorRed.withValues(alpha: 0.09),
        AppColors.errorRed,
      ),
      JourneyTone.ended => (
        Icons.close_rounded,
        AppColors.surfaceMedium,
        AppColors.textMuted,
      ),
    };
    final muted = AppTextStyles.small.copyWith(
      color: AppColors.textMuted,
      height: rtl ? 1.7 : 1.4,
    );
    // Five labels side by side would break mid-word in large text.
    final stacked = MediaQuery.textScalerOf(context).scale(12) > 13.5;
    final canReplay = _animate && _journey.reached > 0;

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.lg,
              canReplay ? AppSpacing.xs : AppSpacing.lg,
              AppSpacing.md,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExcludeSemantics(
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: soft,
                    child: Icon(icon, size: 22, color: accent),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(title, style: AppTextStyles.h3),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(description, style: muted),
                      if (_journey.updatedAt case final updatedAt?) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          l10n.journeyUpdated(
                            formatTraceDateTime(context, updatedAt),
                          ),
                          style: muted,
                        ),
                      ],
                      if (widget.note case final note?) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          note,
                          style: muted.copyWith(color: AppColors.textDark),
                        ),
                      ],
                    ],
                  ),
                ),
                if (canReplay)
                  IconButton(
                    onPressed: _play,
                    tooltip: l10n.journeyReplay,
                    color: AppColors.primaryGreen,
                    icon: const Icon(Icons.replay_rounded, size: 22),
                  ),
              ],
            ),
          ),
          ExcludeSemantics(
            child: LayoutBuilder(
              builder: (context, box) => RepaintBoundary(
                child: CustomPaint(
                  size: Size(
                    box.maxWidth,
                    (box.maxWidth * 0.17).clamp(150, 196),
                  ),
                  painter: JourneyScenePainter(
                    frame: _frame,
                    journey: _journey,
                    mirrored: rtl,
                    repaint: Listenable.merge([_drive, _settle, _loop]),
                  ),
                ),
              ),
            ),
          ),
          const Divider(height: 1, color: AppColors.surfaceMedium),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: AnimatedBuilder(
              animation: Listenable.merge([_drive, _settle]),
              builder: (context, _) {
                final reach = _frame().reach;
                final stops = [
                  for (final stop in _journey.stops)
                    _Stop(
                      stop: stop,
                      kind: widget.kind,
                      // 0 until the produce passes this stop, then 1.
                      passed: ((reach - stop.id.position) * 24 + 1).clamp(0, 1),
                      ring: _ringFor(stop),
                      asRow: stacked,
                    ),
                ];
                if (stacked) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    child: Column(spacing: AppSpacing.md, children: stops),
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [for (final stop in stops) Expanded(child: stop)],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// One quiet ring on the step everyone is waiting for, or the arrival.
  double? _ringFor(JourneyStop stop) {
    final wanted =
        stop.state == JourneyStopState.current ||
        (_journey.tone == JourneyTone.done &&
            stop.id == JourneyStopId.delivered);
    if (!wanted || !_settle.isAnimating) return null;
    return _settle.value * 3 % 1;
  }
}

class _Stop extends StatelessWidget {
  const _Stop({
    required this.stop,
    required this.kind,
    required this.passed,
    required this.ring,
    required this.asRow,
  });

  final JourneyStop stop;
  final JourneyKind kind;
  final double passed;
  final double? ring;

  /// Dot beside the label instead of above it.
  final bool asRow;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final order = kind == JourneyKind.order;
    final label = switch (stop.id) {
      JourneyStopId.start =>
        order ? l10n.journeyStopStartOrder : l10n.journeyStopStartProduct,
      JourneyStopId.paid =>
        order ? l10n.journeyStopPaidOrder : l10n.journeyStopPaidProduct,
      JourneyStopId.pickedUp => l10n.journeyStopPickedUp,
      JourneyStopId.inTransit => l10n.journeyStopInTransit,
      JourneyStopId.delivered => l10n.journeyStopDelivered,
    };
    final icon = switch ((stop.state, stop.id)) {
      (JourneyStopState.problem, _) => Icons.warning_amber_rounded,
      (JourneyStopState.skipped, _) => Icons.close_rounded,
      (_, JourneyStopId.start) =>
        order ? Icons.receipt_long_rounded : Icons.storefront_rounded,
      (_, JourneyStopId.paid) => Icons.payments_rounded,
      (_, JourneyStopId.pickedUp) => Icons.inventory_2_rounded,
      (_, JourneyStopId.inTransit) => Icons.local_shipping_rounded,
      (_, JourneyStopId.delivered) => Icons.check_rounded,
    };
    Color blend(Color from, Color to) => Color.lerp(from, to, passed)!;
    final (state, border, background, foreground) = switch (stop.state) {
      JourneyStopState.done => (
        l10n.journeyStateDone,
        blend(AppColors.surfaceStrong, AppColors.primaryGreen),
        blend(AppColors.white, AppColors.primaryGreen),
        blend(AppColors.textMuted, AppColors.white),
      ),
      JourneyStopState.current => (
        l10n.journeyStateCurrent,
        AppColors.primaryGreen,
        AppColors.white,
        AppColors.primaryGreen,
      ),
      JourneyStopState.problem => (
        l10n.journeyStateProblem,
        AppColors.errorRed,
        AppColors.white,
        AppColors.errorRed,
      ),
      JourneyStopState.upcoming => (
        l10n.journeyStateUpcoming,
        AppColors.surfaceStrong,
        AppColors.white,
        AppColors.textMuted,
      ),
      JourneyStopState.skipped => (
        l10n.journeyStateSkipped,
        AppColors.surfaceStrong,
        AppColors.surfaceLight,
        AppColors.textMuted,
      ),
    };
    final open =
        stop.state == JourneyStopState.upcoming ||
        stop.state == JourneyStopState.skipped;
    final date = stop.at == null
        ? null
        : DateFormat.MMMd(
            Localizations.localeOf(context).toLanguageTag(),
          ).format(stop.at!);

    final dot = Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        if (ring case final ring?)
          Positioned.fill(
            child: Transform.scale(
              scale: 1 + 0.5 * (ring / 0.7).clamp(0, 1),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    width: 2,
                    color: AppColors.primaryGreen.withValues(
                      alpha: 0.5 * (1 - (ring / 0.7).clamp(0, 1)),
                    ),
                  ),
                ),
              ),
            ),
          ),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: background,
            border: Border.all(color: border, width: 2),
          ),
          child: Icon(icon, size: 18, color: foreground),
        ),
      ],
    );
    // Nastaliq hangs far below its line and would run into the date.
    final height = Directionality.of(context) == TextDirection.rtl ? 1.9 : null;
    final align = asRow ? TextAlign.start : TextAlign.center;
    final words = [
      Text(
        label,
        textAlign: align,
        style: AppTextStyles.label.copyWith(
          height: height,
          fontWeight: open ? FontWeight.w500 : FontWeight.w700,
          color: open ? AppColors.textMuted : AppColors.textDark,
        ),
      ),
      if (date != null)
        Text(
          date,
          textAlign: align,
          style: AppTextStyles.label.copyWith(
            fontWeight: FontWeight.w400,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
    ];

    return Semantics(
      container: true,
      excludeSemantics: true,
      label: [label, state, ?date].join(', '),
      child: asRow
          ? Row(
              children: [
                dot,
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: words,
                  ),
                ),
              ],
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Column(
                children: [
                  dot,
                  const SizedBox(height: AppSpacing.sm),
                  ...words,
                ],
              ),
            ),
    );
  }
}

/// The name of a phase, as shown on the card and in the delivery picker.
String journeyTitle(AppLocalizations l10n, JourneyPhase phase) =>
    _copy(l10n, phase).$1;

(String, String) _copy(
  AppLocalizations l10n,
  JourneyPhase phase,
) => switch (phase) {
  JourneyPhase.listed => (l10n.journeyListed, l10n.journeyListedDesc),
  JourneyPhase.soldOut => (l10n.journeySoldOut, l10n.journeySoldOutDesc),
  JourneyPhase.unlisted => (l10n.journeyUnlisted, l10n.journeyUnlistedDesc),
  JourneyPhase.unpaid => (l10n.journeyUnpaid, l10n.journeyUnpaidDesc),
  JourneyPhase.paymentFailed => (
    l10n.journeyPaymentFailed,
    l10n.journeyPaymentFailedDesc,
  ),
  JourneyPhase.cancelled => (l10n.journeyCancelled, l10n.journeyCancelledDesc),
  JourneyPhase.awaitingTransporter => (
    l10n.journeyAwaitingTransporter,
    l10n.journeyAwaitingTransporterDesc,
  ),
  JourneyPhase.assigned => (l10n.journeyAssigned, l10n.journeyAssignedDesc),
  JourneyPhase.reassigned => (
    l10n.journeyReassigned,
    l10n.journeyReassignedDesc,
  ),
  JourneyPhase.pickedUp => (l10n.journeyPickedUp, l10n.journeyPickedUpDesc),
  JourneyPhase.inTransit => (l10n.journeyInTransit, l10n.journeyInTransitDesc),
  JourneyPhase.resumed => (l10n.journeyResumed, l10n.journeyResumedDesc),
  JourneyPhase.delivered => (l10n.journeyDelivered, l10n.journeyDeliveredDesc),
  JourneyPhase.problem => (l10n.journeyProblem, l10n.journeyProblemDesc),
  JourneyPhase.returned => (l10n.journeyReturned, l10n.journeyReturnedDesc),
  JourneyPhase.refunded => (l10n.journeyRefunded, l10n.journeyRefundedDesc),
};

/// Date plus 12-hour time with a localized AM/PM marker. intl's own Urdu
/// data renders the marker as a bare "a"/"p", which readers don't recognise.
String formatTraceDateTime(BuildContext context, DateTime value) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final marker = value.hour < 12 ? context.l10n.timeAm : context.l10n.timePm;
  return '${DateFormat.yMMMd(locale).format(value)} '
      '${DateFormat('h:mm', locale).format(value)} $marker';
}
