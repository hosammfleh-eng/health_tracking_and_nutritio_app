import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/functions/navigation.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_strings.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/custom_sign_in_form.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/have_anaccount_widget.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/welcome_banner.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/welcome_widget.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: WelcomeBanner()),
          SliverToBoxAdapter(child: SizedBox(height: 32)),
          SliverToBoxAdapter(
            child: WelcomeWidget(text: AppStrings.welcomeBack),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: CustomSignInForm(),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverToBoxAdapter(
            child: HaveAnaccountWidget(
              text1: AppStrings.dontHaveAnAccount,
              text2: AppStrings.signUp,
              onTap: () {
                coustomReplacementNavigate(context, "/signUp");
              },
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16)),
        ],
      ),
    );
  }
}
