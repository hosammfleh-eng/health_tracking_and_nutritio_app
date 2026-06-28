import 'package:firebase_auth/firebase_auth.dart';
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
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/forget_password_text_widget.dart';

class CustomSignInForm extends StatelessWidget {
  const CustomSignInForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        AuthCubit authCubit = BlocProvider.of<AuthCubit>(context);
        return Form(
          key: authCubit.signinFromKey,
          child: Column(
            children: [
              CustomTextFieldWidget(
                labelText: AppStrings.emailAddress,
                onChanged: (emailAddress) {
                  authCubit.emailAddress = emailAddress;
                },
              ),
              CustomTextFieldWidget(
                labelText: AppStrings.password,
                suffixIcon: IconButton(
                  icon: Icon(
                    authCubit.obscurePasswordTextValue == true
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () {
                    authCubit.obscurePasswordText();
                  },
                ),
                obscureText: authCubit.obscurePasswordTextValue,
                onChanged: (password) {
                  authCubit.password = password;
                },
              ),
              const SizedBox(height: 16),
              const ForgetPasswordTextWidget(),
              const SizedBox(height: 102),
              state is SigninLoadingState
                  ? CircularProgressIndicator(color: AppColors.primaryColor)
                  : CustomButton(
                    text: AppStrings.signIn,
                    onPressed: () async {
                      if (authCubit.signinFromKey.currentState!.validate()) {
                        //من ال key تبع ال From عطيني ال state تبعها حاليا  اذا validate نفذ الكلام هاد  لو ما validate لا تنفذ شي
                        await authCubit.signInWithEmailAndPassword();
                      }
                    },
                  ),
            ],
          ),
        );
      },
      listener: (context, state) {
        if (state is SigninSuccessState) {
          FirebaseAuth.instance.currentUser!.emailVerified
              ? coustomReplacementNavigate(context, "/NavBar")
              : showToast("Please Verify your Account");
          ;
        } else if (state is SigninFailuerState) {
          showToast(state.errMessage);
        }
      },
    );
  }
}
