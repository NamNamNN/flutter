class Item {
  final String id;
  final String name;
  final String supplierId;
  int quantity;
  double price;

  Item({
    required this.id,
    required this.name,
    required this.supplierId,
    required this.quantity,
    required this.price,
  });

  Item copyWith({
    String? name,
    String? supplierId,
    int? quantity,
    double? price,
  }) {
    return Item(
      id: id,
      name: name ?? this.name,
      supplierId: supplierId ?? this.supplierId,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
    );
  }
}
