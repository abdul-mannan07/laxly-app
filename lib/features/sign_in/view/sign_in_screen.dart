import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laxly_app/core/Const/app_images.dart';
import 'package:laxly_app/core/app_routes/app_routes.dart';
import 'package:laxly_app/features/sign_in/controller/sign_in_controller.dart';
import 'package:laxly_app/core/widgets/custom_textField.dart';
import 'package:laxly_app/core/widgets/cutome_button.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});
  final SignInController controller = Get.find<SignInController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.bg),
            fit: BoxFit.cover,

            // Your image path
            // Adjust as needed (e.g., BoxFit.fill, BoxFit.contain)
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 100.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                // mainAxisAlignment: MainAxisAlignment.center,
                //crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppImages.clouds, width: 50, height: 50),
                      SizedBox(width: 10),
                      Text(
                        "Laxly",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Welcome Back",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Let's continue your calm journey",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  CustomTextfield(
                    labelText: "Enter Email",
                    controller: controller.emailController,
                    isPassword: false,
                  ),
                  CustomTextfield(
                    labelText: "Enter Password",
                    controller: controller.passwordController,
                    isPassword: true,
                  ),

                  SizedBox(height: 10),
                  CustomElevatedButton(
                    label: "Sign In",
                    onPressed: () async {
                      await controller.loginUser();
                    },
                  ),

                  SizedBox(height: 20),
                  RichText(
                    text: TextSpan(
                      text: "New to Laxly? ",
                      style: TextStyle(color: Colors.black, fontSize: 14),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Get.offNamed(
                                AppRoutes.signUp,
                              ); // Navigator.pop(context);
                            },
                          text: "Sign Up",
                          style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
