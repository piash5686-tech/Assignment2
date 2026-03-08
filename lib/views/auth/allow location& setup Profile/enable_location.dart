import 'package:assingment2/views/auth/allow%20location&%20setup%20Profile/select_langauge.dart';
import 'package:assingment2/widgets/custom_button.dart';
import 'package:assingment2/widgets/custom_title_subtitle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EnableLocation extends StatelessWidget {
  const EnableLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset('assets/images/Maps (1).png')),
          SizedBox(height:20 ,),
          CustomTitleAndSubtitle(
              title: 'EnableLocation',
              subtitle: 'Kindly allow us to access your location to\n provide you with suggestions for nearby \nsalons'),

          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomButton(
                text: 'Enable',
                onTap: (){
                  Get.to(()=>SelectLangauge());
                }),
            
          ),
          SizedBox(height: 12,),
          ElevatedButton(onPressed: (){}, child: Text('Skip , Not Now ',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: Colors.black),))
        ],
      ),
    );
  }
}
