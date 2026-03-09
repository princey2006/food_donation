import 'package:flutter/material.dart';
import 'screens/register_page.dart';
import 'screens/login_page.dart';
import 'screens/donor_dashboard.dart';
import 'screens/receiver_dashboard.dart';
import 'theme/app_theme.dart';

class AnnadaanApp extends StatelessWidget {
  const AnnadaanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ANNADAAN',
      theme: AppTheme.light(),
      initialRoute: '/',
      routes: {
        '/': (_) => const RegisterPage(),       // First page: register/login
        '/login': (_) => const LoginPage(),     // Email/password + choose role
        '/donor': (_) => const DonorDashboard(),    // Donor dashboard
        '/receiver': (_) => const ReceiverDashboard(), // Receiver dashboard
      },
    );
  }
}
