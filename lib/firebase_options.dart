import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        return android;
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC6v7ycKSxQ3YUrTZOSElTWXed7EKTwnUA',
    appId: '1:921194261157:android:6811dcbc678599dd55bb4c',
    messagingSenderId: '921194261157',
    projectId: 'jambixo-c5d6f',
    storageBucket: 'jambixo-c5d6f.firebasestorage.app',
  );
}
