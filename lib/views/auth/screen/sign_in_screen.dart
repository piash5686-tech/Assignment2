import 'package:assingment2/views/Home/home_screen.dart';
import 'package:assingment2/views/auth/forgotpassowrd/forget_password.dart';
import 'package:assingment2/views/auth/screen/sign_up_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/auth_controller.dart';

import '../../../utils/colors.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthController controller = Get.put(AuthController());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 8) {
      return "Password must be at least 8 characters";
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(value)) {
      return "Include at least one letter";
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return "Include at least one number";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 76),

              Center(
                child: Image.asset('assets/images/bulb 1.png'),
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  "Welcome Back!",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ),
              const Center(
                child: Text(
                  "Please login first to start your Theory Test.",
                  style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400),
                ),
              ),

              const SizedBox(height: 40),

              const Text("Email Address",style:TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Colors.black) ,),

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

              const SizedBox(height: 20),

              const Text("Password",style:TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Colors.black)),

              const SizedBox(height: 8),

              CustomTextField(
                controller: passwordController,
                hint: "Enter your password",
                obscure: true,
                validator: passwordValidator
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(
                        () => Row(
                      children: [
                        Checkbox(
                          activeColor: AppColors.primaryColor,
                          value: controller.rememberMe.value,
                          onChanged: controller.toggleRemember,
                        ),
                        const Text("Remember Me"),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: (){
                      Get.to(ForgetPassword());
                    },
                    child: const Text(
                      "Forgot Password",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

               CustomButton(
                text: "Sign In",
                isLoading:  isLoading,
                onTap: () async {
                  if (formKey.currentState!.validate())  {

                    setState(() {
                      isLoading = true;
                    });


                    bool success = await controller.loginUser(email: emailController.text, password: passwordController.text);

                    if(success){

                      setState(() {
                        isLoading = false;
                      });
                      Get.offAll(()=>HomeScreen());
                    } else {
                      setState(() {
                        isLoading = false;
                      });
                      Get.snackbar(
                        "Login Failed", 
                        "Please check your email and password.",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.redAccent,
                        colorText: Colors.white,
                      );
                    }



                  }
                },
              ),

              const SizedBox(height: 24),

              Center(
                child: Text.rich(
                  TextSpan(
                    text: "New to Theory Test? ",
                    children: [
                      TextSpan(
                        text: "Create Account",
                        style: const TextStyle(
                          color: Color(0xff2F6FED),
                          fontWeight: FontWeight.w600,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.to(() => RegisterScreen());
                          },
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}