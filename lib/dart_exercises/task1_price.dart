String price({
  required double unit,
  required int quantity,
  double discount = 0.0,
}) {
  final total = unit * quantity * (1 - discount);
  return total.toStringAsFixed(2);
}

void main() {
  print(price(unit: 10.0, quantity: 2));
  print(price(unit: 10.0, quantity: 2, discount: 0.10));
  print(price(unit: 25.5, quantity: 3, discount: 0.20));
}
