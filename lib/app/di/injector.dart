import 'package:get_it/get_it.dart';

import '../../features/auth/data/mock_auth_repository.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/auth_usecases.dart';
import '../../features/catalog/data/mock_catalog_repository.dart';
import '../../features/catalog/domain/repositories/catalog_repository.dart';
import '../../features/catalog/domain/usecases/catalog_usecases.dart';
import '../../features/orders/data/mock_order_repository.dart';
import '../../features/orders/domain/repositories/order_repository.dart';
import '../../features/orders/domain/usecases/order_usecases.dart';
import '../../features/service/data/mock_service_repository.dart';
import '../../features/service/domain/repositories/service_repository.dart';

final sl = GetIt.instance;

/// Phase 2 replaces only the Mock* registrations with Firebase implementations.
void configureDependencies() {
  sl
    ..registerLazySingleton<AuthRepository>(MockAuthRepository.new)
    ..registerLazySingleton<CatalogRepository>(MockCatalogRepository.new)
    ..registerLazySingleton<OrderRepository>(MockOrderRepository.new)
    ..registerLazySingleton<ServiceRepository>(MockServiceRepository.new)
    ..registerLazySingleton(() => Login(sl()))
    ..registerLazySingleton(() => Register(sl()))
    ..registerLazySingleton(() => GetProducts(sl()))
    ..registerLazySingleton(() => WatchOrders(sl()))
    ..registerLazySingleton(() => PlaceOrder(sl()))
    ..registerLazySingleton(() => UpdateOrderStatus(sl()));
}
