import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../utils/colors.dart';
import '../../widgets/custom_title_subtitle.dart';
import '../onboarding/onboarding_screen1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5),(){
      Get.offAll ( ()=> OnboardingScreen1() );
    } );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/car.png"),
            SizedBox(
              height: 20,
            ),
            CustomTitleAndSubtitle(
                title: 'Theory test in my language',
                subtitle: 'I must write the real test will be in English\n language and this app just helps you to\n understand the materials in your\n language'
            ),
            SizedBox(
              height: 200,
            ),
            CircularProgressIndicator(

              color: AppColors.primaryColor,
            )
          ],
        ),
      ),
    );
  }
}