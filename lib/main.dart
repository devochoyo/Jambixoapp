import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/dashboard.dart';
import 'admob_service.dart';
import 'analytics_service.dart';
import 'firebase_options.dart';
import 'purchase_service.dart';
import 'theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Enable edge-to-edge: transparent status bar
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  // Firebase must be initialized before anything else
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize AdMob in the background to avoid blocking the main thread during startup
  AdmobService.initialize();

  // Initialize IAP service (loads cached purchase status + restores from Play)
  await PurchaseService.instance.initialize();

  runApp(const JambixoApp());
}

class JambixoApp extends StatelessWidget {
  const JambixoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jambixo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: JX.fontFamily,
        fontFamilyFallback: const ['Roboto'],
        primaryColor: JX.green,
        scaffoldBackgroundColor: JX.bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: JX.green,
          primary: JX.green,
        ),
        useMaterial3: true,
      ),
      // Every Navigator screen push is automatically logged as screen_view
      navigatorObservers: [AnalyticsService.observer],
      home: const DashboardScreen(),
    );
  }
}
