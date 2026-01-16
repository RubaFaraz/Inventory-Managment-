class Item {
  String id;
  String name;
  String category;
  int quantity;
  double price;

  Item({
    required this.id,
    required this.name,
    required this.category,
    required this.quantity,
    required this.price,
  });

  Map<String, dynamic> toMap() => {
    'name': name,
    'category': category,
    'quantity': quantity,
    'price': price,
  };

  factory Item.fromMap(Map<String, dynamic> map, String id) {
    return Item(
      id: id,
      name: map['name'],
      category: map['category'],
      quantity: map['quantity'],
      price: (map['price'] as num).toDouble(),
    );
  }
}
