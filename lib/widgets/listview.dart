import 'package:crypto_tracker/model/cryptoModel.dart';
import 'package:crypto_tracker/screens/details_screen.dart';
import 'package:flutter/material.dart';

class CryptoTile extends StatelessWidget {
  final Crypto coin;

  CryptoTile({required this.coin});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(coin.imageUrl, width: 40),
      title: Text(
        coin.name,
        style: const TextStyle(color: Colors.white),
      ),
      subtitle: Text("Rank: ${coin.marketCapRank}"),
      trailing: Text(
        "\$${coin.price.toStringAsFixed(2)}",
        style: const TextStyle(color: Colors.white),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CryptoDetailsScreen(crypto: coin)),
        );
      },
    );
  }
}
