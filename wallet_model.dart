class Wallet {
  final String userId;
  int balanceCoins; // integer coins

  Wallet({required this.userId, required this.balanceCoins});

  factory Wallet.fromJson(Map<String, dynamic> j) => Wallet(
    userId: j['userId'] as String,
    balanceCoins: (j['balanceCoins'] as int),
  );

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'balanceCoins': balanceCoins,
  };
}
