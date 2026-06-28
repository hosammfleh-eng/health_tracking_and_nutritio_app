import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:health_tracking_and_nutritio_app/core/functions/custom_tost.dart';
import 'package:health_tracking_and_nutritio_app/core/functions/navigation.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_colors.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_strings.dart';
import 'package:health_tracking_and_nutritio_app/core/widgets/custom_button.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/auth_cubit/cubit/auth_cubit.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/auth_cubit/cubit/auth_state.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/custom_text_field_widget.dart';

class CustomForgetPasswordForm extends StatelessWidget {
  const CustomForgetPasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        AuthCubit authCubit = BlocProvider.of<AuthCubit>(context);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Form(
            key: authCubit.forgetpasswordFromKey,
            child: Column(
              children: [
                CustomTextFieldWidget(
                  labelText: AppStrings.emailAddress,
                  onChanged: (emailAddress) {
                    authCubit.emailAddress = emailAddress;
                  },
                ),
                const SizedBox(height: 129),
                state is ResetPasswordLoadingState
                    ? CircularProgressIndicator(color: AppColors.primaryColor)
                    : CustomButton(
                      text: AppStrings.sendResetPasswordLink,
                      onPressed: () async {
                        if (authCubit.forgetpasswordFromKey.currentState!
                            .validate()) {
                          //من ال key تبع ال From عطيني ال state تبعها حاليا  اذا validate نفذ الكلام هاد  لو ما validate لا تنفذ شي
                          await authCubit.resetPasswordWithLink();
                        }
                      },
                    ),
              ],
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state is ResetPasswordSuccessState) {
          showToast("Check your Email To Reset Your Password");
          coustomReplacementNavigate(context, "/signIn");
        } else if (state is ResetPasswordFailuerState) {
          showToast(state.errMessage);
        }
      },
    );
  }
}
