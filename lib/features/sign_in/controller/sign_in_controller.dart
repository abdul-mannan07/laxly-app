import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laxly_app/data/models/user_model.dart';
import 'package:laxly_app/data/services/hive_service.dart';
import 'package:laxly_app/core/app_routes/app_routes.dart';
import 'package:collection/collection.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  /// Login Function
  Future<void> loginUser() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    // 1. Validation
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter both email and password.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
      return;
    }

    // 2. Open Hive box
    final box = await HiveServices.openBox<UserModel>('users');

    // 3. Search for user by email using null-safe approach
    UserModel? existingUser = box.values.firstWhereOrNull(
      (user) => user.email == email,
    );

    // 4. If no user found
    if (existingUser == null) {
      Get.snackbar(
        "Error",
        "No account found with this email.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
      return;
    }

    // 5. Check password
    if (existingUser.password != password) {
      Get.snackbar(
        "Error",
        "Incorrect password.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
      return;
    }

// 6️⃣ Save user ID + login state to SharedPreferences
final prefs = await SharedPreferences.getInstance();
await prefs.setString('current_user_id', existingUser.id ?? '');
await prefs.setBool('isLoggedIn', true); // <-- Add this line


    // 7. SUCCESS → Login OK
    Get.snackbar(
      "Welcome Back!",
      "Logged in successfully.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    // 8. Navigate to dashboard
    Get.offNamed(AppRoutes.dashBoard);
  }
}
