import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:farm2fork_mobile/core/theme/app_colors.dart';

/// A circle holding a name's first letter. It grows with the letter, so large
/// text on tablets is not cut off.
class InitialCircle extends StatelessWidget {
  const InitialCircle({
    super.key,
    required this.initial,
    required this.style,
    required this.radius,
  });

  final String initial;
  final TextStyle style;

  /// The smallest radius the circle takes.
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: math.max(
        radius,
        MediaQuery.textScalerOf(context).scale(style.fontSize!),
      ),
      backgroundColor: AppColors.primaryGreenSoft,
      child: Text(initial, style: style),
    );
  }
}
