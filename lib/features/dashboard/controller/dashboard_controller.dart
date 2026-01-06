import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laxly_app/core/app_routes/app_routes.dart';
import 'package:laxly_app/core/const/app_images.dart';
import 'package:laxly_app/data/models/user_model.dart';
import 'package:laxly_app/data/services/hive_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardController extends GetxController {
  /// Currently logged-in user
  var currentUser = Rxn<UserModel>();

  @override
  void onInit() {
    super.onInit();
    loadUser();
  }

  /// Load the logged-in user from SharedPreferences + Hive
  Future<void> loadUser() async {
  final prefs = await SharedPreferences.getInstance();
  final String? userId = prefs.getString('current_user_id');

  if (userId != null) {
    // Open the Hive box first
    final box = await HiveServices.openBox<UserModel>('users');
    final user = box.get(userId); // fetch the user
    if (user != null) {
      currentUser.value = user;
    }
  }
}
/// Load the logged-in user from SharedPreferences + Hive 
/// Future<void> loadUser() async { 
/// final prefs = await SharedPreferences.getInstance(); 
/// // Use the same key used in SignUp/SignIn 
/// final String? userId = prefs.getString('current_user_id'); 
/// if (userId != null) { 
/// final user = HiveServices.get<UserModel>('users', userId); 
/// if (user != null) { currentUser.value = user; }
///  }
///  }

  /// Logout user
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_user_id'); // remove the correct key
     await prefs.setBool('isLoggedIn', false); // mark user as logged out
    currentUser.value = null;
    Get.offAllNamed(AppRoutes.signIn);
  }

  List icons = [
    AppImages.users,
    AppImages.product,
    AppImages.money,
    AppImages.checklist,
    AppImages.expenses,
    AppImages.seller,
    AppImages.assets,
    AppImages.cost,
    AppImages.report,
    AppImages.help,
  ];
  List text = [
    "Users",
    "Stock",
    "Finance",
    "Purchase",
    "Expenses",
    "Sell",
    "Assets",
    "Cost Center",
    "Reports",
    "Help Center",
  ];
  List<Map<String, dynamic>> get boxItems => List.generate(
    icons.length,
    (index) => {'icon': icons[index], 'text': text[index]},
  );
}
