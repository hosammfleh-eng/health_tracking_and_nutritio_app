import 'package:get_it/get_it.dart';
import 'package:health_tracking_and_nutritio_app/core/database/cache/cache_helper.dart';
import 'package:health_tracking_and_nutritio_app/features/auth/presentation/auth_cubit/cubit/auth_cubit.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerSingleton<CacheHelper>(CacheHelper());
  getIt.registerSingleton<AuthCubit>(AuthCubit());
}
