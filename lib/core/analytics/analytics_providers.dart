import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:farm2fork_mobile/core/analytics/analytics_service.dart';
import 'package:farm2fork_mobile/core/localization/locale_controller.dart';
import 'package:farm2fork_mobile/features/auth/data/models/auth_user.dart';
import 'package:farm2fork_mobile/features/auth/presentation/providers/auth_controller.dart';

/// Shared analytics instance. Falls back to [NoopAnalyticsService] whenever
/// Firebase is not initialized (such as in widget/unit tests).
final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  if (Firebase.apps.isEmpty) {
    return const NoopAnalyticsService();
  }
  return FirebaseAnalyticsService(FirebaseAnalytics.instance);
});

/// Keeps GA4 user identity, role, platform, and locale synchronized with the
/// active session and language preference.
final analyticsBindingProvider = Provider<void>((ref) {
  final analytics = ref.watch(analyticsServiceProvider);

  void syncIdentity() {
    final auth = ref.read(authControllerProvider).asData?.value;
    final locale = ref.read(localeControllerProvider).value?.languageCode ?? 'en';
    final isAuthenticated = auth?.isAuthenticated ?? false;
    final userId = isAuthenticated ? auth?.user?.id : null;
    final role = isAuthenticated && auth?.role != null
        ? AuthUser.roleToBackend(auth!.role!)
        : 'guest';
    analytics.setUserIdentity(userId: userId, role: role, locale: locale);
  }

  ref.listen(authControllerProvider, (_, _) => syncIdentity());
  ref.listen(localeControllerProvider, (_, _) => syncIdentity());
  syncIdentity();
});
