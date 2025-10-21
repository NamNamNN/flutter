class Customer {
  final String id;
  final String name;
  final String address;
  final String phone;
  double totalSpent; // Tổng tiền đã mua hàng

  Customer({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    this.totalSpent = 0,
  });

  Customer copyWith({
    String? name,
    String? address,
    String? phone,
    double? totalSpent,
  }) {
    return Customer(
      id: id,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      totalSpent: totalSpent ?? this.totalSpent,
    );
  }
}
