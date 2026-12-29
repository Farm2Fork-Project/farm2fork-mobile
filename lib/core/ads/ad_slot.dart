import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:farm2fork_mobile/core/ads/ad_config.dart';
import 'package:farm2fork_mobile/core/analytics/analytics_providers.dart';
import 'package:farm2fork_mobile/core/theme/app_colors.dart';
import 'package:farm2fork_mobile/core/theme/app_sizes.dart';

/// Starts the ads SDK once, when the first ad slot is shown.
final Future<InitializationStatus> _sdkReady = MobileAds.instance.initialize();

/// Banner pinned below a screen's content.
class BannerAdSlot extends ConsumerWidget {
  const BannerAdSlot({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(adsEnabledProvider)) return const SizedBox.shrink();
    return _AdLoader(
      create: (listener) => BannerAd(
        adUnitId: AdUnits.banner,
        size: AdSize.banner,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: listener.onLoaded,
          onAdFailedToLoad: listener.onFailed,
        ),
      ),
      // The divider and padding keep the ad apart from the products above and
      // the navigation bar below, so it isn't tapped by accident.
      builder: (ad) => Container(
        width: double.infinity,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        decoration: const BoxDecoration(
          color: AppColors.white,
          border: Border(top: BorderSide(color: AppColors.surfaceMedium)),
        ),
        child: SizedBox(
          width: AdSize.banner.width.toDouble(),
          height: AdSize.banner.height.toDouble(),
          child: AdWidget(ad: ad),
        ),
      ),
    );
  }
}

/// Native ad card for use between items in a scrolling list. Google's medium
/// template draws the "Ad" label and AdChoices icon that the policies require.
class NativeAdSlot extends ConsumerWidget {
  const NativeAdSlot({super.key});

  static const double _height = 350;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(adsEnabledProvider)) return const SizedBox.shrink();
    return _AdLoader(
      create: (listener) => NativeAd(
        adUnitId: AdUnits.native,
        request: const AdRequest(),
        listener: NativeAdListener(
          onAdLoaded: listener.onLoaded,
          onAdFailedToLoad: listener.onFailed,
        ),
        nativeTemplateStyle: NativeTemplateStyle(
          templateType: TemplateType.medium,
          mainBackgroundColor: AppColors.white,
          callToActionTextStyle: NativeTemplateTextStyle(
            textColor: AppColors.white,
            backgroundColor: AppColors.primaryGreen,
            style: NativeTemplateFontStyle.bold,
          ),
          primaryTextStyle: NativeTemplateTextStyle(
            textColor: AppColors.textDark,
            style: NativeTemplateFontStyle.bold,
          ),
          secondaryTextStyle: NativeTemplateTextStyle(
            textColor: AppColors.textMuted,
          ),
          tertiaryTextStyle: NativeTemplateTextStyle(
            textColor: AppColors.textMuted,
          ),
        ),
      ),
      builder: (ad) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: Container(
          height: _height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.surfaceMedium),
          ),
          child: AdWidget(ad: ad),
        ),
      ),
    );
  }
}

typedef _LoadListener = ({
  void Function(Ad ad) onLoaded,
  void Function(Ad ad, LoadAdError error) onFailed,
});

/// Loads one ad, takes no space until it arrives, and disposes it afterwards.
class _AdLoader extends ConsumerStatefulWidget {
  const _AdLoader({required this.create, required this.builder});

  final AdWithView Function(_LoadListener listener) create;
  final Widget Function(AdWithView ad) builder;

  @override
  ConsumerState<_AdLoader> createState() => _AdLoaderState();
}

class _AdLoaderState extends ConsumerState<_AdLoader>
    with AutomaticKeepAliveClientMixin {
  static const _retryDelay = Duration(minutes: 1);

  AdWithView? _ad;
  bool _loaded = false;
  Timer? _retry;

  /// Scrolling an ad off screen and back must not request a new one.
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    await _sdkReady;
    if (!mounted) return;
    final ad = widget.create((
      onLoaded: (loadedAd) {
        ref.read(analyticsServiceProvider).logEvent(
          'ad_slot_loaded',
          parameters: {
            'ad_format': loadedAd is BannerAd ? 'banner' : 'native',
          },
        );
        if (mounted) setState(() => _loaded = true);
      },
      onFailed: (ad, error) {
        ref.read(analyticsServiceProvider).logEvent(
          'ad_slot_failed',
          parameters: {'error_code': error.code},
        );
        debugPrint('Ad failed to load: ${error.code} ${error.message}');
        ad.dispose();
        if (!mounted) return;
        _ad = null;
        _retry = Timer(_retryDelay, _load);
      },
    ));
    _ad = ad;
    await ad.load();
  }

  @override
  void dispose() {
    _retry?.cancel();
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final ad = _ad;
    if (!_loaded || ad == null) return const SizedBox.shrink();
    return widget.builder(ad);
  }
}
