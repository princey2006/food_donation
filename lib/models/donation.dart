class Donation {
  final String id;
  final String donorName;
  final String address;
  final String foodDescription;
  final String quantity;
  final String phone;
  final String expireDate;
  bool accepted;
  String? message;

  Donation({
    required this.id,
    required this.donorName,
    required this.address,
    required this.foodDescription,
    required this.quantity,
    required this.phone,
    required this.expireDate,
    this.accepted = false,
    this.message,
  });
}
