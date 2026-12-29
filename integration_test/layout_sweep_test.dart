// Phase 3: every screen on a small phone, a large phone and a tablet, in both
// languages, at three text scales. Run with `run-local-qa.sh layout`.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:farm2fork_mobile/app/app.dart';
import 'package:farm2fork_mobile/app/router.dart';
import 'package:farm2fork_mobile/core/localization/locale_controller.dart';
import 'package:farm2fork_mobile/core/theme/font_size_controller.dart';
import 'package:farm2fork_mobile/features/auth/presentation/providers/auth_controller.dart';
import 'package:farm2fork_mobile/features/cart/presentation/providers/cart_controller.dart';
import 'package:farm2fork_mobile/features/marketplace/presentation/providers/marketplace_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'journeys_test.dart' as journeys;
import 'journeys_test.dart' show Journeys, host, password;

const shots = String.fromEnvironment('F2F_SHOTS');

const sizes = {
  'small': Size(360, 640),
  'large': Size(430, 932),
  'tablet': Size(820, 1180),
};
// 1.0 and 1.3 are the app's smallest and largest settings; 1.6 is beyond them.
const scales = [1.0, 1.3, 1.6];
const languages = ['en', 'ur'];

/// finding -> the combinations it appeared in.
final findings = <String, Set<String>>{};
final visited = <String>[];

void note(String finding, String at) =>
    findings.putIfAbsent(finding, () => <String>{}).add(at);

/// The first line of the error and the widget in this project that caused it.
String describe(FlutterErrorDetails details) {
  final all = details.toString();
  final source = RegExp(r'farm2fork-mobile/(lib/[^\s:]+:\d+)').firstMatch(all);
  final first = details
      .exceptionAsString()
      .split('\n')
      .first
      .replaceAll(RegExp(r'[\d.]+ pixels'), 'N pixels')
      .replaceAll(RegExp(r'#[0-9a-f]{5}'), '');
  return '$first @ ${source?.group(1) ?? 'unknown'}';
}

void main() {
  // Registers the journeys' binding, offline guard and helpers, not its tests.
  final binding = journeys.setUpHarness();

  late ProviderContainer app;
  var where = '';
  var combo = '';

  Future<void> settle(WidgetTester t, [int frames = 4]) async {
    for (var i = 0; i < frames; i++) {
      await t.pump(const Duration(milliseconds: 80));
    }
  }

  Future<void> snapshot(WidgetTester t, String name) async {
    final view = binding.renderViews.first;
    final layer = view.debugLayer! as OffsetLayer;
    final image = await layer.toImage(Offset.zero & t.view.physicalSize);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$shots/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
  }

  /// Text the reader cannot see in full.
  void checkText(String at) {
    for (final element in find.byType(RichText).evaluate()) {
      final box = element.renderObject;
      if (box is! RenderParagraph || !box.hasSize) continue;
      final text = box.text.toPlainText().replaceAll('\n', ' ').trim();
      if (text.isEmpty) continue;
      final short = text.length > 60 ? text.substring(0, 60) : text;
      if (box.didExceedMaxLines) {
        note('truncated | $where | "$short"', at);
      } else if (box.size.height + 1 <
          box.getMaxIntrinsicHeight(box.size.width)) {
        note('clipped | $where | "$short"', at);
      }
      if (at.startsWith('ur') &&
          !RegExp(r'[\u0600-\u06FF]').hasMatch(text) &&
          RegExp(r'[A-Za-z]{3,} [A-Za-z]{2,}').hasMatch(text)) {
        note('english-in-urdu | $where | "$short"', at);
      }
    }
  }

  Future<void> check(WidgetTester t) async {
    // Overflow is reported once per render object; this arms them all again.
    binding.renderViews.first.reassemble();
    await settle(t, 2);
    checkText(combo);
    // Lazy lists only build, and only overflow, once scrolled to.
    final moved = <ScrollPosition, double>{};
    for (final state in t.stateList<ScrollableState>(find.byType(Scrollable))) {
      final position = state.position;
      if (position.axis != Axis.vertical ||
          !position.hasContentDimensions ||
          position.maxScrollExtent <= position.pixels) {
        continue;
      }
      moved[position] = position.pixels;
      position.jumpTo(position.maxScrollExtent);
    }
    if (moved.isNotEmpty) {
      await settle(t, 2);
      checkText(combo);
      for (final entry in moved.entries) {
        if (entry.key.hasPixels) entry.key.jumpTo(entry.value);
      }
    }
  }

  Future<void> screen(WidgetTester t, String name, String route) async {
    where = name;
    combo = 'loading';
    app.read(goRouterProvider).go(route);
    await settle(t, 8);
    final until = DateTime.now().add(const Duration(seconds: 10));
    while (find.byType(CircularProgressIndicator).evaluate().isNotEmpty &&
        DateTime.now().isBefore(until)) {
      await t.pump(const Duration(milliseconds: 100));
    }
    final at = app
        .read(goRouterProvider)
        .routerDelegate
        .currentConfiguration
        .uri;
    visited.add('$name -> $at');
    for (final language in languages) {
      await app
          .read(localeControllerProvider.notifier)
          .setLocale(Locale(language));
      for (final entry in sizes.entries) {
        for (final scale in scales) {
          await app.read(fontSizeControllerProvider.notifier).setScale(scale);
          t.view.physicalSize = entry.value * t.view.devicePixelRatio;
          combo = '$language ${entry.key} $scale';
          await settle(t);
          final before = findings.length;
          await check(t);
          // One picture per new overflow or clipped text.
          final fresh = findings.keys
              .skip(before)
              .where(
                (k) => !k.startsWith('english') && !k.startsWith('truncated'),
              );
          if (fresh.isNotEmpty) await snapshot(t, '${findings.length}');
        }
      }
    }
    await app
        .read(localeControllerProvider.notifier)
        .setLocale(const Locale('en'));
    await app.read(fontSizeControllerProvider.notifier).setScale(1.0);
    t.view.resetPhysicalSize();
    await settle(t);
  }

  Future<void> start(WidgetTester t, [String? who]) async {
    await t.launch();
    app = ProviderScope.containerOf(t.element(find.byType(Farm2ForkApp)));
    if (who == null) return;
    await app
        .read(authControllerProvider.notifier)
        .signInWithEmail(email: '$who@qa.farm2fork.test', password: password);
    await settle(t, 10);
    expect(app.read(authControllerProvider).value?.isAuthenticated, isTrue);
  }

  testWidgets('layout sweep', (t) async {
    Directory(shots).createSync(recursive: true);
    await host('/__run/seed');
    final ids = await host('/__run/layout-data') as Map<String, dynamic>;
    final previous = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.toString().contains('tile.openstreetmap.org')) return;
      note('error | $where | ${describe(details)}', combo);
    };
    addTearDown(t.view.reset);

    const help = [
      'language-display',
      'notifications',
      'contact-us',
      'about',
      'privacy',
      'terms',
      'faqs',
    ];
    try {
      await start(t);
      for (final r in ['marketplace', 'trace', 'cart', 'profile']) {
        await screen(t, 'guest $r', '/guest/$r');
      }
      for (final r in help) {
        await screen(t, 'settings $r', '/settings/$r');
      }
      await screen(t, 'login', '/auth/login');
      await screen(t, 'sign up', '/auth/onboarding');
      await screen(t, 'verify email', '/auth/verify');
      await screen(
        t,
        'product detail',
        '/marketplace/products/${ids['longProduct']}',
      );
      await screen(t, 'product trace', '/trace/products/${ids['product']}');

      await start(t, 'buyer');
      await screen(t, 'buyer marketplace', '/buyer/marketplace');
      await screen(t, 'buyer empty cart', '/buyer/cart');
      final product = await app
          .read(marketplaceRepositoryProvider)
          .getProductById(ids['longProduct'] as String);
      app.read(cartControllerProvider.notifier).addItem(product!, quantity: 12);
      for (final r in ['cart', 'orders', 'trace', 'profile', 'community']) {
        await screen(t, 'buyer $r', '/buyer/$r');
      }
      await screen(t, 'checkout', '/checkout');
      await screen(t, 'payments', '/payments?orderId=${ids['order']}');
      await screen(t, 'order detail', '/orders/${ids['order']}');
      await screen(t, 'order trace', '/trace/orders/${ids['order']}');
      await screen(t, 'shipment tracking', '/shipments/${ids['shipment']}');
      await screen(t, 'notifications', '/notifications');
      await screen(t, 'mandi rates', '/rates');
      await screen(t, 'new post', '/community/new');
      await screen(t, 'post detail', '/community/posts/${ids['post']}');
      await screen(t, 'edit profile', '/settings/profile');

      await start(t, 'farmer');
      for (final r in [
        'listings',
        'create-listing',
        'orders',
        'feed',
        'profile',
        'loans',
        'reviews',
      ]) {
        await screen(t, 'farmer $r', '/farmer/$r');
      }
      await screen(
        t,
        'edit listing',
        '/farmer/listings/edit/${ids['longProduct']}',
      );
      await screen(t, 'farm location', '/settings/farm-location');
      await screen(t, 'farmer edit profile', '/settings/profile');

      await start(t, 'driver');
      for (final r in [
        'deliveries',
        'shipments',
        'trace',
        'profile',
        'earnings',
      ]) {
        await screen(t, 'driver $r', '/transporter/$r');
      }
      await screen(t, 'driver shipment', '/shipments/${ids['shipment']}');

      await start(t, 'partner');
      for (final r in ['loans', 'feed', 'profile']) {
        await screen(t, 'partner $r', '/finance/$r');
      }
    } finally {
      FlutterError.onError = previous;
      final report = [
        'Screens visited: ${visited.length}',
        ...visited,
        '',
        'Findings: ${findings.length}',
        for (final e in findings.entries)
          '${e.key}  [${e.value.length}: ${e.value.take(6).join(', ')}]',
      ].join('\n');
      File('$shots/report.txt').writeAsStringSync(report);
    }

    // The gate: nothing overflows or is cut off at a scale users can choose.
    final blocking = [
      for (final e in findings.entries)
        if ((e.key.startsWith('error') || e.key.startsWith('clipped')) &&
            e.value.any((at) => !at.endsWith(' 1.6')))
          e.key,
    ];
    expect(blocking, isEmpty);
  }, timeout: const Timeout(Duration(minutes: 40)));
}
