import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:health_tracking_and_nutritio_app/app/app.dart';
import 'package:health_tracking_and_nutritio_app/core/database/cache/cache_helper.dart';
import 'package:health_tracking_and_nutritio_app/core/functions/check_state_change.dart';
import 'package:health_tracking_and_nutritio_app/core/services/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "Your Api",
      appId: "Your AppId",
      messagingSenderId: '',
      projectId: "Your ID",
    ),
  );
  setupServiceLocator();
  await getIt<CacheHelper>().init();
  CheckStateChange();
  runApp(const App());
}
