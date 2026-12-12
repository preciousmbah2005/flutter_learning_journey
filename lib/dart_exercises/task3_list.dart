void main() {

  final prices = [200, 400, 600, 800, 1000];

  print(prices.where((price) => price > 500).toList());
  print(prices.map((price) => (price * 1.1).toStringAsFixed(2)).toList());
  print(prices.fold<int>(0, (sum, price) => sum + price));

}
