import 'package:farm2fork_mobile/app/navigation/app_nav_config.dart';
import 'package:farm2fork_mobile/core/localization/generated/app_localizations.dart';
import 'package:farm2fork_mobile/features/auth/data/models/auth_user.dart';
import 'package:farm2fork_mobile/features/auth/presentation/providers/auth_controller.dart';
import 'package:farm2fork_mobile/features/orders/data/models/order.dart';
import 'package:farm2fork_mobile/features/orders/presentation/screens/order_detail_screen.dart';
import 'package:farm2fork_mobile/features/payments/data/models/payment.dart';
import 'package:farm2fork_mobile/features/payments/data/repositories/mock_payments_repository.dart';
import 'package:farm2fork_mobile/features/payments/data/repositories/payments_repository_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

class _Auth extends AuthController {
  _Auth(this.role);
  final AppUserRole role;

  @override
  Future<AuthState> build() async => AuthState(
    status: AuthStatus.authenticated,
    user: AuthUser(
      id: 'u1',
      email: 'user@example.test',
      role: role,
      isVerified: true,
      isActive: true,
    ),
  );
}

class _Payments extends MockPaymentsRepository {
  _Payments({this.fail = false});
  final bool fail;
  int calls = 0;

  @override
  Future<Payment?> findForOrder(String orderId) async {
    calls++;
    if (fail) throw StateError('offline');
    return Payment(
      id: 'p1',
      orderId: orderId,
      amount: 105,
      currency: 'PKR',
      status: PaymentStatus.failed,
      createdAt: DateTime(2026, 10, 14),
    );
  }
}

Future<void> _pump(
  WidgetTester tester,
  _Payments payments, {
  AppUserRole role = AppUserRole.buyer,
}) async {
  tester.view.physicalSize = const Size(360, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final order = Order(
    id: '6a2fe77bb77795516febc287',
    buyerId: 'u1',
    farmerId: 'f1',
    items: const [],
    totalAmount: 100,
    platformFeePercent: 5,
    platformFeeAmount: 5,
    grandTotal: 105,
    shippingAddress: const OrderAddress(
      street: 'Test street',
      city: 'Lahore',
      province: 'Punjab',
    ),
    status: OrderStatus.pending,
    createdAt: DateTime(2026, 10, 14),
    updatedAt: DateTime(2026, 10, 14),
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(() => _Auth(role)),
        orderDetailProvider.overrideWith((ref, id) async => order),
        paymentsRepositoryProvider.overrideWithValue(payments),
      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, _) => MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: OrderDetailScreen(orderId: order.id),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows a failed payment as the journey state', (tester) async {
    await _pump(tester, _Payments());
    expect(find.text('Payment did not go through'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a failed lookup still shows the order, marked incomplete', (
    tester,
  ) async {
    await _pump(tester, _Payments(fail: true));
    expect(find.text('Waiting for payment'), findsOneWidget);
    expect(find.textContaining("couldn't be loaded"), findsOneWidget);
  });

  testWidgets('farmers never ask for the buyer payment', (tester) async {
    final payments = _Payments();
    await _pump(tester, payments, role: AppUserRole.farmer);
    expect(find.text('Waiting for payment'), findsOneWidget);
    expect(payments.calls, 0);
  });
}
