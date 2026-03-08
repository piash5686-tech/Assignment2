
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_title_subtitle.dart';
import 'onboarding_screen2.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Center(child:
            Image.asset('assets/images/1.png',
              alignment: Alignment.center,
            ),
            ),
            SizedBox(height: 20,),
            CustomTitleAndSubtitle(
              title: 'Best online courses\n in the world',
              subtitle: 'Now you can learn anywhere, anytime, even if\n there is no internet access!',
            ),
            SizedBox(
              height: 40,
            ),
            CustomButton(
              text: "Next",
              onTap: ()=>Get.to(()=> OnboardingScreen2()),
            ),
          ],
        ),
      ),
    );
  }
}