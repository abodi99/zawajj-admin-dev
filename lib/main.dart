import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:zawajj/src/utils/helper/app_storage.dart';
import 'app.dart';
import 'src/repository_/authentication_repository/authentication_repository.dart';

Future<void> main() async {
 
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await Get.putAsync(() => Future.value(StorageService()));

    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyCfyJ10ZQVQVeRDH-yUx4m7ZVg7p08DXKU",
        authDomain: "zawajj-a038d.firebaseapp.com",
        projectId: "zawajj-a038d",
        storageBucket: "zawajj-a038d.firebasestorage.app",
        messagingSenderId: "547800278374",
        appId: "1:547800278374:web:8b6485f936ac7484d914a7",
        measurementId: "G-HM3SYE1KCQ",
      ),
    ).then((_) {
    Get.put(AuthenticationRepository());
  });
  



  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };



  // Get the initial locale from StorageService
  Locale initialLocale = StorageService.getInitialLocale();
  runApp(App(initialLocale: initialLocale));
}
