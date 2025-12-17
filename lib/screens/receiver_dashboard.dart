import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/donation_service.dart';

class ReceiverDashboard extends StatelessWidget {
  ReceiverDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<DonationService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Receiver Dashboard')),
      body: ListView(
        children: service.donations
            .where((d) => !d.accepted)
            .map(
              (d) => ListTile(
            title: Text(d.foodDescription),
            trailing: ElevatedButton(
              onPressed: () {
                service.acceptDonation(d.id);
              },
              child: const Text('Accept'),
            ),
          ),
        )
            .toList(),
      ),
    );
  }
}
