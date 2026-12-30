import 'dart:math';
import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';
import 'package:farm2fork_mobile/core/theme/app_colors.dart';
import '../../data/models/journey.dart';

/// One moment of the picture. Everything on the road reads the same two
/// numbers, so the vehicle and the painted road can't fall out of step.
@immutable
class JourneyFrame {
  const JourneyFrame({
    required this.drive,
    required this.reach,
    this.facing = 1,
    this.wheelTurns = 0,
    this.lift = 0,
    this.alert = 1,
  });

  /// Where the produce is, 0 to 1.
  final double drive;

  /// How far it has been, 0 to 1.
  final double reach;

  /// 1 towards the buyer, -1 back to the farm, in between while turning.
  final double facing;
  final double wheelTurns;

  /// Small upward bump of the truck body, in picture units.
  final double lift;

  /// Size of the alert bubble over a stopped delivery, 0 to 1.
  final double alert;
}

/// The road from the farm to the buyer, drawn like `JourneyRoute.tsx` on the
/// web. The first half is farmland, up to the barn at the pickup stop, so
/// unsold and uncollected produce is always drawn on the farm.
class JourneyScenePainter extends CustomPainter {
  JourneyScenePainter({
    required this.frame,
    required this.journey,
    required this.mirrored,
    required Listenable repaint,
  }) : super(repaint: repaint);

  /// Read at paint time, so a new frame repaints without a rebuild.
  final JourneyFrame Function() frame;
  final Journey journey;

  /// Right-to-left languages read the road from the right.
  final bool mirrored;

  static Offset _road(double p, Size size) => Offset(
    size.width * (0.10 + 0.80 * p),
    size.height * (0.74 + 0.07 * sin(p * 2 * pi)),
  );

  static Paint _line(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  static Paint _fill(Color color) => Paint()..color = color;

  static final _white = _fill(AppColors.white);
  static final _leaf = _fill(AppColors.primaryGreenSoft);

  @override
  void paint(Canvas canvas, Size size) {
    final now = frame();
    canvas.clipRect(Offset.zero & size);
    if (mirrored) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    _land(canvas, size);
    _paintRoad(canvas, size, now.reach);

    final art = (size.width * 0.13).clamp(72.0, 124.0);
    final barn = art * 0.75;
    _place(
      canvas,
      Offset(size.width * 0.02, size.height * 0.58 - art * 64 / 96),
      art / 96,
      _field,
    );
    _place(
      canvas,
      Offset(
        size.width * 0.5 - barn * 0.78,
        size.height * 0.60 - barn * 64 / 72,
      ),
      barn / 72,
      _barn,
    );
    _place(
      canvas,
      Offset(size.width * 0.98 - art, size.height * 0.58 - art * 64 / 96),
      art / 96,
      _home,
    );
    _token(canvas, size, now);
  }

  void _place(
    Canvas canvas,
    Offset at,
    double scale,
    void Function(Canvas) draw,
  ) {
    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(scale);
    draw(canvas);
    canvas.restore();
  }

  void _land(Canvas canvas, Size size) {
    // Drawn on a 100 x 100 grid; scaling the points keeps line widths true.
    final x = size.width / 100, y = size.height / 100;
    Path curve(double startX, double startY, List<List<double>> cubics) {
      final path = Path()..moveTo(startX * x, startY * y);
      for (final c in cubics) {
        path.cubicTo(
          c[0] * x,
          c[1] * y,
          c[2] * x,
          c[3] * y,
          c[4] * x,
          c[5] * y,
        );
      }
      return path;
    }

    Path ground(Path top) => Path.from(top)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final far = curve(0, 40, [
      [14, 22, 26, 20, 40, 31],
      [54, 42, 68, 44, 80, 29],
      [92, 14, 96, 25, 100, 27],
    ]);
    final near = curve(0, 57, [
      [16, 48, 30, 50, 46, 55],
      [62, 60, 78, 58, 100, 49],
    ]);
    final furrow = _line(AppColors.surfaceStrong, 1.5);
    canvas
      ..drawPath(ground(far), _fill(AppColors.surfaceLight))
      ..drawPath(far, _line(AppColors.surfaceStrong, 1))
      ..drawPath(ground(near), _leaf)
      ..drawPath(
        curve(0, 94, [
          [22, 90, 40, 95, 58, 93],
          [76, 91, 88, 89, 100, 92],
        ]),
        furrow,
      )
      ..drawPath(
        curve(0, 87, [
          [10, 85, 18, 87, 26, 88],
        ]),
        furrow,
      );
  }

  void _paintRoad(Canvas canvas, Size size, double reach) {
    final road = Path();
    for (var i = 0; i <= 40; i++) {
      final at = _road(i / 40, size);
      i == 0 ? road.moveTo(at.dx, at.dy) : road.lineTo(at.dx, at.dy);
    }
    canvas
      ..drawPath(road, _line(AppColors.white, 14))
      ..save()
      ..clipRect(Rect.fromLTRB(0, 0, _road(reach, size).dx, size.height))
      ..drawPath(
        road,
        _line(
          journey.tone == JourneyTone.ended
              ? AppColors.surfaceStrong
              : AppColors.primaryGreen,
          14,
        ),
      )
      ..restore();

    // The way ahead is broken while a delivery is on hold.
    final held = journey.tone == JourneyTone.problem;
    if (held) {
      canvas
        ..save()
        ..clipRect(
          Rect.fromLTRB(_road(reach, size).dx, 0, size.width, size.height),
        );
    }
    final (dash, gap) = held ? (3.0, 9.0) : (7.0, 8.0);
    final centre = _line(
      held ? AppColors.errorRed : AppColors.surfaceStrong,
      1.5,
    );
    for (final PathMetric metric in road.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += dash + gap) {
        canvas.drawPath(metric.extractPath(at, at + dash), centre);
      }
    }
    if (held) canvas.restore();
  }

  static final _art = _line(AppColors.primaryGreenDark, 1.75);

  static void _field(Canvas canvas) {
    const ground = 60.0;
    final crown = Path()
      ..moveTo(16, 13)
      ..arcToPoint(const Offset(27, 24), radius: const Radius.circular(11))
      ..cubicTo(27, 31, 22, 37, 16, 37)
      ..cubicTo(10, 37, 5, 31, 5, 24)
      ..arcToPoint(const Offset(16, 13), radius: const Radius.circular(11));
    final lines = Path()
      ..addPath(crown, Offset.zero)
      ..moveTo(16, 26)
      ..lineTo(16, ground)
      ..moveTo(5, ground)
      ..lineTo(91, ground);
    for (final x in const [42.0, 58.0, 74.0, 88.0]) {
      lines
        ..moveTo(x, ground)
        ..lineTo(x, 46)
        ..moveTo(x, 52)
        ..cubicTo(x + 4, 52, x + 6, 50, x + 6, 45)
        ..cubicTo(x + 2, 45, x, 47, x, 52)
        ..moveTo(x, 56)
        ..cubicTo(x - 4, 56, x - 6, 54, x - 6, 49)
        ..cubicTo(x - 2, 49, x, 51, x, 56);
    }
    canvas
      ..drawPath(crown.shift(const Offset(1, 1)), _white)
      ..drawPath(lines, _art);
  }

  static void _barn(Canvas canvas) {
    final shell = Path()
      ..addPolygon(const [
        Offset(8, 30),
        Offset(15, 17),
        Offset(30, 10),
        Offset(45, 17),
        Offset(52, 30),
        Offset(52, 60),
        Offset(8, 60),
      ], true);
    final lines = Path()
      ..addPath(shell, Offset.zero)
      ..addRect(const Rect.fromLTRB(23, 42, 37, 60))
      ..addRect(const Rect.fromLTRB(26, 21, 34, 26));
    _segments(lines, const [
      (8, 30, 52, 30),
      (23, 42, 37, 60),
      (37, 42, 23, 60),
      (52, 60, 70, 60),
      (58, 60, 58, 48),
      (66, 60, 66, 48),
      (54, 51, 70, 51),
    ]);
    canvas
      ..drawPath(shell.shift(const Offset(1, 1)), _white)
      ..drawPath(lines, _art);
  }

  static void _home(Canvas canvas) {
    final house = Path()
      ..addPolygon(const [
        Offset(41, 32),
        Offset(63, 14),
        Offset(85, 32),
        Offset(85, 61),
        Offset(41, 61),
      ], true)
      ..addRect(const Rect.fromLTRB(11, 27, 33, 61));
    final lines = Path()
      ..addPolygon(const [
        Offset(36, 34),
        Offset(62, 12),
        Offset(88, 34),
      ], false)
      ..addPolygon(const [
        Offset(42, 30),
        Offset(42, 60),
        Offset(82, 60),
        Offset(82, 30),
      ], false)
      ..addPolygon(const [
        Offset(56, 60),
        Offset(56, 44),
        Offset(68, 44),
        Offset(68, 60),
      ], false)
      ..addPolygon(const [
        Offset(10, 60),
        Offset(10, 26),
        Offset(32, 26),
        Offset(32, 60),
      ], false);
    _segments(lines, const [
      (56, 34, 68, 34),
      (16, 33, 19, 33),
      (23, 33, 26, 33),
      (16, 41, 19, 41),
      (23, 41, 26, 41),
      (16, 49, 19, 49),
      (23, 49, 26, 49),
    ]);
    canvas
      ..drawPath(house, _white)
      ..drawPath(lines, _art);
  }

  static void _segments(
    Path path,
    List<(double, double, double, double)> segments,
  ) {
    for (final (x1, y1, x2, y2) in segments) {
      path
        ..moveTo(x1, y1)
        ..lineTo(x2, y2);
    }
  }

  static final _tokenLine = _line(AppColors.primaryGreenDark, 2);

  void _token(Canvas canvas, Size size, JourneyFrame now) {
    final width = (size.width * 0.08).clamp(52.0, 76.0);
    final scale = width / 64;
    final height = 44 * scale;
    final at = _road(now.drive, size);
    canvas
      ..save()
      ..translate(at.dx, at.dy - height * 0.92);

    canvas
      ..save()
      ..scale(scale * now.facing, scale)
      ..translate(-32, 0);
    final driving =
        journey.position > JourneyStopId.paid.position ||
        journey.position < journey.reached;
    if (driving) {
      _truck(
        canvas,
        now,
        // Produce shows on the truck only once it has been collected.
        loaded: journey.reached >= JourneyStopId.pickedUp.position,
      );
    } else {
      _crate(canvas);
    }
    canvas.restore();

    if (journey.tone == JourneyTone.problem && now.alert > 0) {
      canvas
        ..translate(0, -2)
        ..scale(now.alert)
        ..drawCircle(Offset.zero, 14, _white)
        ..drawCircle(Offset.zero, 12, _fill(AppColors.errorRed))
        ..drawLine(
          const Offset(0, -5.5),
          const Offset(0, 1),
          _line(AppColors.white, 2.2),
        )
        ..drawCircle(const Offset(0, 5), 1.4, _white);
    }
    canvas.restore();
  }

  static void _crate(Canvas canvas) {
    final leaves = Path()
      ..moveTo(24, 20)
      ..cubicTo(21, 14, 24, 8, 30, 6)
      ..cubicTo(32, 12, 30, 17, 24, 20)
      ..moveTo(38, 20)
      ..cubicTo(37, 14, 41, 10, 47, 9)
      ..cubicTo(47, 15, 44, 19, 38, 20);
    const box = Rect.fromLTRB(14, 20, 50, 42);
    canvas
      ..drawRect(box, _white)
      ..drawRect(box, _tokenLine)
      ..drawLine(const Offset(14, 31), const Offset(50, 31), _tokenLine)
      ..drawPath(leaves, _leaf)
      ..drawPath(leaves, _tokenLine);
  }

  static void _truck(Canvas canvas, JourneyFrame now, {required bool loaded}) {
    canvas
      ..save()
      ..translate(0, -now.lift);
    if (loaded) {
      final leaves = Path()
        ..moveTo(12, 12)
        ..cubicTo(10, 8, 12, 4, 16, 2)
        ..cubicTo(18, 6, 16, 10, 12, 12)
        ..moveTo(22, 12)
        ..cubicTo(21, 8, 24, 4, 29, 4)
        ..cubicTo(29, 9, 26, 12, 22, 12);
      canvas
        ..drawPath(leaves, _leaf)
        ..drawPath(leaves, _tokenLine);
    }
    final body = Path()
      ..addRect(const Rect.fromLTRB(4, 12, 38, 36))
      ..addPolygon(const [
        Offset(38, 18),
        Offset(49, 18),
        Offset(58, 27),
        Offset(58, 36),
        Offset(38, 36),
      ], true);
    final details = Path()
      ..addPolygon(const [
        Offset(43, 23),
        Offset(48, 23),
        Offset(52, 27),
        Offset(43, 27),
      ], true);
    _segments(details, const [(4, 20, 38, 20), (4, 28, 38, 28)]);
    canvas
      ..drawPath(body, _white)
      ..drawPath(body, _tokenLine)
      ..drawPath(details, _tokenLine)
      ..restore();

    for (final x in const [16.0, 48.0]) {
      canvas
        ..save()
        ..translate(x, 37)
        ..rotate(now.wheelTurns * 2 * pi)
        ..drawCircle(Offset.zero, 5.5, _white)
        ..drawCircle(Offset.zero, 5.5, _tokenLine)
        ..drawLine(const Offset(-2.5, 0), const Offset(2.5, 0), _tokenLine)
        ..drawLine(const Offset(0, -2.5), const Offset(0, 2.5), _tokenLine)
        ..restore();
    }
  }

  @override
  bool shouldRepaint(JourneyScenePainter old) =>
      old.journey != journey || old.mirrored != mirrored;
}
