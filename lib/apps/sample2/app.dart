import 'package:flutter/material.dart';
import 'constants/colors.dart';
import 'routes.dart';

class Sample2App extends StatelessWidget {
  const Sample2App({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '리셀마켓',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
      ),
      routerConfig: AppRoutes.goRouter,
    );
  }
}
