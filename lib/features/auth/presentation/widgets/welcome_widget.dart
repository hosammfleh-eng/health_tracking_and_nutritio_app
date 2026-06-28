import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_text_style.dart';

class WelcomeWidget extends StatelessWidget {
  const WelcomeWidget({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(child: Text(text, style: CustomTextStyles.poppins600style28));
  }
}
