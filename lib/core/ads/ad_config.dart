import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ads run on Android only. Other platforms never start the ads SDK.
final adsEnabledProvider = Provider<bool>((_) => !kIsWeb && Platform.isAndroid);

/// AdMob ad unit IDs. The matching app ID is in AndroidManifest.xml.
///
/// Only release builds request live ads. Viewing or tapping live ads during
/// development counts as invalid traffic and can suspend the AdMob account,
/// so every other build uses Google's public test units.
abstract final class AdUnits {
  static const String banner = kReleaseMode
      ? 'ca-app-pub-1352460636608136/5760955808'
      : 'ca-app-pub-3940256099942544/6300978111';

  static const String native = kReleaseMode
      ? 'ca-app-pub-1352460636608136/6882465789'
      : 'ca-app-pub-3940256099942544/2247696110';
}

/// Whether a native ad follows the feed post at [index]: after the third
/// post, then after every eighth, so short feeds stay free of ads.
bool showsFeedAdAfter(int index) => index % 8 == 2;
