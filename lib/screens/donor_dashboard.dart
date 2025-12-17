import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/donation_service.dart';

class DonorDashboard extends StatelessWidget {
  DonorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<DonationService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Donor Dashboard')),
      body: ListView(
        children: service.donations
            .map(
              (d) => ListTile(
            title: Text(d.foodDescription),
            subtitle: Text(d.address),
          ),
        )
            .toList(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          service.addDonation(
            donorName: 'Test Donor',
            address: 'Test Address',
            foodDescription: 'Rice & Dal',
            ngo: 'Helping Hands',
            phone: '9999999999',
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
