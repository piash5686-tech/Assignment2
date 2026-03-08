import 'package:assingment2/controller/auth_controller.dart';
import 'package:assingment2/views/auth/screen/success_popup.dart';
import 'package:assingment2/widgets/custom_title_subtitle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';

class ResetPassword extends StatelessWidget {
  ResetPassword({super.key, required this.email});
  final String email;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final AuthController controller = Get.put(AuthController());

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) return "Password is required";
    if (value.length < 8) return "Password must be at least 8 characters";
    if (!RegExp(r'[A-Za-z]').hasMatch(value)) return "Include at least one letter";
    if (!RegExp(r'[0-9]').hasMatch(value)) return "Include at least one number";
    return null;
  }

  String? confirmPasswordValidator(String? value) {
    if (value == null || value.isEmpty) return "Confirm password required";
    if (value != passwordController.text) return "Passwords do not match";
    return null;
  }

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
                    title: "Reset Password",
                    subtitle:
                    "Your password must be at least 8 characters\nlong and include a combination\nof letters and numbers",
                  ),
                ),

                const SizedBox(height: 40),

                /// Password
                const Text(
                  "Password",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                CustomTextField(
                  controller: passwordController,
                  hint: "Enter new password",
                  obscure: true,
                  validator: passwordValidator,
                ),

                const SizedBox(height: 20),

                /// Confirm Password
                const Text(
                  "Confirm Password",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                CustomTextField(
                  controller: confirmPasswordController,
                  hint: "Re-enter password",
                  obscure: true,
                  validator: confirmPasswordValidator,
                ),

                const SizedBox(height: 40),

                CustomButton(
                  text: "Reset Password",
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      bool success = await controller.resetPassword(
                        email: email, 
                        password: passwordController.text
                      );

                      if (success) {
                        Get.dialog(const SuccessPopup(isRegister: false));
                      } else {
                        Get.snackbar("Error", "Failed to reset password");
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