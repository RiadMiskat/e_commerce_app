import 'package:e_commerce/app/app.dart';
import 'package:e_commerce/app/utils/app_version_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';
// Import the generated file
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(

  );
//frameork error
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
 //
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  AppVersionService.getCurrentAppVersion();
  runApp(const CraftyBay());
}




// options: DefaultFirebaseOptions.currentPlatform,

