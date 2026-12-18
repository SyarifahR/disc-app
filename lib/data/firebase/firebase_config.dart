import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

abstract final class FirebaseConfig {
  static const String _apiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const String _androidApiKey = String.fromEnvironment(
    'FIREBASE_ANDROID_API_KEY',
  );
  static const String _projectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
  );
  static const String _senderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
  );
  static const String _webAppId = String.fromEnvironment('FIREBASE_WEB_APP_ID');
  static const String _androidAppId = String.fromEnvironment(
    'FIREBASE_ANDROID_APP_ID',
  );
  static const String _iosApiKey = String.fromEnvironment(
    'FIREBASE_IOS_API_KEY',
  );
  static const String _iosAppId = String.fromEnvironment('FIREBASE_IOS_APP_ID');
  static const String recaptchaSiteKey = String.fromEnvironment(
    'FIREBASE_RECAPTCHA_SITE_KEY',
  );
  static const String iosBundleId = 'my.norsyarifah.discApp';

  static bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static bool get _isIos =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  static String get _appId => _isAndroid
      ? _androidAppId
      : _isIos
      ? _iosAppId
      : _webAppId;

  static String get _key {
    final platformKey = _isAndroid
        ? _androidApiKey
        : _isIos
        ? _iosApiKey
        : '';
    return platformKey.isNotEmpty ? platformKey : _apiKey;
  }

  static bool get usesAppCheck => kIsWeb && recaptchaSiteKey.isNotEmpty;

  static bool get isConfigured =>
      (kIsWeb || _isAndroid || _isIos) &&
      _key.isNotEmpty &&
      _projectId.isNotEmpty &&
      _senderId.isNotEmpty &&
      _appId.isNotEmpty;

  static FirebaseOptions get options => FirebaseOptions(
    apiKey: _key,
    appId: _appId,
    messagingSenderId: _senderId,
    projectId: _projectId,
    authDomain: kIsWeb ? '$_projectId.firebaseapp.com' : null,
    storageBucket: '$_projectId.firebasestorage.app',
    iosBundleId: _isIos ? iosBundleId : null,
  );
}
