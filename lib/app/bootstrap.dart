import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:farm2fork_mobile/firebase_options.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase powers authentication (Google + email/password) and FCM.
  // Local test runs only:
  // --dart-define=FIREBASE_AUTH_EMULATOR_HOST=127.0.0.1:9199
  const emulator = String.fromEnvironment('FIREBASE_AUTH_EMULATOR_HOST');
  var options = DefaultFirebaseOptions.currentPlatform;
  if (emulator.isNotEmpty) {
    // A throwaway `demo-` project, so nothing can reach the real one.
    options = options.copyWith(
      projectId: 'demo-farm2fork',
      apiKey: 'AIzaSyQaLocalEmulatorOnlyKey00000000000',
    );
  }
  await Firebase.initializeApp(options: options);
  if (emulator.isNotEmpty) {
    if (kReleaseMode) {
      throw StateError(
        'The Firebase Auth emulator is not allowed in release builds.',
      );
    }
    final parts = emulator.split(':');
    await FirebaseAuth.instance.useAuthEmulator(
      parts.first,
      int.parse(parts.last),
    );
  }
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
}
