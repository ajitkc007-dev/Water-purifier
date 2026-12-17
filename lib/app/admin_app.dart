import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_theme.dart';
import '../features/admin/presentation/pages/admin_shell.dart';
import '../features/admin/presentation/pages/dashboard_page.dart';
import '../features/admin/presentation/pages/dealers_page.dart';
import '../features/admin/presentation/pages/manage_orders_page.dart';
import '../features/admin/presentation/pages/service_desk_page.dart';
import '../features/auth/domain/entities/app_user.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/dealer/presentation/bloc/dealers_cubit.dart';
import '../features/orders/presentation/bloc/orders_bloc.dart';
import '../features/profile/presentation/bloc/theme_cubit.dart';
import '../features/service/presentation/bloc/service_cubit.dart';
import 'di/injector.dart';
import 'router/go_refresh_stream.dart';

class AdminApp extends StatefulWidget {
  const AdminApp({super.key});

  @override
  State<AdminApp> createState() => _AdminAppState();
}

class _AdminAppState extends State<AdminApp> {
  late final _auth = AuthBloc(
    login: sl(),
    register: sl(),
    repository: sl(),
    allowedRoles: const {UserRole.admin},
  )..add(const AuthStarted());

  late final _router = GoRouter(
    initialLocation: '/dashboard',
    refreshListenable: GoRefreshStream(_auth.stream),
    redirect: (_, state) {
      final signedIn = _auth.state.status == AuthStatus.authenticated;
      final atLogin = state.matchedLocation == '/login';
      if (!signedIn) return atLogin ? null : '/login';
      return atLogin ? '/dashboard' : null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, _) => const LoginPage(admin: true)),
      ShellRoute(
        builder: (_, state, child) => AdminShell(location: state.matchedLocation, child: child),
        routes: [
          GoRoute(path: '/dashboard', builder: (_, _) => const DashboardPage()),
          GoRoute(path: '/orders', builder: (_, _) => const ManageOrdersPage()),
          GoRoute(path: '/dealers', builder: (_, _) => const DealersPage()),
          GoRoute(path: '/service', builder: (_, _) => const ServiceDeskPage()),
        ],
      ),
    ],
  );

  @override
  void dispose() {
    _router.dispose();
    _auth.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider.value(value: _auth),
      BlocProvider(create: (_) => ThemeCubit()),
      BlocProvider(
        create: (_) => OrdersBloc(watch: sl(), updateStatus: sl())..add(const OrdersSubscribed()),
      ),
      BlocProvider(create: (_) => ServiceCubit(sl())),
      BlocProvider(create: (_) => DealersCubit(sl())),
    ],
    child: BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (_, mode) => MaterialApp.router(
        title: 'AquaFrost Admin',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: mode,
        routerConfig: _router,
      ),
    ),
  );
}
