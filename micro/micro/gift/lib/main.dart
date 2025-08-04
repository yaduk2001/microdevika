import 'package:flutter/material.dart';
import 'pages/welcome_page.dart';
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => const FirebaseOptions(
    apiKey: 'AIzaSyCQYB9q0Xj8RI3hUcnI_-x0e0AScpk8760',
    appId: '1:180529471567:android:6a4fd7fc0876bfcdc54a3a',
    messagingSenderId: '180529471567',
    projectId: 'gift-45279',
    storageBucket: 'gift-45279.firebasestorage.app',
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gift Recommender',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

