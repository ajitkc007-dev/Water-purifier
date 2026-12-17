import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/onboarding_page.dart';
import '../../features/auth/presentation/pages/pending_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/catalog/presentation/pages/home_page.dart';
import '../../features/catalog/presentation/pages/product_detail_page.dart';
import '../../features/catalog/presentation/pages/shop_page.dart';
import '../../features/checkout/presentation/pages/checkout_page.dart';
import '../../features/checkout/presentation/pages/map_picker_page.dart';
import '../../features/checkout/presentation/pages/order_success_page.dart';
import '../../features/checkout/presentation/pages/payment_page.dart';
import '../../features/dealer/presentation/pages/bulk_order_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/orders/presentation/pages/order_detail_page.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/profile/presentation/pages/referral_page.dart';
import '../../features/service/presentation/pages/book_service_page.dart';
import '../../features/service/presentation/pages/services_page.dart';
import 'go_refresh_stream.dart';
import 'main_shell.dart';

GoRouter createAppRouter(AuthBloc auth) => GoRouter(
  initialLocation: '/splash',
  refreshListenable: GoRefreshStream(auth.stream),
  redirect: (_, state) {
    final s = auth.state;
    final path = state.matchedLocation;
    const public = {'/onboarding', '/login', '/register'};
    switch (s.status) {
      case AuthStatus.unknown:
        return path == '/splash' ? null : '/splash';
      case AuthStatus.unauthenticated:
        if (path == '/splash') return '/onboarding';
        return public.contains(path) ? null : '/login';
      case AuthStatus.authenticated:
        if (s.user!.isPendingDealer) return path == '/pending' ? null : '/pending';
        if (public.contains(path) || path == '/splash' || path == '/pending') return '/home';
        if (path == '/bulk-order' && !s.isDealer) return '/home';
        return null;
    }
  },
  routes: [
    GoRoute(path: '/splash', builder: (_, _) => const SplashPage()),
    GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingPage()),
    GoRoute(path: '/login', builder: (_, _) => const LoginPage()),
    GoRoute(path: '/register', builder: (_, _) => const RegisterPage()),
    GoRoute(path: '/pending', builder: (_, _) => const PendingPage()),
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => MainShell(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: '/home', builder: (_, _) => const HomePage())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/shop', builder: (_, _) => const ShopPage())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/cart', builder: (_, _) => const CartPage())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/orders', builder: (_, _) => const OrdersPage())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/profile', builder: (_, _) => const ProfilePage())],
        ),
      ],
    ),
    GoRoute(
      path: '/product/:id',
      builder: (_, s) =>
          ProductDetailPage(productId: s.pathParameters['id']!, heroTag: s.uri.queryParameters['h']),
    ),
    GoRoute(
      path: '/order/:id',
      builder: (_, s) => OrderDetailPage(orderId: s.pathParameters['id']!),
    ),
    GoRoute(path: '/checkout', builder: (_, _) => const CheckoutPage()),
    GoRoute(path: '/map', builder: (_, _) => const MapPickerPage()),
    GoRoute(path: '/payment', builder: (_, _) => const PaymentPage()),
    GoRoute(
      path: '/success/:id',
      builder: (_, s) => OrderSuccessPage(orderId: s.pathParameters['id']!),
    ),
    GoRoute(path: '/services', builder: (_, _) => const ServicesPage()),
    GoRoute(path: '/book-service', builder: (_, _) => const BookServicePage()),
    GoRoute(path: '/notifications', builder: (_, _) => const NotificationsPage()),
    GoRoute(path: '/referral', builder: (_, _) => const ReferralPage()),
    GoRoute(path: '/bulk-order', builder: (_, _) => const BulkOrderPage()),
  ],
);
