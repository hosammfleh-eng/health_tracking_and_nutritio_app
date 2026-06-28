import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_text_style.dart';

class HaveAnaccountWidget extends StatelessWidget {
  const HaveAnaccountWidget({
    super.key,
    this.onTap,
    required this.text1,
    required this.text2,
  });
  final VoidCallback? onTap;
  final String text1, text2;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Align(
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(text: text1, style: CustomTextStyles.poppins400style12),
              TextSpan(
                text: text2,
                style: CustomTextStyles.poppins400style12.copyWith(
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
