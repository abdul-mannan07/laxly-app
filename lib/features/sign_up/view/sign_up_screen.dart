import 'package:country_picker/country_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laxly_app/core/Const/app_images.dart';
import 'package:laxly_app/core/app_routes/app_routes.dart';
import 'package:laxly_app/features/sign_up/controller/sign_up_controller.dart';
import 'package:laxly_app/core/widgets/custom_textField.dart';
import 'package:laxly_app/core/widgets/cutome_button.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  final SignUpController controller = Get.find<SignUpController>();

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
                    "Begin your journey with Laxly!",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Enter your details to sign up",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  CustomTextfield(
                    labelText: "Enter Name",
                    controller: controller.nameController,
                    isPassword: false,
                    keyboardType: TextInputType.text,
                  ),
                  CustomTextfield(
                    labelText: "Enter Email",
                    controller: controller.emailController,
                    isPassword: false,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  CustomTextfield(
                    labelText: "Enter Phone Number",
                    controller: controller.phoneController,
                    isPassword: false,
                    keyboardType: TextInputType.phone,
                  ),
                  CustomTextfield(
                    labelText: "Select Country",
                    controller: controller.countryController,
                    isPassword: false,
                    readOnly: true, // user cannot type
                    onTap: () {
                      showCountryPicker(
                        context: context,
                        showPhoneCode:
                            false, // optional: just show country names
                        onSelect: (country) {
                          controller.selectedCountry.value = country;
                          controller.countryController.text =
                              "${country.flagEmoji} ${country.name}";
                        },
                      );
                    },
                  ),

                  CustomTextfield(
                    labelText: "Enter Password",
                    controller: controller.passwordController,
                    isPassword: true,
                  ),
                  CustomTextfield(
                    labelText: "Confirm Password",
                    controller: controller.confirmPasswordController,
                    isPassword: true,
                  ),
                  SizedBox(height: 10),
                  CustomElevatedButton(
                    label: "Create an account",
                    onPressed: () async {
                      await controller.createAccount();

                      // You can add further logic here, like API call
                    },
                  ),

                  SizedBox(height: 20),
                  RichText(
                    text: TextSpan(
                      text: "Already uisng Laxly? ",
                      style: TextStyle(color: Colors.black, fontSize: 14),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Get.offNamed(
                                AppRoutes.signIn,
                              ); // Navigator.pop(context);
                            },
                          text: "Login",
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
