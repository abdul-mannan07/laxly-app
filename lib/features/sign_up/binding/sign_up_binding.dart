import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:laxly_app/features/sign_up/controller/sign_up_controller.dart';

class SignUpBinding extends Bindings {
   @override
  void dependencies() {
    Get.lazyPut<SignUpController>(() => SignUpController());
  }
}