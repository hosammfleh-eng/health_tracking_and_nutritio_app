import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/features/on_bording/presentation/views/widgets/custom_nav_bar.dart';
import 'package:health_tracking_and_nutritio_app/features/on_bording/presentation/views/widgets/functions/on_boarding.dart';
import 'package:health_tracking_and_nutritio_app/features/on_bording/presentation/views/widgets/get_buttons.dart';
import 'package:health_tracking_and_nutritio_app/features/on_bording/presentation/views/widgets/on_boarding_widget_body.dart';

import '../../../../core/functions/navigation.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  final PageController _controller = PageController(initialPage: 0);
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ListView(
            physics: const BouncingScrollPhysics(),
            children: [
              const SizedBox(height: 20),
            CustomNavBar(onTap: (){
              onBoardingVisited();
              coustomReplacementNavigate(context,"/signUp");
            }),
              OnBoardingWidgetBody(
                onPageChanged: (index){
                  setState(() {
                    currentIndex = index;
                  });
                },
                controller: _controller,
              ),
              const SizedBox(height: 70,),
              GetButtons(currentIndex: currentIndex, controller: _controller,),
              const SizedBox(height: 20,),
            ],
          ),
        ),
      ),
    );
  }
}
