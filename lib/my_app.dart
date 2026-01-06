import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:laxly_app/core/app_routes/app_pages.dart';
import 'package:laxly_app/core/const/app_strings.dart';
import 'package:laxly_app/core/theme/app_theme.dart';

class MyApp extends StatelessWidget {
    final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
     initialRoute: initialRoute,
      getPages: AppPages.routes,
    );
  }
}
