import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/features/home/data/historical_periods_model.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/views/homeviewsection/home_view_appbar_section.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/widgets/period_details-section.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/widgets/period_wars-section.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/widgets/recommendations_section.dart';

class HistoricalPeriodsDetailsView extends StatelessWidget {
  const HistoricalPeriodsDetailsView({super.key, required this.model});
  final HistoricalPeriodsModel model;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: HomeViewAppbarSection()),
            const SliverToBoxAdapter(child: SizedBox(height: 7)),
            SliverToBoxAdapter(
              child: PeriodDetailsSection(
                periodName: model.name,
                description: model.description,
                image: model.image,
              ),
            ),
            SliverToBoxAdapter(child: PeriodWarsSection(warsList: model.wars)),
            const SliverToBoxAdapter(child: RecommendationsSection()),
          ],
        ),
      ),
    );
  }
}
