import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_assets.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_colors.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_strings.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_text_style.dart';
import 'package:health_tracking_and_nutritio_app/core/widgets/custom_header_text.dart';
import 'package:readmore/readmore.dart';

class PeriodDetailsSection extends StatelessWidget {
  const PeriodDetailsSection({
    super.key,
    required this.periodName,
    required this.description,
    required this.image,
  });
  final String periodName;
  final String description;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            CustomHeaderText(text: "${AppStrings.about} $periodName"),
            const SizedBox(width: 7.0),
            SvgPicture.asset(Assets.imageOnBording),
          ],
        ),
        const SizedBox(height: 47),
        Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: -24,
                  child: SvgPicture.asset(Assets.imageOnBording1),
                ),
                SizedBox(
                  width: 196,
                  height: 220,
                  child: ReadMoreText(
                    description,
                    trimMode: TrimMode.Line,
                    trimLines: 8,

                    trimCollapsedText: 'Read more',
                    style: CustomTextStyles.poppins500style14,
                    moreStyle: TextStyle(
                      color: AppColors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16.0),
            SizedBox(
              width: 131,
              height: 203,
              child: Image.asset(Assets.forgetPasswordImage),
            ),
          ],
        ),
      ],
    );
  }
}
