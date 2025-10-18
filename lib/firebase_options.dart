import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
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
    apiKey: 'AIzaSyC9IKiaXk_2SmsrcyudC7fv1WVPpnx1nCw',
    appId: '1:863377552553:web:876b02c55af622be6865b8',
    messagingSenderId: '863377552553',
    projectId: 'la-huerta-de-ana-abd3f',
    authDomain: 'la-huerta-de-ana-abd3f.firebaseapp.com',
    storageBucket: 'la-huerta-de-ana-abd3f.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC9IKiaXk_2SmsrcyudC7fv1WVPpnx1nCw',
    appId: '1:863377552553:web:876b02c55af622be6865b8',
    messagingSenderId: '863377552553',
    projectId: 'la-huerta-de-ana-abd3f',
    authDomain: 'la-huerta-de-ana-abd3f.firebaseapp.com',
    databaseURL: 'https://tu-proyecto-test.firebaseio.com',
    storageBucket: 'la-huerta-de-ana-abd3f.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC9IKiaXk_2SmsrcyudC7fv1WVPpnx1nCw',
    appId: '1:863377552553:web:876b02c55af622be6865b8',
    messagingSenderId: '863377552553',
    projectId: 'la-huerta-de-ana-abd3f',
    authDomain: 'la-huerta-de-ana-abd3f.firebaseapp.com',
    storageBucket: 'la-huerta-de-ana-abd3f.firebasestorage.app',
    iosBundleId: 'com.example.examen',
  );
}