class Product {
  final String name;
  final double price;
  final String category = 'Electronics'; // default value

  const Product(this.name, this.price);        // const constructor

  double get priceWithDiscount => price * 0.9;    // getter

  String describe() => '$name costs $price'; // method
}

Future<String> loadMessage() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Laptop is in stock!';
}

void main() async {
  const laptop = Product('Laptop', 999.99);
  print(laptop.priceWithDiscount);        // no parentheses for a getter
  print(laptop.describe());          // parentheses for a method
  print(await loadMessage());        // waits 1 second first
}