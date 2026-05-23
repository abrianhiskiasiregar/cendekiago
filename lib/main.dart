import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const CendekiaGoApp());
}

class CendekiaGoApp extends StatelessWidget {
  const CendekiaGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CendekiaGo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          primary: AppColors.neonCyan,
          secondary: AppColors.neonBlue,
          surface: AppColors.cardBg,
          background: AppColors.darkBg,
        ),
        textTheme: GoogleFonts.poppinsTextTheme().apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
        scaffoldBackgroundColor: AppColors.darkBg,
      ),
      home: const SplashScreen(),
    );
  }
}

class AppColors {
  static const Color darkBg = Color(0xFF020B18);
  static const Color darkBg2 = Color(0xFF061222);
  static const Color navyBg = Color(0xFF0A1628);
  static const Color cardBg = Color(0xFF0D1F35);
  static const Color cardBg2 = Color(0xFF112740);
  static const Color neonCyan = Color(0xFF00E5FF);
  static const Color neonBlue = Color(0xFF1565FF);
  static const Color neonGreen = Color(0xFF00FF88);
  static const Color softBlue = Color(0xFF4FC3F7);
  static const Color accentPurple = Color(0xFF7C4DFF);
  static const Color textSecondary = Color(0xFF8BA4C0);
  static const Color textMuted = Color(0xFF4A6580);
  static const Color divider = Color(0xFF1A3050);
  static const Color success = Color(0xFF00FF88);
  static const Color warning = Color(0xFFFFB300);
  static const Color danger = Color(0xFFFF4F4F);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1565FF), Color(0xFF00E5FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bgGradient = LinearGradient(
    colors: [Color(0xFF020B18), Color(0xFF061222), Color(0xFF0A1628)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF0D1F35), Color(0xFF112740)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient greenGradient = LinearGradient(
    colors: [Color(0xFF00B09B), Color(0xFF00FF88)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFF7C4DFF), Color(0xFFE040FB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
