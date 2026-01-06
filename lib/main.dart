import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:laxly_app/core/app_routes/app_routes.dart';
import 'package:laxly_app/data/models/user_model.dart';
import 'package:laxly_app/data/repositeries/user_repositery.dart';
import 'package:laxly_app/data/services/hive_service.dart';
import 'package:laxly_app/my_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await HiveServices.init();
  Hive.registerAdapter(UserModelAdapter());
  await UserRepository.init();

  // ✅ Check login state from SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  // Decide initial route based on login state
  final initialRoute = isLoggedIn ? AppRoutes.dashBoard : AppRoutes.signUp;

  runApp(MyApp(initialRoute: initialRoute));
}
