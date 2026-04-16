import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_routing/routes/router.dart';

class BaseScreen extends StatelessWidget
{
  final StatefulNavigationShell navegationShell;

  const BaseScreen({ super.key, required this.navegationShell });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navegationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navegationShell.currentIndex,
        onTap: (index) {
          navegationShell.goBranch(
            index,
            initialLocation: index == navegationShell.currentIndex
          );
        },
        items: windows
          .map((w) => BottomNavigationBarItem(
            icon: Icon(w.icon),
            label: w.label
          )).toList(),
      ),
    );
  }
}