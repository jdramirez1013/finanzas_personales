import 'package:finanzas_personales/screens/create_item/cubit/create_item_cubit.dart';
import 'package:finanzas_personales/screens/graphics/cubit/graphics_cubit.dart';
import 'package:finanzas_personales/screens/home/cubit/home_cubit.dart';
import 'package:finanzas_personales/screens/login/cubit/login_cubit.dart';
import 'package:finanzas_personales/screens/sign_up/cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../theme.dart';
import '../di/dependency_injection.dart';
import '../routes/routes.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<LoginCubit>()),
        BlocProvider(create: (context) => getIt<SignUpCubit>()),
        BlocProvider(create: (context) => getIt<CreateItemCubit>()),
        BlocProvider(create: (context) => getIt<HomeCubit>()),
        BlocProvider(create: (context) => getIt<GraphicsCubit>()),
      ],
      child: MaterialApp.router(
        theme: theme,
        themeMode: ThemeMode.system,
        debugShowCheckedModeBanner: false,
        routerConfig: NavigationRouter.router,
      ),
    );
  }
}
