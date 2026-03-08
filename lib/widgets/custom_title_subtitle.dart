import 'package:flutter/material.dart';

class CustomTitleAndSubtitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final TextAlign? textAlign;

  const CustomTitleAndSubtitle({
    super.key, required this.title,
    required this.subtitle, this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          textAlign: TextAlign.center,
          title,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          textAlign: TextAlign.center,
          subtitle,
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.black.withValues(alpha: .6)
          ),
        )
      ],
    );
  }
}