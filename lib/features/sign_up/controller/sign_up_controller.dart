import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:country_picker/country_picker.dart';
import 'package:laxly_app/core/app_routes/app_routes.dart';
import 'package:laxly_app/data/models/user_model.dart';
import 'package:laxly_app/data/services/hive_service.dart';
import 'package:uuid/uuid.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpController extends GetxController {
  // Reactive selected country
  final selectedCountry = Rxn<Country>();

  // Text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final countryController = TextEditingController(); // For UI only
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // UUID generator
  final _uuid = const Uuid();

  /// Create account
  Future<void> createAccount() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final phone = phoneController.text.trim();
    final country = selectedCountry.value?.name ?? '';
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    // 1️⃣ Validate fields
    if (name.isEmpty ||
        email.isEmpty ||
        phone.isEmpty ||
        country.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill in all fields",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // 2️⃣ Password match check
    if (password != confirmPassword) {
      Get.snackbar(
        "Error",
        "Passwords do not match",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // 3️⃣ Open Hive box
    final box = await HiveServices.openBox<UserModel>('users');

    // 4️⃣ Check for duplicate email
    final isDuplicate = box.values.any((user) => user.email == email);
    if (isDuplicate) {
      Get.snackbar(
        "Error",
        "An account with this email already exists.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return; // Stay on signup screen
    }

    // 5️⃣ Generate UUID and create user model
    final userId = _uuid.v4();
    final user = UserModel(
      id: userId,
      name: name,
      email: email,
      phoneNumber: phone,
      country: country,
      password: password,
    );

    // 6️⃣ Save user to Hive
    await box.put(userId, user);

    // 7️⃣ Save UUID to SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('current_user_id', userId);
    // ✅ Save login state
    await prefs.setBool('isLoggedIn', true);

    // 8️⃣ Success notification
    Get.snackbar(
      "Success",
      "Account created successfully!",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    // 9️⃣ Navigate to dashboard
    Get.offNamed(AppRoutes.dashBoard); // or use AppRoutes.dashBoard
  }

  /// Dispose controllers
  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    countryController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
