import 'package:farm2fork_mobile/core/analytics/analytics_providers.dart';
import 'package:farm2fork_mobile/core/error/api_exception.dart';
import 'package:farm2fork_mobile/core/location/geo_point.dart';
import 'package:farm2fork_mobile/features/auth/data/models/onboarding_request.dart';
import 'package:farm2fork_mobile/features/auth/data/repositories/auth_repository_provider.dart';
import 'package:farm2fork_mobile/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:farm2fork_mobile/features/auth/presentation/providers/auth_controller.dart';
import 'package:farm2fork_mobile/features/payments/data/models/payment.dart';
import 'package:farm2fork_mobile/features/payments/data/repositories/mock_payments_repository.dart';
import 'package:farm2fork_mobile/features/payments/data/repositories/payments_repository_provider.dart';
import 'package:farm2fork_mobile/features/payments/presentation/providers/payment_controller.dart';
import 'package:farm2fork_mobile/features/traceability/data/models/order_trace.dart';
import 'package:farm2fork_mobile/features/traceability/data/services/order_trace_service.dart';
import 'package:farm2fork_mobile/features/traceability/presentation/screens/order_trace_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/harness.dart';
import '../../support/recording_analytics.dart';

const _orderId = '6a2fe77bb77795516febc287';

class _PaidPayments extends MockPaymentsRepository {
  _PaidPayments(this.paidAt);
  final Map<String, DateTime?> paidAt;

  @override
  Future<Payment?> findForOrder(String orderId) async => Payment(
    id: 'pay_$orderId',
    orderId: orderId,
    amount: 870,
    currency: 'PKR',
    status: PaymentStatus.success,
    createdAt: DateTime(2026, 8, 11),
    paidAt: paidAt[orderId],
  );
}

void main() {
  for (final (credential, method) in [
    (const GoogleOnboardingCredential(), 'google'),
    (
      const EmailPasswordOnboardingCredential(
        email: 'new.farmer@test.com',
        password: 'Password123!',
      ),
      'email',
    ),
  ]) {
    test('sign_up reports $method as the method, not the role', () async {
      final analytics = RecordingAnalytics();
      final container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(MockAuthRepository()),
          analyticsServiceProvider.overrideWithValue(analytics),
        ],
      );
      addTearDown(container.dispose);
      await container.read(authControllerProvider.future);
      await container
          .read(authControllerProvider.notifier)
          .completeOnboarding(
            FarmerOnboardingRequest(
              credential: credential,
              cnic: '35202-1234567-1',
              farmName: 'Green Acres',
              farmAddress: 'Chak 5, Canal Road',
              farmCity: 'Multan',
              farmProvince: 'Punjab',
              farmPin: const GeoPoint(30.1968, 71.4782),
            ),
          );
      expect(analytics.paramsOf('sign_up'), {
        'signup_role': 'farmer',
        'method': method,
      });
    });
  }

  test('reopening an older paid order is not a new purchase', () async {
    final analytics = RecordingAnalytics();
    final container = ProviderContainer(
      overrides: [
        analyticsServiceProvider.overrideWithValue(analytics),
        paymentsRepositoryProvider.overrideWithValue(
          _PaidPayments({
            'new': DateTime.now(),
            'old': DateTime.now().subtract(const Duration(days: 30)),
            'undated': null,
          }),
        ),
      ],
    );
    addTearDown(container.dispose);
    final result = await container
        .read(paymentControllerProvider.notifier)
        .refresh(['new', 'old', 'undated']);
    expect(result.successfulOrderIds, ['new', 'old', 'undated']);
    expect(analytics.paramsOf('purchase'), {'order_id': 'new'});
  });

  testWidgets('a loaded order trace is reported once', (tester) async {
    final analytics = RecordingAnalytics();
    final trace = OrderTrace.fromJson({
      'order': {
        'id': _orderId,
        'reference': 'EBC287',
        'status': 'paid',
        'paidAt': '2026-10-28T10:00:00Z',
        'items': <Object>[],
      },
      'farmer': {'farmName': 'Test farm'},
      'events': <Object>[],
      'summary': {
        'totalEvents': 0,
        'confirmedEvents': 0,
        'originVerified': true,
        'ledgerCheck': 'checked',
      },
    });
    await pumpScreen(
      tester,
      const OrderTraceScreen(orderId: _orderId),
      overrides: [
        analyticsServiceProvider.overrideWithValue(analytics),
        orderTraceProvider(_orderId).overrideWith((_) async => trace),
      ],
    );
    expect(analytics.names, ['trace_verified']);
    expect(analytics.paramsOf('trace_verified'), {
      'target_type': 'order',
      'target_id': _orderId,
      'origin_status': 'paid',
      'event_count': 0,
    });
  });

  testWidgets('a missing order trace is reported as not found', (tester) async {
    final analytics = RecordingAnalytics();
    await pumpScreen(
      tester,
      const OrderTraceScreen(orderId: _orderId),
      overrides: [
        analyticsServiceProvider.overrideWithValue(analytics),
        orderTraceProvider(_orderId).overrideWith(
          (_) async => throw const ApiException(ApiErrorKind.notFound),
        ),
      ],
    );
    await tester.pump(const Duration(seconds: 30));
    await tester.pumpAndSettle();
    expect(analytics.names.toSet(), {'trace_lookup_failed'});
    expect(analytics.events.last.$2['failure_reason'], 'not_found');
  });
}
