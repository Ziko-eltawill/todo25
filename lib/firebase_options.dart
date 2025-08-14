import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'your-api-key-here',
    appId: 'your-app-id-here',
    messagingSenderId: 'your-sender-id-here',
    projectId: 'your-project-id-here',
    authDomain: 'your-project-id-here.firebaseapp.com',
    storageBucket: 'your-project-id-here.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDfcfU-YvDvhH-25rsN6QYxPa0u5DqHU18',
    appId: '1:40022198350:android:c53cc6db7b25cef513db1f',
    messagingSenderId: '40022198350',
    projectId: 'todo25-app',
    storageBucket: 'todo25-app.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'your-api-key-here',
    appId: 'your-app-id-here',
    messagingSenderId: 'your-sender-id-here',
    projectId: 'your-project-id-here',
    storageBucket: 'your-project-id-here.appspot.com',
    iosBundleId: 'com.example.todo25',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'your-api-key-here',
    appId: 'your-app-id-here',
    messagingSenderId: 'your-sender-id-here',
    projectId: 'your-project-id-here',
    storageBucket: 'your-project-id-here.appspot.com',
    iosBundleId: 'com.example.todo25',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'your-api-key-here',
    appId: 'your-app-id-here',
    messagingSenderId: 'your-sender-id-here',
    projectId: 'your-project-id-here',
    storageBucket: 'your-project-id-here.appspot.com',
  );
}
