import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/theme/app_colors.dart';
import 'core/auth/auth_service.dart';
import 'core/database/database_provider.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/weighbridge/screens/weighbridge_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize database and seed data
  await DatabaseProvider().initialize();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Use a Future for initialization logic
  late Future<bool> _initialization;

  @override
  void initState() {
    super.initState();
    _initialization = _initApp();
  }

  Future<bool> _initApp() async {
    // Check for auto-login
    return await AuthService().tryAutoLogin();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weighbridge System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryOrange),
        scaffoldBackgroundColor: AppColors.veryLightGrey,
        useMaterial3: true,
        fontFamily: GoogleFonts.inter().fontFamily,
      ),
      home: FutureBuilder<bool>(
        future: _initialization,
        builder: (context, snapshot) {
          // While checking, show a loading screen (splash)
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // If auto-login successful, go to WeighbridgeScreen
          if (snapshot.data == true) {
            return const WeighbridgeScreen();
          }

          // Otherwise, go to LoginScreen
          return const LoginScreen();
        },
      ),
    );
  }
}
