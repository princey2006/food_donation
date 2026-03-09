import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/donation_service.dart';
import '../models/donation.dart';

class DonorDashboard extends StatelessWidget {
  const DonorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final foodController = TextEditingController();
    final quantityController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();
    final expireController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Donor Dashboard')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  TextField(
                    controller: foodController,
                    decoration: const InputDecoration(labelText: 'Food Type'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: quantityController,
                    decoration: const InputDecoration(labelText: 'Quantity'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: phoneController,
                    decoration: const InputDecoration(labelText: 'Phone Number'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: addressController,
                    decoration: const InputDecoration(labelText: 'Address'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: expireController,
                    decoration: const InputDecoration(labelText: 'Expire Date'),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      if (foodController.text.isEmpty ||
                          quantityController.text.isEmpty ||
                          phoneController.text.isEmpty ||
                          addressController.text.isEmpty ||
                          expireController.text.isEmpty) return;

                      Provider.of<DonationService>(context, listen: false)
                          .addDonation(
                        donorName: 'Donor',
                        foodDescription: foodController.text,
                        quantity: quantityController.text,
                        phone: phoneController.text,
                        address: addressController.text,
                        expireDate: expireController.text,
                      );

                      foodController.clear();
                      quantityController.clear();
                      phoneController.clear();
                      addressController.clear();
                      expireController.clear();
                    },
                    child: const Text('Donate'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const Text('Donation List', style: TextStyle(fontSize: 18)),
            Consumer<DonationService>(
              builder: (_, service, __) => ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: service.donations.length,
                itemBuilder: (_, index) {
                  final donation = service.donations[index];
                  return Card(
                    color: donation.accepted ? Colors.green[100] : Colors.amber[100],
                    child: ListTile(
                      title: Text('${donation.foodDescription} (${donation.quantity})'),
                      subtitle: Text(
                          'Phone: ${donation.phone}\nAddress: ${donation.address}\nExpire: ${donation.expireDate}\nMessage: ${donation.message ?? ""}'),
                      trailing: donation.accepted
                          ? const Icon(Icons.check_circle, color: Colors.green)
                          : null,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
