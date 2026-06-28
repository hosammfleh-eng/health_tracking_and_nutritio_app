import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_text_style.dart';

class CustomHeaderText extends StatelessWidget {
  const CustomHeaderText({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(text, style: CustomTextStyles.poppins400style20);
  }
}
