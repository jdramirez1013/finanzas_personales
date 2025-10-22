import 'package:finanzas_personales/data/create_item/remote/create_item_remote.dart';
import 'package:finanzas_personales/data/create_item/remote/i_create_item_remote.dart';
import 'package:finanzas_personales/data/create_item/repository/create_item_repository.dart';
import 'package:finanzas_personales/data/create_item/repository/i_create_item_repository.dart';
import 'package:finanzas_personales/data/home/remote/home_remote.dart';
import 'package:finanzas_personales/data/home/remote/i_home_remote.dart';
import 'package:finanzas_personales/data/home/repository/home_repository.dart';
import 'package:finanzas_personales/data/home/repository/i_home_repository.dart';
import 'package:finanzas_personales/screens/app/di/dependency_injection.dart';

void setupData() {
  /// Create Item
  getIt.registerLazySingleton<ICreateItemRemote>(() => CreateItemRemote());
  getIt.registerLazySingleton<ICreateItemRepository>(
    () => CreateItemRepository(getIt<ICreateItemRemote>()),
  );

  /// Home
  getIt.registerLazySingleton<IHomeRemote>(() => HomeRemote());
  getIt.registerLazySingleton<IHomeRepository>(
    () => HomeRepository(getIt<IHomeRemote>()),
  );
}
