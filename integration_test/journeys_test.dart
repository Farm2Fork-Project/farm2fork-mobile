// Core journeys (F01-F04, F07, F08) against the local QA stack only.
// Run through farm2fork-backend/run-local-qa.sh, which passes the defines.
import 'dart:convert';
import 'dart:io';

import 'package:farm2fork_mobile/core/network/provider_retry.dart';
import 'package:farm2fork_mobile/app/app.dart';
import 'package:farm2fork_mobile/app/bootstrap.dart';
import 'package:farm2fork_mobile/core/localization/generated/app_localizations.dart';
import 'package:farm2fork_mobile/core/widgets/app_button.dart';
import 'package:farm2fork_mobile/core/widgets/app_text_field.dart';
import 'package:farm2fork_mobile/features/auth/presentation/widgets/auth_form_widgets.dart';
import 'package:farm2fork_mobile/features/notifications/push/push_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

const password = 'qa-local-password-1';
const proxy = 'http://127.0.0.1:8101';
const device = String.fromEnvironment('F2F_SIMULATOR');
const lahore = '31.5204,74.3587';
const nearFarm = '31.7100,73.9800';
final l = lookupAppLocalizations(const Locale('en'));

/// Blocks every connection that is not to this machine and remembers it.
class LocalOnly extends HttpOverrides {
  static final List<String> outside = [];
  static bool apiDown = false;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final client = super.createHttpClient(context);
    client.connectionFactory = (uri, proxyHost, proxyPort) {
      final local = uri.host == '127.0.0.1' || uri.host == 'localhost';
      if (!local) {
        // Map tiles are expected; refusing them only leaves the map blank.
        if (uri.host != 'tile.openstreetmap.org') {
          outside.add('$uri');
        }
        throw const SocketException('blocked: QA runs offline');
      }
      if (apiDown && uri.port == 3102) {
        throw const SocketException('QA: API unreachable');
      }
      return Socket.startConnect(uri.host, uri.port);
    };
    return client;
  }
}

/// A bottom-bar tab. Only the selected one shows text, so match its
/// accessibility label.
Finder tab(String label) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      w.properties.button == true &&
      w.properties.label == label,
);

Future<dynamic> host(String path, {Map<String, Object>? body}) async {
  final client = HttpClient();
  final request = body == null
      ? await client.getUrl(Uri.parse('$proxy$path'))
      : await client.postUrl(Uri.parse('$proxy$path'));
  if (body != null) request.write(jsonEncode(body));
  final response = await request.close();
  final text = await response.transform(utf8.decoder).join();
  client.close();
  if (response.statusCode != 200) throw StateError('host $path: $text');
  return jsonDecode(text);
}

extension Journeys on WidgetTester {
  /// Pumps until [finder] matches. A state assertion, not a fixed wait.
  Future<void> waitFor(
    Finder finder, {
    Duration timeout = const Duration(seconds: 30),
  }) async {
    final end = DateTime.now().add(timeout);
    while (finder.evaluate().isEmpty) {
      if (DateTime.now().isAfter(end)) {
        final seen = find
            .byType(Text)
            .evaluate()
            .map((e) => (e.widget as Text).data)
            .whereType<String>()
            .join(' | ');
        fail('Timed out waiting for $finder. On screen: $seen');
      }
      await pump(const Duration(milliseconds: 100));
    }
    // Let route and sheet transitions finish before touching anything.
    for (var i = 0; i < 6; i++) {
      await pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> tapOn(Finder finder) async {
    await waitFor(finder);
    await ensureVisible(finder.first);
    await pump(const Duration(milliseconds: 300));
    await tap(finder.first);
    await pump(const Duration(milliseconds: 100));
  }

  Future<void> fill(Type field, String label, String value) async {
    final box = field == TextField
        ? find.widgetWithText(TextField, label)
        : find.descendant(
            of: find.byWidgetPredicate(
              (w) =>
                  (field == AppTextField &&
                      w is AppTextField &&
                      w.label == label) ||
                  (field == AuthTextField &&
                      w is AuthTextField &&
                      w.label == label),
            ),
            matching: find.byType(EditableText),
          );
    await waitFor(box);
    await ensureVisible(box.first);
    testTextInput.register();
    // Focus without a pointer tap, which the keyboard could put on a button.
    await showKeyboard(box.first);
    await pump(const Duration(milliseconds: 100));
    await enterText(box.first, value);
    await pump(const Duration(milliseconds: 100));
  }

  Future<void> launch() async {
    await FirebaseAuth.instance.signOut();
    await const FlutterSecureStorage().deleteAll();
    await pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        retry: appRetry,
        // FCM would call Google, so push is switched off for tests.
        overrides: [pushServiceProvider.overrideWithValue(NoopPushService())],
        child: const Farm2ForkApp(),
      ),
    );
    await waitFor(tab(l.navProfile));
  }

  Future<void> signIn(String who) async {
    await tapOn(tab(l.navProfile));
    await tapOn(find.text(l.login));
    await waitFor(find.byType(AuthTextField));
    await fill(AuthTextField, l.email, '$who@qa.farm2fork.test');
    await fill(AuthTextField, l.password, password);
    FocusManager.instance.primaryFocus?.unfocus();
    await tapOn(find.text(l.login).last);
  }

  Future<void> pinMyLocation() async {
    await host('/__run/gps/$device/$lahore');
    await tapOn(find.text(l.useMyLocation));
    await pump(const Duration(seconds: 1));
    await tapOn(find.text(l.confirmLocation));
  }
}

/// Framework errors tolerated here; anything else still fails the test.
void journey(String name, Future<void> Function(WidgetTester t) body) {
  testWidgets(name, (t) async {
    final report = FlutterError.onError;
    FlutterError.onError = (details) {
      final text = details.exceptionAsString();
      // Map tiles are refused on purpose.
      if (text.contains('tile.openstreetmap.org')) return;
      report?.call(details);
    };
    try {
      await body(t);
    } finally {
      FlutterError.onError = report;
    }
  });
}

/// The binding, offline guard and local Firebase that every device suite needs.
IntegrationTestWidgetsFlutterBinding setUpHarness() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    HttpOverrides.global = LocalOnly();
    await bootstrap();
    await host('/__run/seed');
    expect(
      device,
      isNotEmpty,
      reason: 'pass --dart-define=F2F_SIMULATOR=<udid>',
    );
  });
  tearDownAll(
    () => expect(
      LocalOnly.outside,
      isEmpty,
      reason: 'requests left this machine',
    ),
  );
  return binding;
}

void main() {
  setUpHarness();
  tearDown(() async {
    LocalOnly.apiDown = false;
    await host('/__mode', body: {'mode': 'pass'});
  });
  journey('F01/F06: wrong password is refused, farmer signs in', (t) async {
    await t.launch();
    await t.tapOn(tab(l.navProfile));
    await t.tapOn(find.text(l.login));
    await t.fill(AuthTextField, l.email, 'farmer@qa.farm2fork.test');
    await t.fill(AuthTextField, l.password, 'not-the-password');
    FocusManager.instance.primaryFocus?.unfocus();
    await t.tapOn(find.text(l.login).last);
    await t.waitFor(find.byType(AuthNoticeBanner));
    await t.fill(AuthTextField, l.password, password);
    FocusManager.instance.primaryFocus?.unfocus();
    await t.tapOn(find.text(l.login).last);
    await t.waitFor(find.text('Chaunsa Mangoes'));
  });

  journey('F02/F08: farmer publishes by hand while the AI is down', (t) async {
    await host('/__mode', body: {'mode': 'down'});
    await t.launch();
    await t.signIn('farmer');
    await t.waitFor(find.text('Chaunsa Mangoes'));
    await t.tapOn(tab(l.navCreateListing));
    await t.fill(AppTextField, l.produceName, 'Mobile Mangoes');
    await t.fill(
      AppTextField,
      l.description,
      'Fresh from the QA farm, hand picked this morning.',
    );
    FocusManager.instance.primaryFocus?.unfocus();
    await t.tapOn(find.text(l.next));
    await t.fill(AppTextField, l.priceWithCurrency, '310');
    await t.fill(AppTextField, l.quantity, '30');
    FocusManager.instance.primaryFocus?.unfocus();
    await t.tapOn(find.text(l.aiSuggestPrice));
    await t.pump(const Duration(seconds: 1));
    await t.tapOn(find.widgetWithText(AppButton, l.createListingTitle));
    await t.waitFor(find.text('Mobile Mangoes'));
    final counts = await host('/__run/counts');
    expect(counts['listings'], 3, reason: 'two seeded listings plus this one');
  });

  journey('F03: buyer orders and completes the test payment', (t) async {
    await host('/__run/seed');
    await t.launch();
    await t.signIn('buyer');
    await t.tapOn(find.text('Chaunsa Mangoes'));
    await t.tapOn(find.text(l.addToCart));
    await t.tapOn(tab(l.navCart));
    await t.tapOn(find.text(l.checkout).last);
    await t.tapOn(find.text(l.cityPickerFieldHint));
    await t.tapOn(find.text(l.provincePunjab));
    await t.fill(TextField, l.cityPickerSearchHint, 'Lahore');
    await t.tapOn(find.text('Lahore').last);
    await t.tapOn(find.text(l.pinDropoffOnMap));
    await t.pinMyLocation();
    await t.fill(AppTextField, l.streetAddress, '21 Market Road');
    FocusManager.instance.primaryFocus?.unfocus();
    // The pin alone priced the delivery: no extra quote step.
    await t.tapOn(find.text(l.placeOrderCount(1)));
    await t.tapOn(find.text(l.completeTestPayment));
    await t.waitFor(find.text(l.paymentComplete));
    expect((await host('/__run/counts'))['orders'], 1);
  });

  journey('F07: the marketplace recovers after the API is unreachable', (
    t,
  ) async {
    await host('/__run/seed');
    LocalOnly.apiDown = true;
    await t.launch();
    final from = DateTime.now();
    await t.waitFor(find.text(l.retry), timeout: const Duration(seconds: 10));
    debugPrint(
      'QA: offline error shown after ${DateTime.now().difference(from).inSeconds}s',
    );
    LocalOnly.apiDown = false;
    await t.tapOn(find.text(l.retry));
    await t.waitFor(find.text('Chaunsa Mangoes'));
  });

  journey('F04: driver accepts, collects, delivers with the code and is paid', (
    t,
  ) async {
    await host('/__run/seed');
    await host('/__run/paid-order');
    await t.launch();
    await t.signIn('driver');
    await t.waitFor(tab(l.navProfile));
    await host('/__run/gps/$device/$nearFarm');
    await t.tapOn(find.text(l.retry));
    await t.tapOn(find.text(l.acceptDelivery));
    await t.tapOn(find.text(l.confirmPickup));
    await t.tapOn(find.text(l.startTransit));
    await t.tapOn(find.text(l.confirmDelivery));
    final code = await host('/__run/code') as String;
    final codeBox = find.widgetWithText(TextField, l.deliveryCodeTitle);
    await t.waitFor(codeBox);
    await t.enterText(codeBox, code);
    FocusManager.instance.primaryFocus?.unfocus();
    await t.tapOn(find.text(l.verifyDelivery));
    await t.pump(const Duration(seconds: 2));
    expect((await host('/__run/counts'))['earnings'], 1);
  });
}
