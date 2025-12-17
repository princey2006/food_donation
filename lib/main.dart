import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/donation_service.dart';
import 'screens/login_page.dart';
import 'screens/donor_dashboard.dart';
import 'screens/receiver_dashboard.dart';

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
      debugShowCheckedModeBanner: false,
      title: 'Annadaan',
      home: LoginPage(), // ❌ NOT const
      routes: {
        '/donor': (_) => DonorDashboard(),
        '/receiver': (_) => ReceiverDashboard(),
      },
    );
  }
}
