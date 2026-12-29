import 'dart:async';
import 'dart:io' show Platform;

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

/// Consistent cross-platform analytics contract for Farm2Fork (iOS, Android).
///
/// Rules enforced centrally:
/// - Zero PII (never pass email, phone, name, CNIC, street address, or raw
///   user comments).
/// - All booleans encoded as `"true"` / `"false"` strings (Firebase Analytics
///   rejects raw booleans on native platforms).
/// - Nulls omitted; strings truncated to 100 chars; max 25 parameters per event.
/// - Every event carries `app_platform`, `app_surface`, `user_role`, and
///   `app_locale`.
abstract class AnalyticsService {
  const AnalyticsService();

  void updateContext({String? userRole, String? locale, String? surface});

  void setUserIdentity({
    required String? userId,
    required String role,
    required String locale,
  });

  void logScreenView({
    required String screenName,
    String? screenClass,
    String? routePath,
  });

  void logDeepLinkOpen({
    required Uri uri,
    String? surface,
  });

  void logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
    String? surface,
  });

  void logLogin({required String method});

  void logSignupStarted({required String role, required String method});

  void logSignUp({required String role, required String method});

  void logSearch({required String searchTerm, String? surface, int? resultCount});

  void logShare({
    required String contentType,
    required String itemId,
    required String method,
  });

  void logViewItemList({
    required String listId,
    required String listName,
    required List<AnalyticsEventItem> items,
  });

  void logViewItem({
    required AnalyticsEventItem item,
    double? value,
    String currency = 'PKR',
  });

  void logAddToCart({
    required AnalyticsEventItem item,
    required double value,
    String currency = 'PKR',
  });

  void logRemoveFromCart({
    required AnalyticsEventItem item,
    required double value,
    String currency = 'PKR',
  });

  void logViewCart({
    required List<AnalyticsEventItem> items,
    required double value,
    required int farmerGroupCount,
    String currency = 'PKR',
  });

  void logBeginCheckout({
    required List<AnalyticsEventItem> items,
    required double value,
    required int farmerGroupCount,
    String currency = 'PKR',
  });

  void logAddShippingInfo({
    required double value,
    required double shipping,
    required int farmerGroupCount,
    String? city,
    String? province,
    String currency = 'PKR',
  });

  void logAddPaymentInfo({
    required String orderId,
    required String paymentType,
    required double value,
    String currency = 'PKR',
  });

  /// Returns `true` if logged, `false` if deduplicated as already logged.
  bool logPurchaseOnce({
    required String orderId,
    required double value,
    double? shipping,
    String? paymentType,
    List<AnalyticsEventItem>? items,
    String currency = 'PKR',
  });
}

String detectAppPlatform() {
  if (kIsWeb) return 'web';
  if (Platform.isIOS) return 'ios';
  if (Platform.isAndroid) return 'android';
  return 'other';
}

String inferMobileSurface(String path) {
  if (path.startsWith('/auth')) return 'auth';
  if (path.startsWith('/trace')) return 'trace';
  if (path.startsWith('/settings')) return 'settings';
  if (path.startsWith('/farmer')) return 'farmer';
  if (path.startsWith('/transporter') || path.startsWith('/shipments')) {
    return 'transporter';
  }
  if (path.startsWith('/finance')) return 'financial_partner';
  if (path.startsWith('/buyer') ||
      path.startsWith('/checkout') ||
      path.startsWith('/payments') ||
      path.startsWith('/orders') ||
      path.startsWith('/product') ||
      path.startsWith('/marketplace')) {
    return 'buyer';
  }
  return 'guest';
}

/// Sanitizes event parameters to match Firebase Analytics & Web GA4 rules.
Map<String, Object> sanitizeAnalyticsParameters(
  Map<String, Object?> raw,
) {
  final clean = <String, Object>{};
  for (final entry in raw.entries) {
    if (clean.length >= 25) break;
    final key = entry.key.length > 40 ? entry.key.substring(0, 40) : entry.key;
    final value = entry.value;
    if (value == null) continue;
    if (value is bool) {
      clean[key] = value ? 'true' : 'false';
    } else if (value is int) {
      clean[key] = value;
    } else if (value is double) {
      if (value.isFinite) clean[key] = value;
    } else if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isNotEmpty) {
        clean[key] = trimmed.length > 100 ? trimmed.substring(0, 100) : trimmed;
      }
    } else {
      final text = value.toString().trim();
      if (text.isNotEmpty) {
        clean[key] = text.length > 100 ? text.substring(0, 100) : text;
      }
    }
  }
  return clean;
}

class NoopAnalyticsService extends AnalyticsService {
  const NoopAnalyticsService();

  @override
  void updateContext({String? userRole, String? locale, String? surface}) {}

  @override
  void setUserIdentity({
    required String? userId,
    required String role,
    required String locale,
  }) {}

  @override
  void logScreenView({
    required String screenName,
    String? screenClass,
    String? routePath,
  }) {}

  @override
  void logDeepLinkOpen({required Uri uri, String? surface}) {}

  @override
  void logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
    String? surface,
  }) {}

  @override
  void logLogin({required String method}) {}

  @override
  void logSignupStarted({required String role, required String method}) {}

  @override
  void logSignUp({required String role, required String method}) {}

  @override
  void logSearch({
    required String searchTerm,
    String? surface,
    int? resultCount,
  }) {}

  @override
  void logShare({
    required String contentType,
    required String itemId,
    required String method,
  }) {}

  @override
  void logViewItemList({
    required String listId,
    required String listName,
    required List<AnalyticsEventItem> items,
  }) {}

  @override
  void logViewItem({
    required AnalyticsEventItem item,
    double? value,
    String currency = 'PKR',
  }) {}

  @override
  void logAddToCart({
    required AnalyticsEventItem item,
    required double value,
    String currency = 'PKR',
  }) {}

  @override
  void logRemoveFromCart({
    required AnalyticsEventItem item,
    required double value,
    String currency = 'PKR',
  }) {}

  @override
  void logViewCart({
    required List<AnalyticsEventItem> items,
    required double value,
    required int farmerGroupCount,
    String currency = 'PKR',
  }) {}

  @override
  void logBeginCheckout({
    required List<AnalyticsEventItem> items,
    required double value,
    required int farmerGroupCount,
    String currency = 'PKR',
  }) {}

  @override
  void logAddShippingInfo({
    required double value,
    required double shipping,
    required int farmerGroupCount,
    String? city,
    String? province,
    String currency = 'PKR',
  }) {}

  @override
  void logAddPaymentInfo({
    required String orderId,
    required String paymentType,
    required double value,
    String currency = 'PKR',
  }) {}

  @override
  bool logPurchaseOnce({
    required String orderId,
    required double value,
    double? shipping,
    String? paymentType,
    List<AnalyticsEventItem>? items,
    String currency = 'PKR',
  }) => false;
}

class FirebaseAnalyticsService extends AnalyticsService {
  FirebaseAnalyticsService(this._analytics, {String? platform})
    : _platform = platform ?? detectAppPlatform();

  final FirebaseAnalytics _analytics;
  final String _platform;
  final Set<String> _purchasedOrderIds = <String>{};

  String _userRole = 'guest';
  String _locale = 'en';
  String _surface = 'guest';

  Map<String, Object?> _baseParams(String? surface) => {
    'app_platform': _platform,
    'app_surface': surface ?? _surface,
    'user_role': _userRole,
    'app_locale': _locale,
  };

  void _safe(Future<void> Function() task) {
    unawaited(task().catchError((_) {}));
  }

  @override
  void updateContext({String? userRole, String? locale, String? surface}) {
    if (userRole != null) _userRole = userRole;
    if (locale != null) _locale = locale;
    if (surface != null) _surface = surface;
  }

  @override
  void setUserIdentity({
    required String? userId,
    required String role,
    required String locale,
  }) {
    _userRole = role;
    _locale = locale;
    _safe(() => _analytics.setUserId(id: userId));
    _safe(() => _analytics.setUserProperty(name: 'user_role', value: role));
    _safe(
      () => _analytics.setUserProperty(name: 'app_platform', value: _platform),
    );
    _safe(
      () => _analytics.setUserProperty(name: 'preferred_locale', value: locale),
    );
  }

  @override
  void logScreenView({
    required String screenName,
    String? screenClass,
    String? routePath,
  }) {
    final surface = routePath != null ? inferMobileSurface(routePath) : _surface;
    _surface = surface;
    final cleanName =
        screenName.length > 100 ? screenName.substring(0, 100) : screenName;
    final cleanClass = screenClass == null
        ? null
        : (screenClass.length > 100
            ? screenClass.substring(0, 100)
            : screenClass);
    _safe(
      () => _analytics.logScreenView(
        screenName: cleanName,
        screenClass: cleanClass,
        parameters: sanitizeAnalyticsParameters({
          ..._baseParams(surface),
          'route_path': routePath,
        }),
      ),
    );
  }

  @override
  void logDeepLinkOpen({required Uri uri, String? surface}) {
    logEvent(
      'deep_link_open',
      surface: surface ?? inferMobileSurface(uri.path),
      parameters: {
        'link_scheme': uri.scheme,
        'link_host': uri.host,
        'link_path': uri.path,
        'utm_source': uri.queryParameters['utm_source'],
        'utm_medium': uri.queryParameters['utm_medium'],
        'utm_campaign': uri.queryParameters['utm_campaign'],
        'utm_content': uri.queryParameters['utm_content'],
      },
    );
  }

  @override
  void logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
    String? surface,
  }) {
    final safeName = name.length > 40 ? name.substring(0, 40) : name;
    final sanitized = sanitizeAnalyticsParameters({
      ..._baseParams(surface),
      ...parameters,
    });
    _safe(() => _analytics.logEvent(name: safeName, parameters: sanitized));
  }

  @override
  void logLogin({required String method}) {
    _safe(
      () => _analytics.logLogin(
        loginMethod: method,
        parameters: sanitizeAnalyticsParameters(_baseParams('auth')),
      ),
    );
  }

  @override
  void logSignupStarted({required String role, required String method}) {
    logEvent(
      'signup_started',
      surface: 'auth',
      parameters: {'signup_role': role, 'method': method},
    );
  }

  @override
  void logSignUp({required String role, required String method}) {
    _safe(
      () => _analytics.logSignUp(
        signUpMethod: method,
        parameters: sanitizeAnalyticsParameters({
          ..._baseParams('auth'),
          'signup_role': role,
        }),
      ),
    );
  }

  @override
  void logSearch({
    required String searchTerm,
    String? surface,
    int? resultCount,
  }) {
    final term = searchTerm.trim();
    if (term.isEmpty) return;
    _safe(
      () => _analytics.logSearch(
        searchTerm: term.length > 100 ? term.substring(0, 100) : term,
        parameters: sanitizeAnalyticsParameters({
          ..._baseParams(surface),
          'result_count': resultCount,
        }),
      ),
    );
  }

  @override
  void logShare({
    required String contentType,
    required String itemId,
    required String method,
  }) {
    _safe(
      () => _analytics.logShare(
        contentType: contentType,
        itemId: itemId,
        method: method,
        parameters: sanitizeAnalyticsParameters(_baseParams(null)),
      ),
    );
  }

  @override
  void logViewItemList({
    required String listId,
    required String listName,
    required List<AnalyticsEventItem> items,
  }) {
    _safe(
      () => _analytics.logViewItemList(
        itemListId: listId,
        itemListName: listName,
        items: items.take(20).toList(),
        parameters: sanitizeAnalyticsParameters({
          ..._baseParams(null),
          'item_count': items.length,
        }),
      ),
    );
  }

  @override
  void logViewItem({
    required AnalyticsEventItem item,
    double? value,
    String currency = 'PKR',
  }) {
    _safe(
      () => _analytics.logViewItem(
        currency: currency,
        value: value,
        items: [item],
        parameters: sanitizeAnalyticsParameters(_baseParams('buyer')),
      ),
    );
  }

  @override
  void logAddToCart({
    required AnalyticsEventItem item,
    required double value,
    String currency = 'PKR',
  }) {
    _safe(
      () => _analytics.logAddToCart(
        currency: currency,
        value: value,
        items: [item],
        parameters: sanitizeAnalyticsParameters(_baseParams('buyer')),
      ),
    );
  }

  @override
  void logRemoveFromCart({
    required AnalyticsEventItem item,
    required double value,
    String currency = 'PKR',
  }) {
    _safe(
      () => _analytics.logRemoveFromCart(
        currency: currency,
        value: value,
        items: [item],
        parameters: sanitizeAnalyticsParameters(_baseParams('buyer')),
      ),
    );
  }

  @override
  void logViewCart({
    required List<AnalyticsEventItem> items,
    required double value,
    required int farmerGroupCount,
    String currency = 'PKR',
  }) {
    _safe(
      () => _analytics.logViewCart(
        currency: currency,
        value: value,
        items: items.take(20).toList(),
        parameters: sanitizeAnalyticsParameters({
          ..._baseParams('buyer'),
          'farmer_group_count': farmerGroupCount,
          'item_count': items.length,
        }),
      ),
    );
  }

  @override
  void logBeginCheckout({
    required List<AnalyticsEventItem> items,
    required double value,
    required int farmerGroupCount,
    String currency = 'PKR',
  }) {
    _safe(
      () => _analytics.logBeginCheckout(
        currency: currency,
        value: value,
        items: items.take(20).toList(),
        parameters: sanitizeAnalyticsParameters({
          ..._baseParams('buyer'),
          'farmer_group_count': farmerGroupCount,
          'item_count': items.length,
        }),
      ),
    );
  }

  @override
  void logAddShippingInfo({
    required double value,
    required double shipping,
    required int farmerGroupCount,
    String? city,
    String? province,
    String currency = 'PKR',
  }) {
    _safe(
      () => _analytics.logAddShippingInfo(
        currency: currency,
        value: value,
        parameters: sanitizeAnalyticsParameters({
          ..._baseParams('buyer'),
          'shipping': shipping,
          'farmer_group_count': farmerGroupCount,
          'shipping_city': city,
          'shipping_province': province,
        }),
      ),
    );
  }

  @override
  void logAddPaymentInfo({
    required String orderId,
    required String paymentType,
    required double value,
    String currency = 'PKR',
  }) {
    _safe(
      () => _analytics.logAddPaymentInfo(
        currency: currency,
        value: value,
        paymentType: paymentType,
        parameters: sanitizeAnalyticsParameters({
          ..._baseParams('buyer'),
          'order_id': orderId,
        }),
      ),
    );
  }

  @override
  bool logPurchaseOnce({
    required String orderId,
    required double value,
    double? shipping,
    String? paymentType,
    List<AnalyticsEventItem>? items,
    String currency = 'PKR',
  }) {
    if (orderId.isEmpty || !_purchasedOrderIds.add(orderId)) return false;
    _safe(
      () => _analytics.logPurchase(
        transactionId: orderId,
        currency: currency,
        value: value,
        shipping: shipping,
        items: items?.take(20).toList(),
        parameters: sanitizeAnalyticsParameters({
          ..._baseParams('buyer'),
          'order_id': orderId,
          'payment_type': paymentType,
        }),
      ),
    );
    return true;
  }
}
