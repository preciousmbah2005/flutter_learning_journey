class Product {
  final String name;
  final double price;

  const Product(this.name, this.price);        // const constructor

  double get priceWithTax => price * 1.1;    // getter

  String describe() => '$name costs $price'; // method
}

Future<String> loadMessage() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Done waiting!';
}

void main() async {
  const laptop = Product('Laptop', 999.99);
  print(laptop.priceWithTax);        // no parentheses for a getter
  print(laptop.describe());          // parentheses for a method
  print(await loadMessage());        // waits 1 second first
}