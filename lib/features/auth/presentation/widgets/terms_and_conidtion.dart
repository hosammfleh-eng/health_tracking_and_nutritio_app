import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_strings.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_text_style.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/custom_check_box_widget.dart';

class TermsAndConidtion extends StatelessWidget {
  const TermsAndConidtion({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomCheckBoxWidget(),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: AppStrings.iHaveAgreeToOur,
                style: CustomTextStyles.poppins400style12,
              ),
              TextSpan(
                text: AppStrings.termsAndCondition,
                style: CustomTextStyles.poppins400style12.copyWith(
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
