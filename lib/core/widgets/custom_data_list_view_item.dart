import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/functions/navigation.dart';
import 'package:health_tracking_and_nutritio_app/core/models/data_model.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_assets.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_colors.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_text_style.dart';

class CustomDataListViewItem extends StatelessWidget {
  const CustomDataListViewItem({
    super.key,
    required this.model,
    required this.routePath,
  });
  final DataModel model;
  final String routePath;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        customNavigate(context, routePath, extra: model);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey,
              blurRadius: 10,
              offset: const Offset(0, 7),
            ),
          ],
        ),
        width: 164,
        height: 96,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(width: 16),
            SizedBox(
              height: 47,
              width: 62,
              child: Text(
                // model.wars[0].name,
                model.name,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: CustomTextStyles.poppins500style18.copyWith(
                  fontSize: 16,
                  color: AppColors.deepBrown,
                ),
              ),
            ),
            Container(
              height: 64,
              width: 47,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Assets.forgetPasswordImage),
                ),
              ),
            ),
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }
}
