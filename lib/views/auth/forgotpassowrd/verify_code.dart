
import 'dart:async';
import 'package:assingment2/utils/colors.dart';
import 'package:assingment2/views/auth/screen/success_popup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:assingment2/controller/auth_controller.dart';
import 'package:assingment2/views/auth/forgotpassowrd/reset_password.dart';
class VerifyCode extends StatefulWidget {


  const VerifyCode({super.key, required this.isRegister, required this.email});
  final bool isRegister;
  final String email;

  @override
  State<VerifyCode> createState() => _VerifyCodeState();
}

class _VerifyCodeState extends State<VerifyCode> {
  final int otpLength = 4;
  final AuthController controller = Get.find<AuthController>();

  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;

  Timer? _timer;
  int _start = 48;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(otpLength, (index) => TextEditingController());
    focusNodes = List.generate(otpLength, (index) => FocusNode());
    startTimer();
  }

  void startTimer() {
    _start = 48;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        timer.cancel();
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var c in controllers) {
      c.dispose();
    }
    for (var f in focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  Widget otpBox(int index) {
    return SizedBox(
      height: 55,
      width: 55,
      child: TextFormField(
        controller: controllers[index],
        focusNode: focusNodes[index],
        autofocus: index == 0,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          counterText: '',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF1B6EF7), width: 2),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && value.length == 1) {
            if (index < otpLength - 1) {
              FocusScope.of(context).requestFocus(focusNodes[index + 1]);
            } else {
              focusNodes[index].unfocus();
              String otp = controllers.map((c) => c.text).join();
              if (otp.length == otpLength) {
                verifyOtp();
              }
            }
          } else if (value.isEmpty && index > 0) {
            FocusScope.of(context).requestFocus(focusNodes[index - 1]);
          }
        },
      ),
    );
  }

  void showSuccessPopup() {
    showDialog(
      context: context,
      builder: (context) => SuccessPopup(isRegister: widget.isRegister),
    );
  }

  Future<void> verifyOtp() async {
    String otp = controllers.map((c) => c.text).join();
    if (otp.length == otpLength) {
      bool success = await controller.otpVerification(email: widget.email, otp: otp);
      if (success) {
        if (widget.isRegister) {
          showSuccessPopup();
        } else {
          Get.to(() => ResetPassword(email: widget.email));
        }
      } else {
        Get.snackbar("Error", "Invalid verification code");
      }
    } else {
      Get.snackbar(
        'Error',
        'Please enter complete OTP',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.pinkAccent,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Get.back(),
        ),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Verify Code",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            RichText(
              text: TextSpan(
                text: 'Please enter the code we just sent to\n email ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black.withOpacity(0.6),
                ),
                children: [
                  TextSpan(
                    text: widget.email,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(otpLength, (index) => otpBox(index)),
            ),
            const SizedBox(height: 25),
            Text(
              _start > 0
                  ? "Resend code in 00:${_start.toString().padLeft(2, '0')}"
                  : "Didn't receive code? Tap to resend",
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: verifyOtp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Verify',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}