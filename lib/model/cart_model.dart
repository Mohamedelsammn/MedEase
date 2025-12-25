class CartItem {
  final String id; // Unique ID of the product in Firestore
  final int quantity; // Add quantity attribute

  final String name;
  final String img;
  final double price;
  final String capacty;

  CartItem({
    required this.id,
    required this.quantity,
    required this.name,
    required this.img,
    required this.price,
    required this.capacty,
  });

  // Convert CartItem to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'img': img,
      'price': price,
      'capacity': capacty,
      'quantity': quantity,
    };
  }

  // Convert Map to CartItem
  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'],
      name: map['name'],
      img: map['img'],
      price: map['price'],
      capacty: map['capacity'],
      quantity: map['quantity'],
    );
  }
}

