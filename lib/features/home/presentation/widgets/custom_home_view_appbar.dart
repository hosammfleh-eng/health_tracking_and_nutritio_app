import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_assets.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_strings.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_text_style.dart';

class CustomHomeViewAppbar extends StatelessWidget {
  const CustomHomeViewAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(Assets.imageMenu),
          Text(
            AppStrings.appName,
            style: CustomTextStyles.pacifico400style64.copyWith(fontSize: 22),
          ),
        ],
      ),
    );
  }
}
