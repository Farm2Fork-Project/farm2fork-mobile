import 'package:go_router/go_router.dart';
import 'package:farm2fork_mobile/core/error/api_exception.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:farm2fork_mobile/core/network/network_providers.dart';
import 'package:farm2fork_mobile/core/localization/l10n_extension.dart';
import 'package:farm2fork_mobile/features/auth/presentation/providers/auth_controller.dart';
import 'package:farm2fork_mobile/core/theme/app_sizes.dart';
import 'package:farm2fork_mobile/core/widgets/app_card.dart';
import 'package:farm2fork_mobile/app/navigation/app_nav_config.dart';
import 'package:farm2fork_mobile/features/payments/data/models/payment.dart';
import 'package:farm2fork_mobile/features/payments/data/repositories/payments_repository_provider.dart';
import 'package:farm2fork_mobile/features/shipments/data/models/shipment.dart';
import 'package:farm2fork_mobile/features/shipments/data/repositories/shipments_repository_provider.dart';
import 'package:farm2fork_mobile/features/traceability/data/models/journey.dart';
import 'package:farm2fork_mobile/features/traceability/presentation/widgets/journey_card.dart';
import '../../data/models/order.dart';
import '../../data/repositories/api_orders_repository.dart';
import '../../data/services/orders_api_service.dart';
import 'orders_screen.dart';

final orderDetailProvider = FutureProvider.autoDispose.family<Order, String>((
  ref,
  id,
) async {
  ref.watch(
    authControllerProvider.select((auth) {
      final state = auth.asData?.value;
      return state?.isAuthenticated == true ? state!.user?.id : null;
    }),
  );
  final dio = ref.watch(dioProvider);
  final cancel = CancelToken();
  ref.onDispose(() => cancel.cancel());
  final response = await dio.get<Map<String, dynamic>>(
    '/orders/${Uri.encodeComponent(id)}',
    cancelToken: cancel,
  );
  return ApiOrdersRepository(
    OrdersApiService(dio),
  ).orderFromDto(response.data!);
});

/// The order's journey, from its payment and delivery records. Only the buyer
/// may read payments, and a failed lookup never hides the order: the journey is
/// then drawn from what did load, and marked incomplete.
final orderJourneyProvider = FutureProvider.autoDispose
    .family<({Journey journey, bool incomplete}), String>((ref, id) async {
      final role = ref.watch(
        authControllerProvider.select((auth) => auth.asData?.value.role),
      );
      final order = await ref.watch(orderDetailProvider(id).future);
      var incomplete = false;
      Future<T?> attempt<T>(Future<T?> Function() load) async {
        try {
          return await load();
        } catch (_) {
          incomplete = true;
          return null;
        }
      }

      final (payment, shipment) = await (
        attempt<Payment>(
          () async => role == AppUserRole.buyer
              ? ref.read(paymentsRepositoryProvider).findForOrder(order.id)
              : null,
        ),
        attempt<Shipment>(
          () async => order.shipmentId == null
              ? null
              : ref
                    .read(shipmentsRepositoryProvider)
                    .getById(order.shipmentId!),
        ),
      ).wait;
      return (
        journey: Journey.fromOrder(order, payment: payment, shipment: shipment),
        incomplete: incomplete,
      );
    });

class OrderDetailScreen extends ConsumerWidget {
  const OrderDetailScreen({super.key, required this.orderId});
  final String orderId;
  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.navOrders)),
    body: ref
        .watch(orderDetailProvider(orderId))
        .when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.l10n.traceLoadFailed),
                if ((error is ApiException && error.isUnauthorized) ||
                    (error is DioException &&
                        error.response?.statusCode == 401))
                  TextButton(
                    onPressed: () async {
                      final router = GoRouter.of(context);
                      final cleanup = ref
                          .read(authControllerProvider.notifier)
                          .expireSession();
                      router.go(
                        Uri(
                          path: '/auth/login',
                          queryParameters: {'next': '/orders/$orderId'},
                        ).toString(),
                      );
                      await cleanup;
                    },
                    child: Text(context.l10n.login),
                  ),
                TextButton(
                  onPressed: () => ref.invalidate(orderDetailProvider(orderId)),
                  child: Text(context.l10n.retry),
                ),
              ],
            ),
          ),
          data: (order) => SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                switch (ref.watch(orderJourneyProvider(orderId)).value) {
                  final details? => JourneyCard(
                    key: ValueKey(orderId),
                    journey: details.journey,
                    kind: JourneyKind.order,
                    note: details.incomplete
                        ? context.l10n.journeyDetailsMissing
                        : null,
                  ),
                  // Holds the card's place while its records load.
                  null => const AppCard(
                    child: SizedBox(
                      height: 320,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  ),
                },
                const SizedBox(height: AppSpacing.lg),
                OrderCard(
                  order: order,
                  role: ref.watch(authControllerProvider).asData?.value.role,
                ),
              ],
            ),
          ),
        ),
  );
}
