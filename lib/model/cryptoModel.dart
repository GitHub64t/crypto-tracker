
class Crypto {
  final String id;
  final String name;
  final String symbol;
  final double price;
  final double change;
  final double high24h;
  final double low24h;
  final double ath;
  final double atl;
  final double marketCap;
  final double athChangePercentage;
  final double atlChangePercentage;
  final double circulatingSupply;
  final double totalSupply;
  final String imageUrl;
  final int marketCapRank;

  Crypto({
    required this.id,
    required this.name,
    required this.symbol,
    required this.price,
    required this.change,
    required this.high24h,
    required this.low24h,
    required this.ath,
    required this.atl,
    required this.marketCap,
    required this.athChangePercentage,
    required this.atlChangePercentage,
    required this.circulatingSupply,
    required this.totalSupply,
    required this.imageUrl,
    required this.marketCapRank,
  });

  factory Crypto.fromJson(Map<String, dynamic> json) {
    return Crypto(
      id: json['id'],
      name: json['name'],
      symbol: json['symbol'],
      price: json['current_price'].toDouble(),
      change: json['price_change_percentage_24h'].toDouble(),
      high24h: json['high_24h'].toDouble(),
      low24h: json['low_24h'].toDouble(),
      ath: json['ath'].toDouble(),
      atl: json['atl'].toDouble(),
      marketCap: json['market_cap'].toDouble(),
      athChangePercentage: json['ath_change_percentage'].toDouble(),
      atlChangePercentage: json['atl_change_percentage'].toDouble(),
      circulatingSupply: json['circulating_supply'].toDouble(),
      totalSupply: json['total_supply']?.toDouble() ?? 1.0,
      imageUrl: json['image'],
      marketCapRank: json['market_cap_rank'],
    );
  }
}

