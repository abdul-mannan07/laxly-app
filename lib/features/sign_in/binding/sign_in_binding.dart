import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:laxly_app/features/sign_in/controller/sign_in_controller.dart';

class SignInBinding extends Bindings {
   @override
  void dependencies() {
    Get.lazyPut<SignInController>(() => SignInController());
  }
}