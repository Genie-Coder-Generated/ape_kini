import 'dart:async';
import 'dart:io' show Platform;

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

Future<void> registerFirebaseAppChecker() async {
  try {
    if (kIsWeb) {
      // await FirebaseAppCheck.instance.activate(
        // webRecaptchaSiteKey: 'your-web-recaptcha-site-key', // Replace with real key
      // );
    } else if (Platform.isAndroid) {
      await FirebaseAppCheck.instance.activate(
        androidProvider: AndroidProvider.playIntegrity,
      );
    } else if (Platform.isIOS) {
      await FirebaseAppCheck.instance.activate(
        appleProvider: AppleProvider.appAttest,
      );
    }
  } catch (e, stackTrace) {
    debugPrint(
      'registerFirebaseAppChecker | error: $e \nstack trace: $stackTrace',
    );
  }
}
