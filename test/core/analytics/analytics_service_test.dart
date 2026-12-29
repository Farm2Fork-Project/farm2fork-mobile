import 'package:flutter_test/flutter_test.dart';
import 'package:farm2fork_mobile/core/analytics/analytics_service.dart';

void main() {
  test('sanitizeAnalyticsParameters encodes bools, drops nulls, and truncates strings', () {
    final clean = sanitizeAnalyticsParameters({
      'ok': true,
      'no': false,
      'empty': null,
      'blank': '   ',
      'count': 3,
      'price': 199.5,
      'bad': double.nan,
      'long': 'x' * 150,
    });
    expect(clean, {
      'ok': 'true',
      'no': 'false',
      'count': 3,
      'price': 199.5,
      'long': 'x' * 100,
    });
  });

  test('inferMobileSurface maps routes accurately', () {
    expect(inferMobileSurface('/guest/marketplace'), 'guest');
    expect(inferMobileSurface('/auth/login'), 'auth');
    expect(inferMobileSurface('/buyer/cart'), 'buyer');
    expect(inferMobileSurface('/product/mango-123'), 'buyer');
    expect(inferMobileSurface('/farmer/listings'), 'farmer');
    expect(inferMobileSurface('/transporter/deliveries'), 'transporter');
    expect(inferMobileSurface('/shipments/abc'), 'transporter');
    expect(inferMobileSurface('/finance/loans/1'), 'financial_partner');
    expect(inferMobileSurface('/trace/products/1'), 'trace');
    expect(inferMobileSurface('/settings/profile'), 'settings');
  });

  test('NoopAnalyticsService safely handles calls without Firebase', () {
    const noop = NoopAnalyticsService();
    expect(
      () => noop.logEvent('test_event', parameters: {'ok': true}),
      returnsNormally,
    );
    expect(
      noop.logPurchaseOnce(orderId: 'o1', value: 100),
      isFalse,
    );
  });
}
