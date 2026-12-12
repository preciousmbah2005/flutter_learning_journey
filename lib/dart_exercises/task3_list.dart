void main() {

  final prices = [100, 200, 300, 400, 500];

  print(prices.where((price) => price > 500).toList());
  print(prices.map((price) => price * 1.1).toList());
  print(prices.fold<int>(0, (sum, price) => sum + price));

}
