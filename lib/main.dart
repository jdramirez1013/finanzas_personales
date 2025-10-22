import 'package:bloc/bloc.dart';
import 'package:finanzas_personales/data/di.dart';
import 'package:finanzas_personales/screens/app/app.dart';
import 'package:finanzas_personales/screens/app/di/dependency_injection.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = AppBlocObserver();

  await Firebase.initializeApp();

  NavigationRouter.instance;

  setupData();
  setup();

  runApp(App());
}
