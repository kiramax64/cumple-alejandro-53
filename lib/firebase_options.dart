import 'package:firebase_core/firebase_core.dart';

/// Configuración de Firebase Web.
///
/// Valores provistos durante el build con `--dart-define` desde las variables
/// de entorno de Vercel. No se incluyen credenciales de proyecto en el repo.
class DefaultFirebaseOptions {
  static const String _apiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const String _appId = String.fromEnvironment('FIREBASE_APP_ID');
  static const String _messagingSenderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
  );
  static const String _projectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: _apiKey,
    appId: _appId,
    messagingSenderId: _messagingSenderId,
    projectId: _projectId,
    authDomain: '$_projectId.firebaseapp.com',
    storageBucket: '$_projectId.firebasestorage.app',
  );

  static bool get isConfigured {
    return _apiKey.isNotEmpty &&
        _projectId.isNotEmpty &&
        _appId.isNotEmpty &&
        _messagingSenderId.isNotEmpty;
  }
}
