import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_assets.dart';

class ForgetPasswordImage extends StatelessWidget {
  const ForgetPasswordImage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 235,
      width: 235,
      child: Image.asset(Assets.forgetPasswordImage),
    );
  }
}
