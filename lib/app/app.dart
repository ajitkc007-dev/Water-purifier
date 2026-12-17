import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/theme/app_theme.dart';
import '../features/auth/domain/entities/app_user.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/cart/presentation/bloc/cart_bloc.dart';
import '../features/catalog/presentation/bloc/catalog_bloc.dart';
import '../features/checkout/presentation/bloc/checkout_cubit.dart';
import '../features/notifications/presentation/bloc/notifications_cubit.dart';
import '../features/orders/presentation/bloc/orders_bloc.dart';
import '../features/profile/presentation/bloc/theme_cubit.dart';
import '../features/service/presentation/bloc/service_cubit.dart';
import 'di/injector.dart';
import 'router/app_router.dart';

class AquaFrostApp extends StatefulWidget {
  const AquaFrostApp({super.key});

  @override
  State<AquaFrostApp> createState() => _AquaFrostAppState();
}

class _AquaFrostAppState extends State<AquaFrostApp> {
  late final _auth = AuthBloc(
    login: sl(),
    register: sl(),
    repository: sl(),
    allowedRoles: const {UserRole.customer, UserRole.dealer},
  );
  late final _router = createAppRouter(_auth);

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
      BlocProvider(create: (_) => CatalogBloc(sl())..add(const CatalogRequested())),
      BlocProvider(create: (_) => CartBloc()),
      BlocProvider(create: (_) => CheckoutCubit(sl())),
      BlocProvider(
        create: (_) => OrdersBloc(watch: sl(), updateStatus: sl())..add(const OrdersSubscribed()),
      ),
      BlocProvider(create: (_) => ServiceCubit(sl())),
      BlocProvider(create: (_) => NotificationsCubit()),
    ],
    // Cart and checkout data must not carry over to the next account.
    child: BlocListener<AuthBloc, AuthState>(
      listenWhen: (a, b) => a.user != null && b.user == null,
      listener: (context, _) {
        context.read<CartBloc>().add(const CartCleared());
        context.read<CheckoutCubit>().reset();
      },
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (_, mode) => MaterialApp.router(
          title: 'AquaFrost',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: mode,
          routerConfig: _router,
        ),
      ),
    ),
  );
}
