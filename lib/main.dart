import 'package:flutter/material.dart';
import 'package:go_routing/routes/router.dart';

void main() => runApp(
  MaterialApp.router(
    routerConfig: router,
    theme: ThemeData(useMaterial3: true)
  )
);