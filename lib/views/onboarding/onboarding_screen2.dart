
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_title_subtitle.dart';
import '../auth/screen/sign_in_screen.dart';

class OnboardingScreen2 extends StatefulWidget {
  const OnboardingScreen2({super.key});

  @override
  State<OnboardingScreen2> createState() => _OnboardingScreen2State();
}

class _OnboardingScreen2State extends State<OnboardingScreen2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Center(child:
              Image.asset('assets/images/2.png',
                alignment: Alignment.center,
              ),
              ),
              SizedBox(height: 20,),
              CustomTitleAndSubtitle(
                  title: 'Explore your new skill\n today',
                  subtitle:'Our platform is designed to help you explore\n new skills. Let’s learn & grow with Eduline!' ),
              SizedBox(
                height: 200,
              ),
              CustomButton(
                text:'Get Started' ,
                onTap: ()=>Get.to(()=> LoginScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}