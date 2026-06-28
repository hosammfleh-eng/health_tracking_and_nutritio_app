import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_assets.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_colors.dart';
import 'package:health_tracking_and_nutritio_app/features/Egzersiz/presentation/views/egzersiz.dart';
import 'package:health_tracking_and_nutritio_app/features/SuT%C3%BCketimTakibi/presentation/views/sutuketimtakibi.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/views/home_view.dart';
import 'package:health_tracking_and_nutritio_app/features/kalorivebeslenme/presentation/views/kalori.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

PersistentTabController _controller = PersistentTabController(initialIndex: 0);

class NavBarWidget extends StatelessWidget {
  const NavBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: _controller,
      screens: _buildScreens(),
      items: _navBarsItems(),
      navBarStyle: NavBarStyle.style12,
      backgroundColor: AppColors.primaryColor,
      decoration: const NavBarDecoration(),
    );
  }
}

List<Widget> _buildScreens() {
  return [
    BlocProvider(
      create: (context) => HomeCubit()..getHistoricalPeriods(),
      child: const HomeView(),
    ),
    const Sutuketimtakibi(),
    const Egzersiz(),
    const Kalori(),
  ];
}

List<PersistentBottomNavBarItem> _navBarsItems() {
  return [
    PersistentBottomNavBarItem(
      icon: SvgPicture.asset(Assets.imageHome),
      inactiveIcon: SvgPicture.asset(Assets.imageHome),
    ),
    PersistentBottomNavBarItem(
      icon: SvgPicture.asset(Assets.imageShoppingactive),
      inactiveIcon: SvgPicture.asset(Assets.imageShopping),
    ),
    PersistentBottomNavBarItem(
      icon: SvgPicture.asset(Assets.imageSearchactive),
      inactiveIcon: SvgPicture.asset(Assets.imageSearch),
    ),
    PersistentBottomNavBarItem(
      icon: SvgPicture.asset(Assets.imagePersonactive),
      inactiveIcon: SvgPicture.asset(Assets.imagePerson),
    ),
  ];
}
