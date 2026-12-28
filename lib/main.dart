import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'config/event_config.dart';
import 'data/repositories/invitation_repository.dart';
import 'data/services/invitation_storage_service.dart';
import 'firebase_options.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/features/home/views/invitation_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool firebaseReady = false;
  FirebaseFirestore? firestore;

  if (DefaultFirebaseOptions.isConfigured) {
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.web);
      firestore = FirebaseFirestore.instance;
      firebaseReady = true;
    } catch (e) {
      debugPrint('Firebase no pudo iniciarse; no se guardarán datos: $e');
    }
  }

  final storageService = InvitationStorageService(
    useFirestore: firebaseReady,
    firestore: firestore,
  );
  final repository = InvitationRepository(storageService: storageService);

  runApp(CumpleAlejandroApp(repository: repository));
}

class CumpleAlejandroApp extends StatefulWidget {
  const CumpleAlejandroApp({super.key, required this.repository});

  final InvitationRepository repository;

  @override
  State<CumpleAlejandroApp> createState() => _CumpleAlejandroAppState();
}

class _CumpleAlejandroAppState extends State<CumpleAlejandroApp> {
  @override
  void dispose() {
    widget.repository.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Los ${EventConfig.age} de ${EventConfig.honoreeName}',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkSummer(),
      home: InvitationPage(repository: widget.repository),
    );
  }
}
