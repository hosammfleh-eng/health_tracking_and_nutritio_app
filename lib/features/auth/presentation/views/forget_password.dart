import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_strings.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/custom_forget_password_form.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/forget_password_image.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/forget_password_subtitle.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/widgets/welcome_widget.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 108)),
          SliverToBoxAdapter(
            child: WelcomeWidget(text: AppStrings.forgotPassword),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 40)),
          SliverToBoxAdapter(child: ForgetPasswordImage()),
          SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: ForgetPasswordSubtitle()),
          SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(child: CustomForgetPasswordForm()),
        ],
      ),
    );
  }
}
