class Supplier {
  final String id;
  final String name;
  final String address;
  final String phone;

  Supplier({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
  });

  Supplier copyWith({
    String? name,
    String? address,
    String? phone,
  }) {
    return Supplier(
      id: id,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
    );
  }
}
