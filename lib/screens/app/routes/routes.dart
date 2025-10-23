import 'package:finanzas_personales/model/item.dart';
import 'package:finanzas_personales/screens/create_item/create_item_screen.dart';
import 'package:finanzas_personales/screens/graphics/graphics_view.dart';
import 'package:finanzas_personales/screens/home/home.dart';
import 'package:finanzas_personales/screens/login/login.dart';
import 'package:finanzas_personales/screens/sign_up/sign_up.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class NavigationRouter {
  static final NavigationRouter _instance = NavigationRouter._internal();

  static NavigationRouter get instance => _instance;

  static final GlobalKey<NavigatorState> parentNavigatorKey =
      GlobalKey<NavigatorState>();

  static late final GoRouter router;

  NavigationRouter._internal() {
    final List<RouteBase> routes = [
      GoRoute(path: "/login", builder: (context, state) => LoginPage()),
      GoRoute(path: "/register", builder: (context, state) => SignUpPage()),
      GoRoute(path: "/home", builder: (context, state) => HomePage()),
      GoRoute(
        path: "/createItem",
        builder: (context, state) {
          Item item = state.extra as Item;
          return CreateItemScreen(item: item);
        },
      ),
      GoRoute(
        path: "/graphics",
        builder: (context, state) {
          return GraphicsView();
        },
      ),
    ];

    router = GoRouter(
      routes: routes,
      navigatorKey: parentNavigatorKey,
      initialLocation: "/login",
      errorBuilder: (context, state) => Center(child: Text("Error")),
    );
  }
}
