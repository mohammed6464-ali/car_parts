class CartItem {
  final String image;
  final String name;
  final String brand;
  final double price;
  int quantity;

  CartItem({
    required this.image,
    required this.name,
    required this.brand,
    required this.price,
    this.quantity = 1,
  });
}
