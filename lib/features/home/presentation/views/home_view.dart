import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/views/homeviewsection/historical_characters_section.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/views/homeviewsection/historical_periods_section.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/views/homeviewsection/historical_souvenirs_section.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/views/homeviewsection/home_view_appbar_section.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: HomeViewAppbarSection()),
            SliverToBoxAdapter(child: HistoricalPeriodsSection()),
            // SliverToBoxAdapter(child: HistoricalCharactersSection()),
            SliverToBoxAdapter(child: HistoricalSouvenirsSection()),
          ],
        ),
      ),
    );
  }
}
