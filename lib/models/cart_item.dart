class CartItem {
  final String id;
  final String title;
  final String brand;
  final String assetPath;
  final String price;
  final int quantity;
  final String? selectedColor;
  final String? selectedStorage;

  CartItem({
    required this.id,
    required this.title,
    required this.brand,
    required this.assetPath,
    required this.price,
    this.quantity = 1,
    this.selectedColor,
    this.selectedStorage,
  });

  CartItem copyWith({
    String? id,
    String? title,
    String? brand,
    String? assetPath,
    String? price,
    int? quantity,
    String? selectedColor,
    String? selectedStorage,
  }) {
    return CartItem(
      id: id ?? this.id,
      title: title ?? this.title,
      brand: brand ?? this.brand,
      assetPath: assetPath ?? this.assetPath,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedStorage: selectedStorage ?? this.selectedStorage,
    );
  }

  double get numericPrice {
    // Extract first price from range like "$399 - $599" -> 399
    final priceStr = price.replaceAll('\$', '').split(' - ')[0];
    return double.tryParse(priceStr) ?? 0.0;
  }

  double get totalPrice {
    return numericPrice * quantity;
  }
}

