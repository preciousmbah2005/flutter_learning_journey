void main() {

  final prices = [100, 200, 300, 400, 500, 600, 700, 800, 900, 1000];

  print(prices.where((price) => price > 500).toList());
  print(prices.map((price) => price * 1.2).toList());
  print(prices.fold<int>(0, (sum, price) => sum + price));

}
