
import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_strings.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_text_style.dart';

import '../../../../core/functions/navigation.dart';

class ForgetPasswordTextWidget extends StatelessWidget {
   const ForgetPasswordTextWidget({super.key});

   @override
   Widget build(BuildContext context) {
     return  GestureDetector(
       onTap: (){
         coustomReplacementNavigate(context,"/forgetpassword");
       },
       child: Align(
         alignment: Alignment.centerRight,
         child: Text(AppStrings.forgotPassword,style: CustomTextStyles.poppins600style28.copyWith(fontSize: 12),),
       ),
     );
   }
 }
