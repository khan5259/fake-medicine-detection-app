import 'package:fake_medicine_detection_app/core/constants/app_constants.dart';
import 'package:fake_medicine_detection_app/core/theme/app_theme.dart';
import 'package:fake_medicine_detection_app/features/splash/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  // WidgetsBinding must be initialized before running the app
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive for local storage (guest scan history, settings, etc.)
  await Hive.initFlutter();

  // Run the app with Riverpod for state management
  runApp(
    const ProviderScope(
      child: FakeMedicineApp(),
    ),
  );
}

/// Main application widget
class FakeMedicineApp extends ConsumerWidget {
  const FakeMedicineApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      locale: const Locale('en', 'US'), // Default to English; Urdu can be switched
      supportedLocales: const [
        Locale('en', 'US'), // English
        Locale('ur', 'PK'), // Urdu
      ],
      home: const SplashScreen(),
    );
  }
}