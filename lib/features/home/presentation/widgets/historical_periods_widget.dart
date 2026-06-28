import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:health_tracking_and_nutritio_app/core/functions/custom_tost.dart';
import 'package:health_tracking_and_nutritio_app/core/widgets/custom_data_list_view.dart';
import 'package:health_tracking_and_nutritio_app/core/widgets/custom_shimmer_category.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/cubit/home_state.dart';

class HistoricalPeriods extends StatelessWidget {
  const HistoricalPeriods({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {
        if (state is GetHistoricalPeriodsFailure) {
          showToast(state.errMessage);
        }
      },
      builder: (context, state) {
        return state is GetHistoricalPeriodsLoading
            ? const CustomShimmerCategory()
            : CustomDataListView(
              dataList: context.read<HomeCubit>().historicalperiods,
              routePath: "/historicalPeriodsDetailsView",
            );
      },
    );
  }
}
