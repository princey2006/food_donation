import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/donation.dart';

class DonationService extends ChangeNotifier {
  final List<Donation> _donations = [];
  final _uuid = const Uuid();

  List<Donation> get donations => List.unmodifiable(_donations);

  void addDonation({
    required String donorName,
    required String address,
    required String foodDescription,
    required String quantity,
    required String phone,
    required String expireDate,
  }) {
    final newDonation = Donation(
      id: _uuid.v4(),
      donorName: donorName,
      address: address,
      foodDescription: foodDescription,
      quantity: quantity,
      phone: phone,
      expireDate: expireDate,
    );
    _donations.add(newDonation);
    notifyListeners();
  }

  void acceptDonation(String donationId, String message) {
    final idx = _donations.indexWhere((d) => d.id == donationId);
    if (idx == -1) return;
    _donations[idx].accepted = true;
    _donations[idx].message = message;
    notifyListeners();
  }
}
