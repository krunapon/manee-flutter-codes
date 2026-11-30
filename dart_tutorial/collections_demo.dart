class ShoppingCart {
  final List<String> items = [];
  final Map<String, double> prices = {};

  void addItem(String item, double price) {
    items.add(item);
    prices[item] = price;
  }

  double get totalPrice =>
      items.fold(0.0, (sum, item) => sum + (prices[item] ?? 0.0));
}

void main() {
  ShoppingCart sc = new ShoppingCart();
  ShoppingCart sc2 = new ShoppingCart();
  sc.addItem("Pen", 30);
  sc.addItem("Pencil", 10);
  print(sc.totalPrice);
  print(sc2.totalPrice);
}
