import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/splash_screen.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/dashboard/screens/dashboard_screen.dart';
import 'features/deadlines/screens/deadline_manager_screen.dart';
import 'features/calmer/screens/calmer_screen.dart';
import 'features/focus/screens/focus_mode_screen.dart';
import 'features/profile/screens/profile_screen.dart';

// NOTE: Uncomment once Firebase is configured (see README > Firebase setup)
// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const StudentOSApp());
}

class StudentOSApp extends StatelessWidget {
  const StudentOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudentOS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/login': (_) => const LoginScreen(),
        '/signup': (_) => const LoginScreen(), // swap for a real SignupScreen
        '/dashboard': (_) => const DashboardScreen(),
        '/deadlines': (_) => const DeadlineManagerScreen(),
        '/calmer': (_) => const CalmerScreen(),
        '/focus': (_) => const FocusModeScreen(),
        '/profile': (_) => const ProfileScreen(),
      },
    );
  }
}
