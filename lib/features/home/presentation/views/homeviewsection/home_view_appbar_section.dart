import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/widgets/custom_home_view_appbar.dart';

class HomeViewAppbarSection extends StatelessWidget {
  const HomeViewAppbarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 40),
        CustomHomeViewAppbar(),
        SizedBox(height: 40),
      ],
    );
  }
}
