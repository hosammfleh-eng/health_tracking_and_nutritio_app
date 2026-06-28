import 'package:fluttertoast/fluttertoast.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_colors.dart';

showToast(String msg) {
  Fluttertoast.showToast(
    msg: msg,
    toastLength: Toast.LENGTH_SHORT,
    timeInSecForIosWeb: 1,
    backgroundColor: AppColors.primaryColor,
    textColor: AppColors.offWhite,
    fontSize: 16.0,
  );
}
