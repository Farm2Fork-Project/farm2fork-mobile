import 'package:flutter/material.dart';
import 'package:farm2fork_mobile/features/traceability/presentation/widgets/order_qr_sheet.dart';
import 'package:farm2fork_mobile/core/widgets/app_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:farm2fork_mobile/app/navigation/app_nav_config.dart';
import 'package:farm2fork_mobile/core/localization/l10n_extension.dart';
import 'package:farm2fork_mobile/core/theme/app_colors.dart';
import 'package:farm2fork_mobile/core/theme/app_sizes.dart';
import 'package:farm2fork_mobile/core/theme/app_typography.dart';
import 'package:farm2fork_mobile/core/widgets/app_tab.dart';
import 'package:farm2fork_mobile/core/widgets/app_badge.dart';
import 'package:farm2fork_mobile/core/widgets/app_card.dart';
import 'package:farm2fork_mobile/core/widgets/app_state_placeholder.dart';
import 'package:farm2fork_mobile/core/utils/bidi_utils.dart';
import 'package:farm2fork_mobile/core/utils/number_formatters.dart';
import 'package:farm2fork_mobile/features/auth/presentation/providers/auth_controller.dart';
import 'package:farm2fork_mobile/features/orders/data/models/order.dart';
import 'package:farm2fork_mobile/features/reviews/reviews.dart';
import 'package:farm2fork_mobile/features/orders/presentation/providers/orders_controller.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(ordersControllerProvider);
    final userRole = ref.watch(authControllerProvider).asData?.value.user?.role;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.backgroundLight,
        appBar: AppBar(
          title: Text(context.l10n.orders, style: AppTextStyles.h2),
          elevation: 0,
          backgroundColor: AppColors.backgroundLight,
          centerTitle: true,
          actions: [
            IconButton(
              tooltip: context.l10n.retry,
              icon: const Icon(Icons.refresh),
              onPressed: ordersAsync.isLoading
                  ? null
                  : () => ref
                        .read(ordersControllerProvider.notifier)
                        .fetchOrders(),
            ),
          ],
          bottom: TabBar(
            indicatorColor: AppColors.primaryGreen,
            labelColor: AppColors.primaryGreen,
            unselectedLabelColor: AppColors.textMuted,
            labelStyle: AppTextStyles.body.copyWith(
              fontWeight: FontWeight.w700,
            ),
            unselectedLabelStyle: AppTextStyles.body,
            tabs: [
              appTab(context, context.l10n.ordersTabActive, AppTextStyles.body),
              appTab(
                context,
                context.l10n.ordersTabCompleted,
                AppTextStyles.body,
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: ordersAsync.when(
            data: (orders) {
              if (orders.isEmpty) {
                return AppEmptyState(
                  message: context.l10n.noDataFound,
                  icon: Icons.receipt_long_rounded,
                );
              }

              final activeOrders = orders
                  .where(
                    (o) =>
                        o.status == OrderStatus.pending ||
                        o.status == OrderStatus.paid ||
                        o.status == OrderStatus.processing ||
                        o.status == OrderStatus.shipped,
                  )
                  .toList();

              final completedOrders = orders
                  .where(
                    (o) =>
                        o.status == OrderStatus.delivered ||
                        o.status == OrderStatus.cancelled,
                  )
                  .toList();

              return TabBarView(
                children: [
                  _OrdersList(orders: activeOrders, role: userRole),
                  _OrdersList(orders: completedOrders, role: userRole),
                ],
              );
            },
            loading: () => const Center(
              child: CircularProgressIndicator(color: AppColors.primaryGreen),
            ),
            error: (error, stack) => AppErrorState(
              icon: Icons.error_outline_rounded,
              onRetry: () =>
                  ref.read(ordersControllerProvider.notifier).fetchOrders(),
            ),
          ),
        ),
      ),
    );
  }
}

class _OrdersList extends StatelessWidget {
  const _OrdersList({required this.orders, required this.role});
  final List<Order> orders;
  final dynamic role; // AppUserRole

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Text(
            context.l10n.noDataFound,
            style: AppTextStyles.body.copyWith(color: AppColors.textMuted),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.pagePadding),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: OrderCard(order: order, role: role),
        );
      },
    );
  }
}

class OrderCard extends ConsumerStatefulWidget {
  const OrderCard({super.key, required this.order, required this.role});
  final Order order;
  final dynamic role; // AppUserRole

  @override
  ConsumerState<OrderCard> createState() => OrderCardState();
}

class OrderCardState extends ConsumerState<OrderCard> {
  Order get order => widget.order;
  dynamic get role => widget.role;
  bool _cancelling = false;
  Future<void> _cancel() async {
    if (_cancelling) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.cancelUnpaidOrder),
        content: Text(ctx.l10n.cancelUnpaidOrderConfirm),
        actions: [
          TextButton(
            onPressed: () => ctx.pop(false),
            child: Text(ctx.l10n.back),
          ),
          TextButton(
            onPressed: () => ctx.pop(true),
            child: Text(ctx.l10n.cancelUnpaidOrder),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _cancelling = true);
    final ok = await ref
        .read(ordersControllerProvider.notifier)
        .updateStatus(order.id, OrderStatus.cancelled);
    if (!mounted) return;
    setState(() => _cancelling = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? context.l10n.orderStatusCancelled
              : context.l10n.orderCancelFailed,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (order.status) {
      OrderStatus.pending => AppColors.accentYellow,
      OrderStatus.paid || OrderStatus.processing => AppColors.secondaryBlue,
      OrderStatus.shipped => AppColors.primaryGreen,
      OrderStatus.delivered => AppColors.success,
      OrderStatus.cancelled => AppColors.errorRed,
    };

    final statusText = switch (order.status) {
      OrderStatus.pending => context.l10n.orderStatusPending,
      OrderStatus.paid => context.l10n.orderStatusPaid,
      OrderStatus.processing => context.l10n.orderStatusProcessing,
      OrderStatus.shipped => context.l10n.orderStatusShipped,
      OrderStatus.delivered => context.l10n.orderStatusDelivered,
      OrderStatus.cancelled => context.l10n.orderStatusCancelled,
    };

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: ID and Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.orderNumber(
                        isolateLtr(
                          order.id.length > 8
                              ? order.id
                                    .substring(order.id.length - 6)
                                    .toUpperCase()
                              : order.id,
                        ),
                      ),
                      style: AppTextStyles.h3.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryGreenDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatShortDate(
                        order.createdAt,
                        Localizations.localeOf(context),
                      ),
                      style: AppTextStyles.small.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              AppBadge(
                label: statusText,
                backgroundColor: statusColor.withValues(alpha: 0.12),
                foregroundColor: statusColor,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const Divider(color: AppColors.surfaceMedium, height: 1),
          const SizedBox(height: AppSpacing.md),

          // Items listing
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: order.items.length,
            itemBuilder: (context, idx) {
              final item = order.items[idx];
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: AppTextStyles.body,
                          children: [
                            TextSpan(
                              text: item.productName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text:
                                  '  × ${formatCompactNumber(item.quantity, Localizations.localeOf(context))} ${switch (item.unit) {
                                    'kg' => context.l10n.unitKg,
                                    'ton' => context.l10n.unitTon,
                                    'dozen' => context.l10n.unitDozen,
                                    'piece' => context.l10n.unitPiece,
                                    'litre' => context.l10n.unitLitre,
                                    _ => item.unit,
                                  }}',
                              style: TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      context.l10n.currencyAmount(
                        formatCurrencyAmount(
                          item.subtotal,
                          Localizations.localeOf(context),
                        ),
                      ),
                      style: AppTextStyles.body.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          const Divider(color: AppColors.surfaceMedium, height: 1),
          const SizedBox(height: AppSpacing.md),

          // Flexible labels and amounts tolerate Urdu and larger text sizes.
          _OrderAmountRow(
            label: context.l10n.subtotal,
            amount: context.l10n.currencyAmount(
              formatCurrencyAmount(
                order.totalAmount,
                Localizations.localeOf(context),
              ),
            ),
          ),
          const SizedBox(height: 6),
          _OrderAmountRow(
            label: context.l10n.platformFeeWithPercent(
              order.platformFeePercent.toStringAsFixed(0),
            ),
            amount: context.l10n.currencyAmount(
              formatCurrencyAmount(
                order.platformFeeAmount,
                Localizations.localeOf(context),
              ),
            ),
          ),
          if (order.deliveryFee > 0) ...[
            const SizedBox(height: 6),
            _OrderAmountRow(
              label: context.l10n.deliveryFee,
              amount: context.l10n.currencyAmount(
                formatCurrencyAmount(
                  order.deliveryFee,
                  Localizations.localeOf(context),
                ),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          _OrderAmountRow(
            label: context.l10n.grandTotal,
            amount: context.l10n.currencyAmount(
              formatCurrencyAmount(
                order.grandTotal,
                Localizations.localeOf(context),
              ),
            ),
            total: true,
          ),

          if (order.canViewQr) ...[
            const SizedBox(height: AppSpacing.md),
            OutlinedButton.icon(
              onPressed: () => showOrderQr(context, order.id),
              icon: const Icon(Icons.qr_code_2_rounded),
              label: Text(context.l10n.orderQrTitle),
            ),
          ],
          // Role-specific fields
          const SizedBox(height: AppSpacing.md),
          const Divider(color: AppColors.surfaceMedium, height: 1),
          const SizedBox(height: AppSpacing.md),
          _buildRoleSpecificDetails(context),
          if (role == AppUserRole.buyer &&
              order.status == OrderStatus.delivered)
            OrderReviewAction(orderId: order.id),
          if (role == AppUserRole.buyer &&
              order.status == OrderStatus.pending) ...[
            const SizedBox(height: AppSpacing.md),
            OutlinedButton(
              onPressed: _cancelling
                  ? null
                  : () => context.push(
                      Uri(
                        path: '/payments',
                        queryParameters: {'orderId': order.id},
                      ).toString(),
                    ),
              child: Text(context.l10n.continueSafepay),
            ),
          ],
          if (role == AppUserRole.buyer && order.canCancel) ...[
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: context.l10n.cancelUnpaidOrder,
              variant: AppButtonVariant.quiet,
              isLoading: _cancelling,
              onPressed: _cancel,
            ),
          ],
          if ((role == AppUserRole.buyer || role == AppUserRole.farmer) &&
              order.shipmentId != null) ...[
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => context.push('/shipments/${order.shipmentId}'),
                child: Text(context.l10n.trackDelivery),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRoleSpecificDetails(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.location_on_rounded,
              size: 16,
              color: AppColors.primaryGreen,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.location,
                    style: AppTextStyles.label.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${order.shippingAddress.street}, ${order.shippingAddress.city}, ${order.shippingAddress.province}',
                    style: AppTextStyles.small,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _OrderAmountRow extends StatelessWidget {
  const _OrderAmountRow({
    required this.label,
    required this.amount,
    this.total = false,
  });
  final String label;
  final String amount;
  final bool total;
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Text(
          label,
          style: (total ? AppTextStyles.body : AppTextStyles.small).copyWith(
            color: total ? AppColors.textDark : AppColors.textMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      const SizedBox(width: AppSpacing.sm),
      Flexible(
        child: Text(
          amount,
          textAlign: TextAlign.end,
          style: (total ? AppTextStyles.h2 : AppTextStyles.small).copyWith(
            color: total ? AppColors.primaryGreenDark : AppColors.textDark,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ],
  );
}
