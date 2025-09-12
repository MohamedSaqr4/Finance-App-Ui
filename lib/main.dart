import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_finance/core/routes/app_routes_config.dart';
import 'package:my_finance/core/styles/app_themes.dart';

void main() {
  runApp(const MyFinance());
}

class MyFinance extends StatelessWidget {
  const MyFinance({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'My Finance',
          theme: AppThemes.lightTheme,
          routerConfig: appRouter,
        );
      },
    );
  }
}
