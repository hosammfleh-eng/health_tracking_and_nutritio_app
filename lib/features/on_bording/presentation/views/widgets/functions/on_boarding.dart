import 'package:health_tracking_and_nutritio_app/core/database/cache/cache_helper.dart';
import 'package:health_tracking_and_nutritio_app/core/services/service_locator.dart';

void onBoardingVisited() {
  getIt<CacheHelper>().seveData(key: "isOnBoardingVisited", value: true);
}
