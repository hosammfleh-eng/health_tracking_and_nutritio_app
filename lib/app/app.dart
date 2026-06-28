import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/routes/app_router.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_colors.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(scaffoldBackgroundColor: AppColors.offWhite),
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
