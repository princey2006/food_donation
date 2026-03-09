import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/donation_service.dart';
import '../models/donation.dart';

class ReceiverDashboard extends StatelessWidget {
  const ReceiverDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final messageController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Receiver Dashboard')),
      body: Consumer<DonationService>(
        builder: (_, service, __) => ListView.builder(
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
                    : SizedBox(
                  width: 120,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: messageController,
                          decoration: const InputDecoration(hintText: 'Message'),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.check),
                        onPressed: () {
                          Provider.of<DonationService>(context, listen: false)
                              .acceptDonation(donation.id, messageController.text);
                          messageController.clear();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
