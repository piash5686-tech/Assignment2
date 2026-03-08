import 'dart:io';

import 'package:assingment2/controller/auth_controller.dart';
import 'package:assingment2/views/auth/allow%20location&%20setup%20Profile/wade_warren.dart';
import 'package:assingment2/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class SetProfile extends StatefulWidget {
  const SetProfile({super.key});

  @override
  State<SetProfile> createState() => _SetProfileState();
}

class _SetProfileState extends State<SetProfile> {

  TextEditingController dobController = TextEditingController();
  String? gender;
  File? image;
  final ImagePicker picker = ImagePicker();
  final AuthController authController = Get.find<AuthController>();

  /// IMAGE PICKER
  Future pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        image = File(picked.path);
      });
    }
  }

  /// DATE PICKER
  Future pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        dobController.text = "${date.day}-${date.month}-${date.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Row(
                children: [

                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios),
                  ),

                  SizedBox(width: 84),

                  Text(
                    'Set Up Profile',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              /// IMAGE PICKER
              Center(
                child: GestureDetector(
                  onTap: pickImage,
                  child: image == null
                      ? Image.asset('assets/images/Vector.png')
                      : CircleAvatar(
                    radius: 40,
                    backgroundImage: FileImage(image!),
                  ),
                ),
              ),

              SizedBox(height: 6),

              Center(
                child: Text(
                  'Upload profile picture',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: Colors.black54,
                    fontSize: 16,
                  ),
                ),
              ),

              SizedBox(height: 20),

              Text(
                'About',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),

              SizedBox(height: 7),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'We are a dedicated home service provider offering a wide range of expert solutions to make your life easier. From plumbing, electrical work, and carpentry to cleaning, painting, and appliance repair, our skilled team is here to tackle any task with precision and care.',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.black38,
                    fontSize: 14,
                  ),
                ),
              ),

              SizedBox(height: 20),

              /// DATE OF BIRTH
              Text(
                'Date of Birth',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),

              SizedBox(height: 8),

              TextFormField(
                controller: dobController,
                readOnly: true,
                onTap: pickDate,

                decoration: InputDecoration(
                  hintText: 'Date of birth',

                  suffixIcon: IconButton(
                    icon: Icon(Icons.calendar_month_outlined),
                    onPressed: pickDate,
                  ),

                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15)),
                ),
              ),

              SizedBox(height: 15),

              /// GENDER
              Text(
                'Gender',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),

              SizedBox(height: 8),

              DropdownButtonFormField<String>(
                value: gender,
                hint: Text('gender'),

                items: ['Male', 'Female', 'Other']
                    .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ))
                    .toList(),

                onChanged: (value) {
                  setState(() {
                    gender = value;
                  });
                },

                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15))),
              ),

              SizedBox(height: 50),

              CustomButton(
                  text: 'Next',
                  onTap: () async {
                    if (dobController.text.isEmpty || gender == null) {
                      Get.snackbar("Error", "Please fill out all fields");
                      return;
                    }

                    Map<String, String> profileData = {
                      "dob": dobController.text,
                      "gender": gender!,
                    };

                    bool success = await authController.completeProfile(
                      data: profileData,
                      imagePath: image?.path ?? "",
                    );

                    if (success) {
                      Get.to(() => WadeWarren());
                    } else {
                      Get.snackbar("Error", "Failed to update profile");
                    }
                  }),
            ],
          ),
        ),
      ),
    );
  }
}