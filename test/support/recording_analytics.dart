import 'package:farm2fork_mobile/core/analytics/analytics_service.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

/// Records the events the screens under test report, in order.
class RecordingAnalytics extends NoopAnalyticsService {
  final events = <(String, Map<String, Object?>)>[];

  List<String> get names => [for (final (name, _) in events) name];

  Map<String, Object?> paramsOf(String name) =>
      events.singleWhere((event) => event.$1 == name).$2;

  @override
  void logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
    String? surface,
  }) => events.add((name, parameters));

  @override
  void logSignUp({required String role, required String method}) =>
      events.add(('sign_up', {'signup_role': role, 'method': method}));

  @override
  void logBeginCheckout({
    required List<AnalyticsEventItem> items,
    required double value,
    required int farmerGroupCount,
    String currency = 'PKR',
  }) => events.add(('begin_checkout', {'items': items.length}));

  @override
  void logAddShippingInfo({
    required double value,
    required double shipping,
    required int farmerGroupCount,
    String? city,
    String? province,
    String currency = 'PKR',
  }) => events.add(('add_shipping_info', {'value': value, 'shipping': shipping}));

  @override
  bool logPurchaseOnce({
    required String orderId,
    required double value,
    double? shipping,
    String? paymentType,
    List<AnalyticsEventItem>? items,
    String currency = 'PKR',
  }) {
    events.add(('purchase', {'order_id': orderId}));
    return true;
  }
}
