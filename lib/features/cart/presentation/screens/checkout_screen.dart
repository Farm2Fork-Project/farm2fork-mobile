import 'dart:convert';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:farm2fork_mobile/core/analytics/analytics_providers.dart';
import 'package:farm2fork_mobile/core/localization/l10n_extension.dart';
import 'package:farm2fork_mobile/core/theme/app_colors.dart';
import 'package:farm2fork_mobile/core/theme/app_sizes.dart';
import 'package:farm2fork_mobile/core/theme/app_typography.dart';
import 'package:farm2fork_mobile/core/utils/number_formatters.dart';
import 'package:farm2fork_mobile/core/widgets/app_button.dart';
import 'package:farm2fork_mobile/core/widgets/app_card.dart';
import 'package:farm2fork_mobile/core/widgets/app_text_field.dart';
import 'package:farm2fork_mobile/core/widgets/section_header.dart';
import 'package:farm2fork_mobile/features/cart/data/models/cart_item.dart';
import 'package:farm2fork_mobile/features/cart/data/models/farmer_cart_group.dart';
import 'package:farm2fork_mobile/features/cart/presentation/providers/cart_controller.dart';
import 'package:farm2fork_mobile/features/cart/presentation/providers/checkout_controller.dart';
import 'package:farm2fork_mobile/core/location/geo_point.dart';
import 'package:farm2fork_mobile/core/maps/location_picker_screen.dart';
import 'package:farm2fork_mobile/core/maps/location_pin_field.dart';
import 'package:farm2fork_mobile/features/farm_location/data/farm_location.dart';
import 'package:farm2fork_mobile/features/farm_location/presentation/city_picker.dart';
import 'package:farm2fork_mobile/features/orders/data/models/order.dart';
import 'package:farm2fork_mobile/features/orders/data/repositories/orders_repository_provider.dart';

/// Buyer checkout: enter a shipping address and pin the drop-off on the map,
/// review the per-farmer summary with its server-quoted delivery fee, and
/// place one order per farmer group (One-Order-One-Farmer §6.1).
class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key, this.farmerId});

  /// When set, only this farmer's group is checked out (per-group checkout from
  /// the cart). When null, every farmer group is placed as a separate order.
  final String? farmerId;

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _street = TextEditingController();
  String _city = '';
  final _zip = TextEditingController();
  PakistanProvince? _province;
  GeoPoint? _dropoff;

  /// Server quote per farmer group, refreshed whenever the pin changes.
  final Map<String, AsyncValue<OrderQuote>> _quotes = {};
  int _quoteGeneration = 0;
  String? _quotedKey;
  bool _checkoutTracked = false;

  /// What a quote depends on: the pin and the cart. The written address does
  /// not change the price.
  String _key(List<FarmerCartGroup> groups) => jsonEncode([
    _dropoff?.lat,
    _dropoff?.lng,
    for (final group in groups)
      [
        group.farmerId,
        for (final item in group.items) [item.product.id, item.quantity],
      ],
  ]);
  @override
  void initState() {
    super.initState();
    for (final controller in [_street, _zip]) {
      controller.addListener(() {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _street.dispose();
    _zip.dispose();
    super.dispose();
  }

  /// Reports the start of checkout once, when the screen first shows items.
  void _trackCheckoutOpened(List<FarmerCartGroup> groups) {
    if (_checkoutTracked || groups.isEmpty) return;
    _checkoutTracked = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(analyticsServiceProvider).logBeginCheckout(
        farmerGroupCount: groups.length,
        value: groups.fold(0.0, (sum, group) => sum + group.grandTotal),
        items: [
          for (final group in groups)
            for (final item in group.items)
              AnalyticsEventItem(
                itemId: item.product.id,
                itemName: item.product.name,
                itemCategory: item.product.category.name,
                itemVariant: 'grade_${item.product.qualityGrade.name}',
                itemBrand: item.product.farmer.farmName,
                price: item.product.price,
                quantity: item.quantity,
              ),
        ],
      );
    });
  }

  OrderAddress _address() => OrderAddress(
    street: _street.text.trim(),
    city: _city.trim(),
    province: _province?.wire ?? '',
    zip: _zip.text.trim().isEmpty ? null : _zip.text.trim(),
    lat: _dropoff?.lat,
    lng: _dropoff?.lng,
  );

  Future<void> _refreshQuotes(List<FarmerCartGroup> groups) async {
    if (_dropoff == null) return;
    final generation = ++_quoteGeneration;
    final key = _key(groups);
    final repo = ref.read(ordersRepositoryProvider);
    // The server insists on address text, which may not be typed yet.
    final dropoffOnly = OrderAddress(
      street: '-',
      city: '-',
      province: '-',
      lat: _dropoff?.lat,
      lng: _dropoff?.lng,
    );
    setState(() {
      _quotedKey = key;
      for (final group in groups) {
        _quotes[group.farmerId] = const AsyncLoading();
      }
    });
    await Future.wait(
      groups.map((group) async {
        final result = await AsyncValue.guard(
          () => repo.quoteOrder(
            items: [
              for (final item in group.items)
                (productId: item.product.id, quantity: item.quantity),
            ],
            shippingAddress: dropoffOnly,
          ),
        );
        // A newer pin superseded this request.
        if (!mounted || generation != _quoteGeneration) return;
        setState(() => _quotes[group.farmerId] = result);
      }),
    );
    if (!mounted || generation != _quoteGeneration) return;
    final quotes = [
      for (final group in groups) ?_quotes[group.farmerId]?.asData?.value,
    ];
    if (quotes.isEmpty || quotes.length != groups.length) return;
    final address = _address();
    ref.read(analyticsServiceProvider).logAddShippingInfo(
      value: quotes.fold(0.0, (sum, quote) => sum + quote.grandTotal),
      shipping: quotes.fold(0.0, (sum, quote) => sum + quote.deliveryFee),
      farmerGroupCount: groups.length,
      city: address.city,
      province: address.province,
    );
  }

  Future<void> _submit() async {
    if (ref.read(checkoutControllerProvider).isLoading ||
        !(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final groups = ref
        .read(farmerCartGroupsProvider)
        .where((g) => widget.farmerId == null || g.farmerId == widget.farmerId)
        .toList();
    if (_quotedKey != _key(groups) ||
        groups.any((g) => _quotes[g.farmerId]?.hasValue != true)) {
      await _refreshQuotes(groups);
      return;
    }
    final address = _address();

    final result = await ref
        .read(checkoutControllerProvider.notifier)
        .submit(address, farmerId: widget.farmerId);

    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);

    if (result.placed.isNotEmpty) {
      messenger.showSnackBar(
        _snack(
          result.isFullSuccess
              ? context.l10n.ordersPlacedCount(result.placedCount)
              : context.l10n.orderPlacementFailed,
          result.isFullSuccess ? AppColors.success : AppColors.errorRed,
        ),
      );
      final location = Uri(
        path: '/payments',
        queryParameters: {
          'orderId': result.placed.map((order) => order.id).toList(),
        },
      ).toString();
      context.go(location);
    } else {
      messenger.showSnackBar(
        _snack(context.l10n.orderPlacementFailed, AppColors.errorRed),
      );
    }
  }

  SnackBar _snack(String message, Color color) => SnackBar(
    content: Text(
      message,
      style: AppTextStyles.small.copyWith(color: AppColors.white),
    ),
    backgroundColor: color,
    duration: AppDurations.standardMessage,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final allGroups = ref.watch(farmerCartGroupsProvider);
    final groups = widget.farmerId == null
        ? allGroups
        : allGroups.where((g) => g.farmerId == widget.farmerId).toList();
    _trackCheckoutOpened(groups);
    final current = _quotedKey == _key(groups);
    final quoted =
        current &&
        groups.every((group) => _quotes[group.farmerId]?.hasValue == true);
    final isSubmitting = ref.watch(checkoutControllerProvider).isLoading;
    final locale = Localizations.localeOf(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: Text(context.l10n.checkoutTitle, style: AppTextStyles.h3),
      ),
      body: groups.isEmpty
          ? Center(
              child: Text(
                context.l10n.cartEmpty,
                style: AppTextStyles.body.copyWith(color: AppColors.textMuted),
              ),
            )
          : SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(AppSpacing.pagePadding),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SectionHeader(title: context.l10n.shippingAddress),
                            const SizedBox(height: AppSpacing.sm),
                            _AddressForm(
                              street: _street,
                              city: _city,
                              province: _province,
                              onCityChanged: (choice) => setState(() {
                                _city = choice.city;
                                _province = choice.province;
                              }),
                              zip: _zip,
                              enabled: !isSubmitting,
                              pinField: AbsorbPointer(
                                absorbing: isSubmitting,
                                child: LocationPinField(
                                  purpose: LocationPickerPurpose.dropoff,
                                  initialValue: _dropoff,
                                  city: _city,
                                  province: _province?.wire,
                                  onChanged: (pin) {
                                    setState(() => _dropoff = pin);
                                    _refreshQuotes(groups);
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xl),
                            SectionHeader(title: context.l10n.orderSummary),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              context.l10n.separateOrdersNote,
                              style: AppTextStyles.small.copyWith(
                                color: AppColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            for (final group in groups) ...[
                              _OrderGroupCard(
                                group: group,
                                locale: locale,
                                quote: current ? _quotes[group.farmerId] : null,
                                pinned: _dropoff != null,
                              ),
                              const SizedBox(height: AppSpacing.md),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  _SubmitBar(
                    groupCount: groups.length,
                    quoted: quoted,
                    isSubmitting: isSubmitting,
                    onSubmit: _submit,
                  ),
                ],
              ),
            ),
    );
  }
}

class _AddressForm extends StatelessWidget {
  const _AddressForm({
    required this.street,
    required this.city,
    required this.province,
    required this.onCityChanged,
    required this.zip,
    required this.enabled,
    required this.pinField,
  });

  final TextEditingController street;
  final String city;
  final PakistanProvince? province;
  final ValueChanged<CityChoice> onCityChanged;
  final TextEditingController zip;
  final bool enabled;

  /// The map-pin field, shown right after the city so the map opens there.
  final Widget pinField;

  @override
  Widget build(BuildContext context) {
    String? required(String? v) =>
        (v == null || v.trim().isEmpty) ? context.l10n.fieldRequired : null;

    return Column(
      children: [
        CityPickerField(
          city: city,
          province: province,
          enabled: enabled,
          onChanged: onCityChanged,
        ),
        const SizedBox(height: AppSpacing.md),
        pinField,
        const SizedBox(height: AppSpacing.md),
        AppTextField(
          controller: street,
          label: context.l10n.streetAddress,
          validator: required,
          enabled: enabled,
        ),
        const SizedBox(height: AppSpacing.md),
        AppTextField(
          controller: zip,
          label: context.l10n.zipCode,
          keyboardType: TextInputType.number,
          enabled: enabled,
          // Optional — no validator.
        ),
      ],
    );
  }
}

class _OrderGroupCard extends StatelessWidget {
  const _OrderGroupCard({
    required this.group,
    required this.locale,
    required this.quote,
    required this.pinned,
  });

  final FarmerCartGroup group;
  final Locale locale;

  /// Null until a quote is requested for this pin and cart.
  final AsyncValue<OrderQuote>? quote;
  final bool pinned;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.orderForFarmer(group.farmerName),
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final item in group.items)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item.product.name}  ×${item.quantity}',
                      style: AppTextStyles.small,
                    ),
                  ),
                  Text(
                    context.l10n.currencyAmount(
                      formatCurrencyAmount(item.subtotal, locale),
                    ),
                    style: AppTextStyles.small,
                  ),
                ],
              ),
            ),
          const Divider(height: AppSpacing.lg, color: AppColors.surfaceMedium),
          _Row(
            label: context.l10n.subtotal,
            value: context.l10n.currencyAmount(
              formatCurrencyAmount(
                quote?.value?.totalAmount ?? group.itemsSubtotal,
                locale,
              ),
            ),
          ),
          _Row(
            label: context.l10n.platformFeeWithPercent(
              (quote?.value?.platformFeePercent ?? group.platformFeePercent)
                  .toStringAsFixed(1),
            ),
            value: context.l10n.currencyAmount(
              formatCurrencyAmount(
                quote?.value?.platformFeeAmount ?? group.platformFee,
                locale,
              ),
            ),
          ),
          ..._deliveryRows(context),
          const SizedBox(height: AppSpacing.xs),
          _Row(
            label: context.l10n.grandTotal,
            value: context.l10n.currencyAmount(
              formatCurrencyAmount(
                quote?.asData?.value.grandTotal ?? group.grandTotal,
                locale,
              ),
            ),
            emphasize: true,
          ),
        ],
      ),
    );
  }
}

extension on _OrderGroupCard {
  List<Widget> _deliveryRows(BuildContext context) {
    final note = AppTextStyles.small.copyWith(color: AppColors.textMuted);
    final q = quote;
    if (q == null) {
      return [if (!pinned) Text(context.l10n.deliveryFeePinFirst, style: note)];
    }
    return q.when(
      loading: () => [Text(context.l10n.deliveryFeeCalculating, style: note)],
      error: (_, _) => [
        Text(
          context.l10n.deliveryFeeUnavailable,
          style: AppTextStyles.small.copyWith(color: AppColors.errorRed),
        ),
      ],
      data: (value) => [
        _Row(
          label: context.l10n.deliveryFeeWithDistance(
            value.deliveryDistanceKm.toStringAsFixed(1),
          ),
          value: context.l10n.currencyAmount(
            formatCurrencyAmount(value.deliveryFee, locale),
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final style = emphasize
        ? AppTextStyles.body.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.primaryGreen,
          )
        : AppTextStyles.small.copyWith(color: AppColors.textMuted);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs / 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: style)),
          const SizedBox(width: AppSpacing.sm),
          Text(value, style: style),
        ],
      ),
    );
  }
}

class _SubmitBar extends StatelessWidget {
  const _SubmitBar({
    required this.groupCount,
    required this.quoted,
    required this.isSubmitting,
    required this.onSubmit,
  });

  final int groupCount;
  final bool quoted;
  final bool isSubmitting;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.pagePadding),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.surfaceMedium)),
      ),
      child: isSubmitting
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.sm),
                child: CircularProgressIndicator(color: AppColors.primaryGreen),
              ),
            )
          : AppButton(
              label: quoted
                  ? context.l10n.placeOrderCount(groupCount)
                  : context.l10n.getDeliveryQuote,
              icon: Icons.lock_outline_rounded,
              expand: true,
              onPressed: onSubmit,
            ),
    );
  }
}
