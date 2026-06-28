import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/functions/navigation.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_strings.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/custom_sign_up_form.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/have_anaccount_widget.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/welcome_widget.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 152)),
            SliverToBoxAdapter(child: WelcomeWidget(text: AppStrings.welcome)),
            SliverToBoxAdapter(child: SizedBox(height: 16)),
            SliverToBoxAdapter(child: CustomSignUpForm()),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverToBoxAdapter(
              child: HaveAnaccountWidget(
                text1: AppStrings.alreadyHaveAnAccount,
                text2: AppStrings.signIn,
                onTap: () {
                  coustomReplacementNavigate(context, "/signIn");
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
