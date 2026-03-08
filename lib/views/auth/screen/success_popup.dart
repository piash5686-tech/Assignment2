import 'package:assingment2/utils/app_images.dart';
import 'package:assingment2/views/auth/allow%20location&%20setup%20Profile/enable_location.dart';
import 'package:assingment2/views/auth/screen/sign_in_screen.dart';
import 'package:assingment2/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessPopup extends StatelessWidget {
  const SuccessPopup({super.key, required this.isRegister});
  final bool isRegister;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
    Image.asset(isRegister !=true?AppImages.forgetSuccess: AppImages.registerSuccess),
            const SizedBox(height: 16),

            Text(
            isRegister!= true?  "Successfully " : "Successfully Registered",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

              Text(
             isRegister!= true? "Your password is succesfully created":"Your account has been registered successfully, now let’s enjoy our features!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 24),


            CustomButton(text: "Continue", onTap: (){
           isRegister != true?   Get.to(LoginScreen()): Get.to(EnableLocation());
            })
          ],
        ),
      ),
    );
  }
}