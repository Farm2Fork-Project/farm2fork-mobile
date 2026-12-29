import 'navigation/order_auth_recovery.dart';
import 'navigation/product_slug.dart';
import 'package:farm2fork_mobile/core/analytics/analytics_providers.dart';
import 'package:farm2fork_mobile/core/analytics/analytics_route_observer.dart';
import 'package:farm2fork_mobile/features/traceability/presentation/screens/order_trace_screen.dart';
import 'package:farm2fork_mobile/features/orders/presentation/screens/order_detail_screen.dart';
import 'package:farm2fork_mobile/features/shipments/presentation/screens/earnings_screen.dart';
import 'package:flutter/material.dart';
import 'package:farm2fork_mobile/features/cart/presentation/providers/cart_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:farm2fork_mobile/app/navigation/app_nav_config.dart';
import 'package:farm2fork_mobile/core/localization/l10n_extension.dart';
import 'package:farm2fork_mobile/core/maps/location_picker_screen.dart';
import 'package:farm2fork_mobile/core/theme/app_colors.dart';
import 'package:farm2fork_mobile/core/theme/app_sizes.dart';
import 'package:farm2fork_mobile/core/theme/app_typography.dart';
import 'package:farm2fork_mobile/features/auth/data/models/auth_user.dart';
import 'package:farm2fork_mobile/features/auth/presentation/providers/auth_controller.dart';
import 'package:farm2fork_mobile/features/auth/presentation/screens/email_verification_screen.dart';
import 'package:farm2fork_mobile/features/auth/presentation/screens/guest_account_screen.dart';
import 'package:farm2fork_mobile/features/auth/presentation/screens/login_screen.dart';
import 'package:farm2fork_mobile/features/auth/presentation/screens/onboarding_flow_screen.dart';
import 'package:farm2fork_mobile/features/auth/presentation/widgets/auth_required_screen.dart';
import 'package:farm2fork_mobile/features/cart/presentation/screens/cart_screen.dart';
import 'package:farm2fork_mobile/features/cart/presentation/screens/checkout_screen.dart';
import 'package:farm2fork_mobile/features/feed/presentation/screens/feed_screen.dart';
import 'package:farm2fork_mobile/features/farm_location/presentation/farm_location_edit_screen.dart';
import 'package:farm2fork_mobile/features/finance/presentation/screens/loans_screen.dart';
import 'package:farm2fork_mobile/features/listings/presentation/screens/create_listing_screen.dart';
import 'package:farm2fork_mobile/features/listings/presentation/screens/edit_listing_screen.dart';
import 'package:farm2fork_mobile/features/listings/presentation/screens/listings_screen.dart';
import 'package:farm2fork_mobile/features/marketplace/presentation/screens/marketplace_screen.dart';
import 'package:farm2fork_mobile/features/marketplace/presentation/screens/product_detail_screen.dart';
import 'package:farm2fork_mobile/features/orders/presentation/screens/orders_screen.dart';
import 'package:farm2fork_mobile/features/payments/presentation/screens/payment_screen.dart';
import 'package:farm2fork_mobile/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:farm2fork_mobile/features/profile/presentation/screens/profile_screen.dart';
import 'package:farm2fork_mobile/features/profile/presentation/screens/notification_settings_screen.dart';
import 'package:farm2fork_mobile/features/profile/presentation/screens/language_display_screen.dart';
import 'package:farm2fork_mobile/features/profile/presentation/screens/contact_us_screen.dart';
import 'package:farm2fork_mobile/features/profile/presentation/screens/about_us_screen.dart';
import 'package:farm2fork_mobile/features/profile/presentation/screens/privacy_policy_screen.dart';
import 'package:farm2fork_mobile/features/profile/presentation/screens/terms_conditions_screen.dart';
import 'package:farm2fork_mobile/features/profile/presentation/screens/faq_screen.dart';
import 'package:farm2fork_mobile/features/shipments/presentation/screens/shipments_screen.dart';
import 'package:farm2fork_mobile/features/shipments/presentation/screens/deliveries_screen.dart';
import 'package:farm2fork_mobile/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:farm2fork_mobile/features/loans/presentation/screens/farmer_loans_screen.dart';
import 'package:farm2fork_mobile/features/loans/presentation/screens/loan_review_screen.dart';
import 'package:farm2fork_mobile/features/community/data/community.dart';
import 'package:farm2fork_mobile/features/rates/rates.dart';
import 'package:farm2fork_mobile/features/reviews/reviews.dart';
import 'package:farm2fork_mobile/features/community/presentation/screens/create_post_screen.dart';
import 'package:farm2fork_mobile/features/community/presentation/screens/post_detail_screen.dart';
import 'package:farm2fork_mobile/features/shipments/presentation/screens/shipment_tracking_screen.dart';
import 'package:farm2fork_mobile/features/traceability/presentation/screens/trace_scanner_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

final _routerRefreshProvider = Provider<Listenable>((ref) {
  final notifier = ValueNotifier<int>(0);
  ref.listen(authControllerProvider, (_, _) => notifier.value++);
  ref.onDispose(notifier.dispose);
  return notifier;
});

final goRouterProvider = Provider<GoRouter>((ref) {
  ref.listen(authControllerProvider, (_, next) {
    final auth = next.asData?.value;
    if (auth == null) return;
    Future.microtask(() {
      if (ref.mounted) {
        ref
            .read(cartControllerProvider.notifier)
            .bindUser(auth.isAuthenticated ? auth.user?.id : null);
      }
    });
  }, fireImmediately: true);
  final orderRecovery = OrderAuthRecovery();
  final analytics = ref.read(analyticsServiceProvider);
  String? lastDeepLink;
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppNavConfig.guestHomeRoute,
    refreshListenable: ref.watch(_routerRefreshProvider),
    observers: [AnalyticsRouteObserver(analytics)],
    redirect: (context, state) {
      if ((state.uri.scheme == 'https' ||
              state.uri.scheme == 'farm2fork' ||
              state.uri.queryParameters.containsKey('utm_source')) &&
          lastDeepLink != state.uri.toString()) {
        lastDeepLink = state.uri.toString();
        analytics.logDeepLinkOpen(uri: state.uri);
      }
      final authAsync = ref.read(authControllerProvider);
      final authState = authAsync.asData?.value;
      final status = authState?.status ?? AuthStatus.guest;

      orderRecovery.observe(
        state.uri,
        authenticated: status == AuthStatus.authenticated,
      );
      final isAuthRoute = state.matchedLocation.startsWith('/auth');
      final isGuestRoute = state.matchedLocation.startsWith('/guest');

      if (status == AuthStatus.loadingSession || authAsync.isLoading) {
        return null;
      }

      if (status == AuthStatus.authenticated) {
        if (state.matchedLocation.startsWith('/trace/') ||
            state.matchedLocation.startsWith('/orders/')) {
          return null;
        }
        if (isAuthRoute) {
          final next =
              OrderAuthRecovery.validate(state.uri.queryParameters['next']) ??
              orderRecovery.consume();
          if (next != null) {
            orderRecovery.consume();
            return next;
          }
        }
        if (authState?.role == AppUserRole.admin) {
          return AppNavConfig.guestHomeRoute;
        }
        if (isAuthRoute || isGuestRoute) {
          return AppNavConfig.homeRouteForRole(authState!.role!);
        }
        if (!AppNavConfig.canAccessRouteForRole(
          role: authState!.role!,
          location: state.matchedLocation,
        )) {
          return AppNavConfig.homeRouteForRole(authState.role!);
        }
        return null;
      }

      // guest / unauthenticated / sessionExpired → guest shell
      if (state.matchedLocation.startsWith('/orders/')) {
        return Uri(
          path: '/auth/login',
          queryParameters: {'next': state.uri.path},
        ).toString();
      }
      if (!AppNavConfig.isPublicRoute(state.matchedLocation)) {
        return AppNavConfig.guestHomeRoute;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/farmer/listings/edit/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            EditListingScreen(productId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/auth/login',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: '/auth/verify',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const EmailVerificationScreen(),
      ),
      GoRoute(
        path: '/auth/onboarding',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const OnboardingFlowScreen(),
      ),
      GoRoute(
        path: '/marketplace/products/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ProductDetailScreen(productId: id);
        },
      ),
      GoRoute(
        path: '/product/:slug',
        parentNavigatorKey: _rootNavigatorKey,
        redirect: (_, state) {
          final id = parseProductIdFromSlug(state.pathParameters['slug'] ?? '');
          return id == null ? AppNavConfig.guestHomeRoute : null;
        },
        builder: (context, state) {
          final id = parseProductIdFromSlug(state.pathParameters['slug'] ?? '')!;
          return ProductDetailScreen(productId: id);
        },
      ),
      GoRoute(
        path: '/trace/orders/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            OrderTraceScreen(orderId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/orders/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            OrderDetailScreen(orderId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/trace/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            TraceScannerScreen(initialProductId: state.pathParameters['id']),
      ),
      GoRoute(
        path: '/trace/products/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            TraceScannerScreen(initialProductId: state.pathParameters['id']),
      ),
      GoRoute(
        path: '/checkout',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            CheckoutScreen(farmerId: state.uri.queryParameters['farmerId']),
      ),
      GoRoute(
        path: '/payments',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) => PaymentScreen(
          orderIds: state.uri.queryParametersAll['orderId'] ?? const [],
          returnResult: state.uri.queryParameters['result'],
        ),
      ),
      GoRoute(
        path: '/transporter/earnings',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const EarningsScreen(),
      ),
      GoRoute(
        path: '/shipments/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            ShipmentTrackingScreen(shipmentId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppNavConfig.notificationsRoute,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const NotificationsScreen(),
      ),
      GoRoute(
        path: AppNavConfig.farmerLoansRoute,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const FarmerLoansScreen(),
      ),
      GoRoute(
        path: '/finance/loans/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            LoanReviewScreen(loanId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppNavConfig.buyerCommunityRoute,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const FeedScreen(),
      ),
      GoRoute(
        path: MandiRatesScreen.route,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const MandiRatesScreen(),
      ),
      GoRoute(
        path: MyFarmReviewsScreen.route,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, _) => MyFarmReviewsScreen(
          farmerId:
              ProviderScope.containerOf(
                context,
              ).read(authControllerProvider).asData?.value.user?.id ??
              '',
        ),
      ),
      GoRoute(
        path: AppNavConfig.newPostRoute,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) => CreatePostScreen(
          editing: state.extra is CommunityPost
              ? state.extra as CommunityPost
              : null,
        ),
      ),
      GoRoute(
        path: '/community/posts/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) =>
            PostDetailScreen(postId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: LocationPickerScreen.route,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, state) => LocationPickerScreen(
          args:
              state.extra as LocationPickerArgs? ??
              const LocationPickerArgs(purpose: LocationPickerPurpose.dropoff),
        ),
      ),
      GoRoute(
        path: '/settings/farm-location',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const FarmLocationEditScreen(),
      ),
      GoRoute(
        path: '/settings/profile',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const EditProfileScreen(),
      ),
      GoRoute(
        path: '/settings/notifications',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const NotificationSettingsScreen(),
      ),
      GoRoute(
        path: '/settings/language-display',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const LanguageDisplayScreen(),
      ),
      GoRoute(
        path: '/settings/contact-us',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const ContactUsScreen(),
      ),
      GoRoute(
        path: '/settings/about',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const AboutUsScreen(),
      ),
      GoRoute(
        path: '/settings/privacy',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const PrivacyPolicyScreen(),
      ),
      GoRoute(
        path: '/settings/terms',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const TermsConditionsScreen(),
      ),
      GoRoute(
        path: '/settings/faqs',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, _) => const FaqScreen(),
      ),
      _guestShell(),
      _roleShell(AppUserRole.buyer),
      _roleShell(AppUserRole.farmer),
      _roleShell(AppUserRole.transporter),
      _roleShell(AppUserRole.financialPartner),
    ],
  );
});

// ── Guest shell ──────────────────────────────────────────────────────────────

StatefulShellRoute _guestShell() {
  final navItems = AppNavConfig.forGuest();
  return StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) =>
        GuestTabShell(navigationShell: navigationShell),
    branches: [
      for (final item in navItems)
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: item.route,
              builder: (_, _) => _guestScreenFor(item.destination),
            ),
          ],
        ),
    ],
  );
}

Widget _guestScreenFor(AppNavDestination destination) {
  return switch (destination) {
    AppNavDestination.marketplace => const MarketplaceScreen(),
    AppNavDestination.trace => const TraceScannerScreen(),
    AppNavDestination.cart => const AuthRequiredScreen(),
    AppNavDestination.profile => const GuestAccountScreen(),
    _ => const SizedBox.shrink(),
  };
}

// ── Role shells ──────────────────────────────────────────────────────────────

StatefulShellRoute _roleShell(AppUserRole role) {
  final navItems = AppNavConfig.forRole(role);
  return StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) =>
        Farm2ForkTabShell(navigationShell: navigationShell, role: role),
    branches: [
      for (final item in navItems)
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: item.route,
              builder: (_, _) => _screenFor(item.destination),
            ),
          ],
        ),
    ],
  );
}

Widget _screenFor(AppNavDestination destination) {
  return switch (destination) {
    AppNavDestination.marketplace => const MarketplaceScreen(),
    AppNavDestination.listings => const ListingsScreen(),
    AppNavDestination.createListing => const CreateListingScreen(),
    AppNavDestination.trace => const TraceScannerScreen(),
    AppNavDestination.cart => const CartScreen(),
    AppNavDestination.orders => const OrdersScreen(),
    AppNavDestination.deliveries => const DeliveriesScreen(),
    AppNavDestination.shipments => const ShipmentsScreen(),
    AppNavDestination.loans => const LoansScreen(),
    AppNavDestination.feed => const FeedScreen(),
    AppNavDestination.profile => const ProfileScreen(),
  };
}

// ── Tab shell widgets ─────────────────────────────────────────────────────────

class GuestTabShell extends ConsumerStatefulWidget {
  const GuestTabShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<GuestTabShell> createState() => _GuestTabShellState();
}

class _GuestTabShellState extends ConsumerState<GuestTabShell> {
  @override
  void initState() {
    super.initState();
    ref.listenManual(authControllerProvider, (previous, next) {
      final status = next.asData?.value.status;
      if (status == AuthStatus.sessionExpired && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.sessionExpiredMessage),
            duration: AppDurations.standardMessage,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) => _buildTabView(
    context,
    navigationShell: widget.navigationShell,
    navItems: AppNavConfig.forGuest(),
  );
}

class Farm2ForkTabShell extends StatelessWidget {
  const Farm2ForkTabShell({
    super.key,
    required this.navigationShell,
    required this.role,
  });

  final StatefulNavigationShell navigationShell;
  final AppUserRole role;

  @override
  Widget build(BuildContext context) => _buildTabView(
    context,
    navigationShell: navigationShell,
    navItems: AppNavConfig.forRole(role),
  );
}

Widget _buildTabView(
  BuildContext context, {
  required StatefulNavigationShell navigationShell,
  required List<AppNavItem> navItems,
}) {
  return PersistentTabView.router(
    navigationShell: navigationShell,
    onTabChanged: (index) {
      if (index < 0 || index >= navItems.length) return;
      final item = navItems[index];
      ProviderScope.containerOf(context, listen: false)
          .read(analyticsServiceProvider)
          .logScreenView(
            screenName: item.route,
            screenClass: 'TabShell',
            routePath: item.route,
          );
    },
    tabs: [
      for (final item in navItems)
        PersistentRouterTabConfig(
          item: ItemConfig(
            icon: Icon(item.icon),
            title: item.labelBuilder(context),
            activeForegroundColor: AppColors.primaryGreenDark,
            inactiveForegroundColor: AppColors.textMuted,
            textStyle: AppTextStyles.label,
            iconSize: 24,
          ),
        ),
    ],
    navBarBuilder: (navBarConfig) => _AppNavBar(config: navBarConfig),
  );
}

/// Bottom tabs: the active tab is a pill with its label, the rest are icons.
/// Laid out with directional spacing so Urdu labels never touch the icon.
class _AppNavBar extends StatelessWidget {
  const _AppNavBar({required this.config});

  final NavBarConfig config;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppRadius.xl),
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withValues(alpha: 0.08),
          blurRadius: 18,
          offset: const Offset(0, -8),
        ),
      ],
    ),
    child: SafeArea(
      top: false,
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: Row(
            children: [
              for (final (index, item) in config.items.indexed)
                _AppNavItem(
                  item: item,
                  selected: index == config.selectedIndex,
                  onTap: () => config.onItemSelected(index),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _AppNavItem extends StatelessWidget {
  const _AppNavItem({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final ItemConfig item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? item.activeForegroundColor
        : item.inactiveForegroundColor;
    return Expanded(
      flex: selected ? 2 : 1,
      child: Semantics(
        button: true,
        selected: selected,
        label: item.title,
        excludeSemantics: true,
        child: InkResponse(
          onTap: onTap,
          radius: 40,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: EdgeInsets.symmetric(
                horizontal: selected ? AppSpacing.lg : AppSpacing.sm,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.primaryGreenSoft
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconTheme(
                    data: IconThemeData(color: color, size: item.iconSize),
                    child: item.icon,
                  ),
                  if (selected && item.title != null) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Text(
                        item.title!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.small.copyWith(
                          color: color,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
