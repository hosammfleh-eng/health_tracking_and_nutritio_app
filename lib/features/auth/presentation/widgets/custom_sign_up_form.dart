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
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/terms_and_conidtion.dart';

class CustomSignUpForm extends StatelessWidget {
  const CustomSignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        AuthCubit authCubit = BlocProvider.of<AuthCubit>(context);
        return Form(
          key: authCubit.signupFromKey,
          child: Column(
            children: [
              CustomTextFieldWidget(
                labelText: AppStrings.fristName,
                onChanged: (fristName) {
                  authCubit.firstName = fristName;
                },
              ),
              CustomTextFieldWidget(
                labelText: AppStrings.lastName,
                onChanged: (lastName) {
                  authCubit.lastName = lastName;
                },
              ),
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
              const TermsAndConidtion(),
              const SizedBox(height: 88),
              state is SignupLoadingState
                  ? CircularProgressIndicator(color: AppColors.primaryColor)
                  : CustomButton(
                    color:
                        authCubit.termsAndconditionCheckBoxValue == false
                            ? AppColors.grey
                            : null,
                    text: AppStrings.signUp,
                    onPressed: () async {
                      if (authCubit.termsAndconditionCheckBoxValue == true) {
                        if (authCubit.signupFromKey.currentState!.validate()) {
                          //من ال key تبع ال From عطيني ال state تبعها حاليا  اذا validate نفذ الكلام هاد  لو ما validate لا تنفذ شي
                          await authCubit.signUpWithEmailAndPassword();
                        }
                      }
                    },
                  ),
            ],
          ),
        );
      },
      listener: (context, state) {
        if (state is SignupSuccessState) {
          showToast(" Successfully ,Check your Email to Verfiy your Account  ");
          coustomReplacementNavigate(context, "/signIn");
        } else if (state is SignupFailuerState) {
          showToast(state.errMessage);
        }
      },
    );
  }
}
