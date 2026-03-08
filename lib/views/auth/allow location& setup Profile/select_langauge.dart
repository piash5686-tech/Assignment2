import 'package:assingment2/views/auth/allow%20location&%20setup%20Profile/set_profile.dart';
import 'package:assingment2/widgets/custom_button.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectLangauge extends StatefulWidget {
  const SelectLangauge({super.key});

  @override
  State<SelectLangauge> createState() => _SelectLangaugeState();
}

class _SelectLangaugeState extends State<SelectLangauge> {

  int selectedIndex = 0;

  List languages = [
    {"name": "English (US)", "code": "us"},
    {"name": "Indonesia", "code": "id"},
    {"name": "Afghanistan", "code": "af"},
    {"name": "Algeria", "code": "dz"},
    {"name": "Malaysia", "code": "my"},
    {"name": "Arabic", "code": "ae"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 10),

              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back_ios),
              ),

              const SizedBox(height: 10),

              const Text(
                "What is Your Mother Language",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.black),
              ),

              const SizedBox(height: 8),

              const Text(
                "Discover what is a podcast description and podcast summary.",
                style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF636F85)),
              ),

              const SizedBox(height: 30),

              Expanded(
                child: ListView.builder(
                  itemCount: languages.length,
                  itemBuilder: (context, index) {

                    bool isSelected = selectedIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },

                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12),

                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: Row(
                          children: [

                            CountryFlag.fromCountryCode(
                              languages[index]['code'],
                              height: 30,
                              width: 30,
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Text(
                                languages[index]['name'],
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 8),

                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xff2F6FED)
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(20),
                              ),

                              child: Row(
                                children: [

                                  if (isSelected)
                                    const Icon(Icons.check,
                                        color: Colors.white,
                                        size: 16),

                                  if (isSelected)
                                    const SizedBox(width: 5),

                                  Text(
                                    isSelected ? "Selected" : "Select",
                                    style: TextStyle(
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.grey),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              CustomButton(
                text: "Continue",
                onTap: () {
                  Get.to(() => const SetProfile());
                },
              ),

              const SizedBox(height: 10)

            ],
          ),
        ),
      ),
    );
  }
}