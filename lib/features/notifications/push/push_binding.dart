import 'package:farm2fork_mobile/app/navigation/app_nav_config.dart';
import 'package:farm2fork_mobile/core/analytics/analytics_providers.dart';
import 'package:farm2fork_mobile/features/shipments/presentation/screens/earnings_screen.dart';
import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:farm2fork_mobile/features/auth/data/models/auth_user.dart';
import 'package:farm2fork_mobile/features/auth/presentation/providers/auth_controller.dart';
import 'package:farm2fork_mobile/features/notifications/data/notifications_repository.dart';
import 'package:farm2fork_mobile/features/notifications/presentation/notification_routes.dart';
import 'package:farm2fork_mobile/features/notifications/push/push_service.dart';
import 'package:farm2fork_mobile/features/notifications/push_controller.dart';
import 'package:farm2fork_mobile/features/shipments/presentation/providers/dispatch_controller.dart';

/// Connects FCM to the session: registers the device token for whoever is
/// signed in, refreshes badges and offers when a push arrives, and opens
/// the right screen when a notification is tapped.
class PushBinding extends ConsumerStatefulWidget {
  const PushBinding({super.key, required this.router, required this.child});

  final GoRouter router;
  final Widget child;

  @override
  ConsumerState<PushBinding> createState() => _PushBindingState();
}

class _PushBindingState extends ConsumerState<PushBinding> {
  PushData? _pendingTap;
  late final PushService _push;

  @override
  void initState() {
    super.initState();
    final push = _push = ref.read(pushServiceProvider);
    unawaited(
      push
          .start(onTap: _handleTap, onForegroundMessage: _handleForeground)
          .catchError((_) {}),
    );
    ref.listenManual(authControllerProvider, (previous, next) {
      final isIn = next.asData?.value.isAuthenticated ?? false;
      if (isIn && _pendingTap != null) {
        final tap = _pendingTap!;
        _pendingTap = null;
        _handleTap(tap);
      }
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _push.dispose();
    super.dispose();
  }

  void _handleForeground(PushData data) {
    if (!mounted) return;
    ref
      ..invalidate(unreadNotificationsProvider)
      ..invalidate(notificationsProvider);
    if (data['type'] == 'payout_recorded') {
      ref.invalidate(deliveryEarningsProvider);
    }
    if ([
      'delivery_offer',
      'delivery_update',
      'shipment_assigned',
    ].contains(data['type'])) {
      ref.invalidate(dispatchControllerProvider);
    }
  }

  void _handleTap(PushData data) {
    if (!mounted) return;
    final auth = ref.read(authControllerProvider).asData?.value;
    // A tap that launched the app arrives before the session is restored.
    if (auth == null || !auth.isAuthenticated || auth.role == null) {
      if (auth?.status != AuthStatus.guest) _pendingTap = data;
      return;
    }
    if (auth.role == AppUserRole.transporter) {
      ref.invalidate(dispatchControllerProvider);
    }
    if (data['type'] == 'payout_recorded') {
      ref.invalidate(deliveryEarningsProvider);
    }
    final notificationId = data['notificationId'];
    if (notificationId is String) {
      ref
          .read(notificationsRepositoryProvider)
          .markRead(notificationId)
          .then((_) => ref.invalidate(unreadNotificationsProvider))
          .catchError((_) {});
    }
    final route = routeForNotification(
      role: auth.role!,
      type: '${data['type']}',
      relatedEntityId: data['relatedEntityId'] as String?,
      relatedEntityModel: data['relatedEntityModel'] as String?,
    );
    ref.read(analyticsServiceProvider).logEvent(
      'push_notification_opened',
      parameters: {
        'notification_type': '${data['type']}',
        'related_model': data['relatedEntityModel'] as String?,
        'has_route': route != null,
      },
    );
    if (route == null) return;
    if (route.startsWith('/shipments/')) {
      widget.router.push(route);
    } else {
      widget.router.go(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(pushControllerProvider);
    return widget.child;
  }
}
