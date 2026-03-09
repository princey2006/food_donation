import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/donation_service.dart';
import 'screens/register_page.dart';
import 'screens/login_page.dart';
import 'screens/donor_dashboard.dart';
import 'screens/receiver_dashboard.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => DonationService(),
      child: const AnnadaanApp(),
    ),
  );
}

class AnnadaanApp extends StatelessWidget {
  const AnnadaanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ANNADAAN',
      theme: AppTheme.lightTheme,
      initialRoute: '/register',
      routes: {
        '/register': (_) => const RegisterPage(),
        '/login': (_) => const LoginPage(),
        '/donor': (_) => const DonorDashboard(),
        '/receiver': (_) => const ReceiverDashboard(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
