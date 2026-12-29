enum PaymentStatus { pending, success, failed, refunded }

class Payment {
  const Payment({
    required this.id,
    required this.orderId,
    required this.amount,
    required this.currency,
    required this.status,
    required this.createdAt,
    this.gateway,
    this.checkoutUrl,
    this.paidAt,
  });

  final String id;
  final String orderId;
  final double amount;
  final String currency;
  final PaymentStatus status;
  final DateTime createdAt;
  final String? gateway;
  final String? checkoutUrl;
  final DateTime? paidAt;

  /// Paid within the last day. Analytics dates a sale when it is reported, so
  /// reopening an older paid order must not count as a new purchase.
  bool get isRecentlyPaid {
    final paid = paidAt;
    return status == PaymentStatus.success &&
        paid != null &&
        DateTime.now().difference(paid) < const Duration(days: 1);
  }
}
