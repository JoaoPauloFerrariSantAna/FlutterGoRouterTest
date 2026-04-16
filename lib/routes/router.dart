import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_routing/screens/base_screen.dart';
import 'package:go_routing/screens/start_screen.dart';

final class _ConfiguracaoAba
{
  final String startingRoute;
  final String label;
  final IconData icon;

  const _ConfiguracaoAba({
    required this.startingRoute,
    required this.label,
    required this.icon
  });
}

final windows = [
  _ConfiguracaoAba(startingRoute: "/", label: "Start", icon: Icons.home),
  _ConfiguracaoAba(startingRoute: "/requests", label: "Requests", icon: Icons.receipt_long),
  _ConfiguracaoAba(startingRoute: "/profile", label: "Profile", icon: Icons.person)
];

final GoRouter router = GoRouter(
  initialLocation: windows[0].startingRoute,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (ctx, state, navShell) { return BaseScreen(navegationShell: navShell); },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: windows[0].startingRoute,
              builder: (ctx, state) => StartScreen(),  
            )
          ]
        )
      ]
    )
  ]
);