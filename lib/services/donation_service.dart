import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/donation.dart';

class DonationService extends ChangeNotifier {
  final List<Donation> _donations = [];
  final Uuid _uuid = const Uuid();

  List<Donation> get donations => List.unmodifiable(_donations);

  void addDonation({
    required String donorName,
    required String address,
    required String foodDescription,
    required String ngo,
    required String phone,
  }) {
    final donation = Donation(
      id: _uuid.v4(),
      donorName: donorName,
      address: address,
      foodDescription: foodDescription,
      ngo: ngo,
      phone: phone,
    );

    _donations.add(donation);
    notifyListeners();
  }

  void acceptDonation(String donationId) {
    final index = _donations.indexWhere((d) => d.id == donationId);
    if (index == -1) return;

    _donations[index].accepted = true;
    notifyListeners();
  }
}
