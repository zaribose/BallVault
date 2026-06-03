import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'screens/home/homescreen.dart';
import 'screens/detail/detailscreen.dart';
import 'screens/splash/splash_screen.dart'; // ✅ Import splash screen
import 'core/di/injection_container.dart' as di; // ✅ Import DI container

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase. For web, provide FirebaseOptions from your
  // Firebase console (replace the placeholders below).
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'YOUR_API_KEY',
        authDomain: 'YOUR_AUTH_DOMAIN',
        projectId: 'YOUR_PROJECT_ID',
        storageBucket: 'YOUR_STORAGE_BUCKET',
        messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
        appId: 'YOUR_APP_ID',
        measurementId: 'YOUR_MEASUREMENT_ID',
      ),
    );
  } else {
    await Firebase.initializeApp();
  }

  // ✅ Initialize dependency injection
  await di.initializeDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BallVault',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFF0B0B0D),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0B0B0D),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),

      // ✅ Start from the Splash Screen
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
      },

      // ✅ Dynamic route for DetailScreen
      onGenerateRoute: (settings) {
        if (settings.name == '/details') {
          final args = settings.arguments as String; // Tournament name
          return MaterialPageRoute(
            builder: (context) => DetailScreen(tournamentName: args),
          );
        }
        return null;
      },
    );
  }
}
