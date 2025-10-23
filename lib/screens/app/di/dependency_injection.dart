import 'package:authentication_repository/authentication_repository.dart';
import 'package:finanzas_personales/data/create_item/repository/i_create_item_repository.dart';
import 'package:finanzas_personales/data/home/repository/i_home_repository.dart';
import 'package:finanzas_personales/screens/create_item/cubit/create_item_cubit.dart';
import 'package:finanzas_personales/screens/graphics/cubit/graphics_cubit.dart';
import 'package:finanzas_personales/screens/home/cubit/home_cubit.dart';
import 'package:finanzas_personales/screens/login/cubit/login_cubit.dart';
import 'package:finanzas_personales/screens/sign_up/cubit/sign_up_cubit.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

void setup() {
  /// Authentication Repository
  getIt.registerFactory(() => AuthenticationRepository());

  /// Cubits
  getIt.registerFactory(() => LoginCubit(getIt<AuthenticationRepository>()));
  getIt.registerFactory(() => SignUpCubit(getIt<AuthenticationRepository>()));
  getIt.registerFactory(() => CreateItemCubit(getIt<ICreateItemRepository>()));
  getIt.registerFactory(() => HomeCubit(getIt<IHomeRepository>()));
  getIt.registerFactory(() => GraphicsCubit(getIt<IHomeRepository>()));
}
