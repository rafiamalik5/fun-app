import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const FunApp());
}

class Firebase {
  static Future<void> initializeApp() async {}
}

class FunApp extends StatelessWidget {
  const FunApp({super.key});

  @override
  Widget build(BuildContext context) {
    final color = const Color(0xFF6C63FF);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fun App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: color,
          brightness: Brightness.light,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
