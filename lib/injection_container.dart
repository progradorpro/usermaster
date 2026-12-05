import 'package:get_it/get_it.dart';

import 'data/datasources/auth_local_datasource.dart';
import 'data/datasources/home_local_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/home_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/home_repository.dart';
import 'domain/usecases/auth_usecases.dart';
import 'domain/usecases/get_recent_items.dart';
import 'presentation/blocs/auth/auth_bloc.dart';
import 'presentation/blocs/home/home_cubit.dart';

/// Localizador de servicios (inyección de dependencias con get_it).
final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Data sources
  sl.registerLazySingleton(() => AuthLocalDataSource());
  sl.registerLazySingleton(() => HomeLocalDataSource());

  // Repositorios
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(sl()));

  // Casos de uso
  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => RegisterUser(sl()));
  sl.registerLazySingleton(() => SendPasswordReset(sl()));
  sl.registerLazySingleton(() => LogoutUser(sl()));
  sl.registerLazySingleton(() => GetRecentItems(sl()));

  // BLoCs
  sl.registerLazySingleton(() => AuthBloc(sl(), sl(), sl(), sl()));
  sl.registerFactory(() => HomeCubit(sl()));
}
