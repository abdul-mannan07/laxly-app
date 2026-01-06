import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:laxly_app/core/app_routes/app_routes.dart';
import 'package:laxly_app/features/dashboard/binding/dashboard_binding.dart';
import 'package:laxly_app/features/dashboard/view/dashboard_screen.dart';
import 'package:laxly_app/features/sign_in/binding/sign_in_binding.dart';
import 'package:laxly_app/features/sign_in/view/sign_in_screen.dart';
import 'package:laxly_app/features/sign_up/binding/sign_up_binding.dart';
import 'package:laxly_app/features/sign_up/view/sign_up_screen.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.signUp,
      page: () => SignUpScreen(),
      binding: SignUpBinding(),
    ),
      GetPage(
      name: AppRoutes.signIn,
      page: () => SignInScreen(),
      binding: SignInBinding(),
    ),
     GetPage(
      name: AppRoutes.dashBoard,
      page: () => DashBoardScreen(),
      binding: DashBoardBinding(),
    ),
  ];
}
