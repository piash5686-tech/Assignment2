import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {

  final String text;
  final VoidCallback onTap;
 final  bool ? isLoading;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap, this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: ElevatedButton(

        onPressed: onTap,

        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff2F6FED),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),

        child: isLoading == text?CircularProgressIndicator(): Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}