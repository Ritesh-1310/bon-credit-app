import 'package:flutter/material.dart';
import 'core/app_router.dart';
import 'core/theme.dart';

class BonApp extends StatelessWidget {
  const BonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BON Credit Cards',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      routes: appRoutes,
      initialRoute: AppRoutes.cards,
    );
  }
}
