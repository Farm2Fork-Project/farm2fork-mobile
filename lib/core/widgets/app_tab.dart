import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A text [Tab] that grows with its label. A plain [Tab] has a fixed height,
/// which cuts letters off on tablets and at larger text sizes.
Tab appTab(BuildContext context, String label, TextStyle style) => Tab(
  text: label,
  height: math.max(
    46,
    MediaQuery.textScalerOf(context).scale(style.fontSize!) * 2,
  ),
);
