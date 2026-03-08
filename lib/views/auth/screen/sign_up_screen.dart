
import 'package:assingment2/controller/auth_controller.dart';
import 'package:assingment2/views/auth/screen/sign_in_screen.dart';
import 'package:assingment2/views/auth/forgotpassowrd/verify_code.dart';
import 'package:assingment2/widgets/custom_button.dart';
import 'package:assingment2/widgets/custom_text_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  AuthController controller = Get.put(AuthController());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

    bool isLoading = false;
  int passwordStrength = 0;

  void checkPassword(String password) {
    int strength = 0;

    if (password.length >= 8) strength++;
    if (RegExp(r'[A-Za-z]').hasMatch(password)) strength++;
    if (RegExp(r'[0-9]').hasMatch(password)) strength++;
    if (RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(password)) strength++;

    setState(() {
      passwordStrength = strength;
    });
  }

  @override
  void initState() {
    super.initState();

    passwordController.addListener(() {
      checkPassword(passwordController.text);
    });
  }



  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) return "Password is required";
    if (value.length < 8) return "Password must be at least 8 characters";
    if (!RegExp(r'[A-Za-z]').hasMatch(value)) return "Include at least one letter";
    if (!RegExp(r'[0-9]').hasMatch(value)) return "Include at least one number";
    return null;
  }

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) return "Email is required";
    if (!GetUtils.isEmail(value)) return "Enter a valid email";
    return null;
  }

  String? nameValidator(String? value) {
    if (value == null || value.isEmpty) return "Full name is required";
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Welcome to Eduline",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Let's join to Eduline learning ecosystem & meet our professional mentor.",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 40),

                const Text("Email Address", style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                CustomTextField(
                  hint: "Enter your email",
                  keyboardType: TextInputType.emailAddress,
                  controller: emailController,
                  validator: emailValidator,
                ),
                const SizedBox(height: 20),

                const Text("Full Name", style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                CustomTextField(
                  hint: "Enter your full name",
                  controller: nameController,
                  validator: nameValidator,
                ),
                const SizedBox(height: 20),

                const Text("Password", style: TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                CustomTextField(
                  hint: "Enter password",
                  obscure: true,
                  controller: passwordController,
                  validator: passwordValidator,
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 230,
                      child: Row(
                        children: List.generate(4, (index) {
                          Color color = Colors.grey.shade300;

                          if (index < passwordStrength) {
                            if (passwordStrength == 1) color = Colors.red;
                            else if (passwordStrength == 2) color = Colors.orange;
                            else if (passwordStrength == 3) color = Colors.yellow;
                            else color = Colors.green;
                          }

                          return Expanded(
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              height: 4,
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    SizedBox(
                      width: 16,
                    ),
                    Text("Strong",style: TextStyle(color: Colors.green,fontWeight: FontWeight.w700),)
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.info_outline,color: Colors.green,
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    SizedBox(
                      width: 280,
                      child: Text(
                        "At least 8 characters with a combination of letters and numbers.",
                        style: TextStyle(fontSize: 12, color: Colors.green),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                CustomButton(
                  isLoading: isLoading,
                  text: "Register",
                  onTap: () async {

                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        isLoading = true;
                      });

                   bool success = await   controller.registerUser(email: emailController.text, password: passwordController.text, fullName: nameController.text);

                   if(success){

                     setState(() {
                       isLoading = false;
                     });

                     print("Email: ${emailController.text}");
                     print("Name: ${nameController.text}");
                     print("Password: ${passwordController.text}");
                     Get.to(()=>VerifyCode(
                       email: emailController.text,
                       isRegister: true,
                     ));

                   } else {
                     setState(() {
                       isLoading = false;
                     });
                     Get.snackbar(
                       "Registration Failed", 
                       "User may already exist or input is invalid.",
                       snackPosition: SnackPosition.BOTTOM,
                       backgroundColor: Colors.redAccent,
                       colorText: Colors.white,
                     );
                   }

                    }
                  },
                ),
                const SizedBox(height: 20),


                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Already have an account? ",
                      style: const TextStyle(color: Colors.black),
                      children: [
                        TextSpan(
                          text: "Sign In",
                          style: const TextStyle(
                            color: Color(0xff2F6FED),
                            fontWeight: FontWeight.bold,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Get.to(() => LoginScreen()); // navigate to login screen
                            },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}