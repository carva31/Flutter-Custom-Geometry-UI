import 'package:borderinner/Futures/home/presentation/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const HomeScreen();
      },
    ),

    GoRoute(
      path: 'details',
      builder: (context, state) {
        return SizedBox();
      },
    ),
  ],
);
