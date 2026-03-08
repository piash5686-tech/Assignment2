import 'package:assingment2/views/auth/forgotpassowrd/reset_password.dart';
import 'package:assingment2/views/auth/forgotpassowrd/verify_code.dart';
import 'package:assingment2/widgets/custom_text_field.dart';
import 'package:assingment2/widgets/custom_title_subtitle.dart';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import 'package:get/get_utils/src/get_utils/get_utils.dart';

import '../../../controller/auth_controller.dart';

import '../../../widgets/custom_button.dart';


class ForgetPassword extends StatelessWidget {
   ForgetPassword({super.key});

  final AuthController controller = Get.put(AuthController());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Form(
          key: formKey,
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            
            
            Center(
              child: CustomTitleAndSubtitle(
                textAlign: TextAlign.center,
                  title:' Forgot Password',
                  subtitle: 'Enter your email, we will send a\n verification code to email'),
            ),
            

            
               SizedBox(height: 40),
            
                const Text("Email Address", style: TextStyle(fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),),
            
                const SizedBox(height: 8),
            
                CustomTextField(
                  controller: emailController,
                  hint: "pristia@gmail.com",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email required";
                    }
            
                    if (!GetUtils.isEmail(value)) {
                      return "Enter valid email";
                    }
            
                    return null;
                  },
                ),
            
            SizedBox(height: 40,),
                CustomButton(
                  text: "Continue",
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      bool success = await controller.forgotPassword(email: emailController.text);
                      if (success) {
                        Get.to(() => VerifyCode(
                          email: emailController.text,
                          isRegister: false,
                        ));
                      } else {
                        Get.snackbar("Error", "Failed to send reset email");
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
