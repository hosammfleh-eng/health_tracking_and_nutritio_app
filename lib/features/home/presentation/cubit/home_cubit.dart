import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:health_tracking_and_nutritio_app/core/untils/app_strings.dart';
import 'package:health_tracking_and_nutritio_app/features/home/data/historical_periods_model.dart';
import 'package:health_tracking_and_nutritio_app/features/home/data/wars_model.dart';
import 'package:health_tracking_and_nutritio_app/features/home/presentation/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  List<HistoricalPeriodsModel> historicalperiods = [];
  List<WarsModel> warsList = [];

  getHistoricalPeriods() async {
    try {
      emit(GetHistoricalPeriodsLoading());

      await FirebaseFirestore.instance
          .collection(FireBaseStrings.historicalPeriods)
          .get()
          .then(
            (value) => value.docs.forEach((element) async {
              await getWarsList(element);
              historicalperiods.add(
                HistoricalPeriodsModel.fromJson(element.data(), warsList),
              );
              emit(GetHistoricalPeriodsSuccess());
            }),
          );
    } on Exception catch (e) {
      emit(GetHistoricalPeriodsFailure(errMessage: e.toString()));
    }
  }

  Future<void> getWarsList(
    QueryDocumentSnapshot<Map<String, dynamic>> element,
  ) async {
    await FirebaseFirestore.instance
        .collection(FireBaseStrings.historicalPeriods)
        .doc(element.id)
        .collection(FireBaseStrings.wars)
        .get()
        .then(
          (value) => value.docs.forEach((element) {
            warsList.add(WarsModel.fromJson(element.data()));
          }),
        );
  }
}
