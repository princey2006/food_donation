class Donation {
  final String id;
  final String donorName;
  final String address;
  final String foodDescription;
  final String ngo;
  final String phone;
  bool accepted;

  Donation({
    required this.id,
    required this.donorName,
    required this.address,
    required this.foodDescription,
    required this.ngo,
    required this.phone,
    this.accepted = false,
  });
}
