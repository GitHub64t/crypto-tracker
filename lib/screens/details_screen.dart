import 'package:flutter/material.dart';
import '../model/cryptoModel.dart';

class CryptoDetailsScreen extends StatelessWidget {
  final Crypto crypto;

  CryptoDetailsScreen({required this.crypto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back),
            color: Colors.white,
          ),
          title: Text(crypto.name,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white)),
          backgroundColor: Colors.black),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Image.network(crypto.imageUrl, width: 120, height: 120),
                  const SizedBox(height: 10),
                  Text(
                    crypto.symbol.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 129, 121, 44)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            buildDetailRow(
                "Current Price", "\$${crypto.price.toStringAsFixed(2)}"),
            buildDetailRow(
                "Price Change (24h)", "${crypto.change.toStringAsFixed(2)}%",
                color: crypto.change >= 0 ? Colors.green : Colors.red),
            buildDetailRow("24h High", "\$${crypto.high24h.toStringAsFixed(2)}",
                color: Colors.green),
            buildDetailRow("24h Low", "\$${crypto.low24h.toStringAsFixed(2)}",
                color: Colors.red),
            buildDetailRow(
                "All-Time High", "\$${crypto.ath.toStringAsFixed(2)}"),
            buildDetailRow(
                "All-Time Low", "\$${crypto.atl.toStringAsFixed(2)}"),
            buildDetailRow("ATH Change %",
                "${crypto.athChangePercentage.toStringAsFixed(2)}%"),
            buildDetailRow("ATL Change %",
                "${crypto.atlChangePercentage.toStringAsFixed(2)}%"),
            buildDetailRow(
                "Market Cap", "\$${crypto.marketCap.toStringAsFixed(2)}"),
            buildDetailRow("Market Cap Rank", "#${crypto.marketCapRank}"),
            buildDetailRow("Circulating Supply",
                crypto.circulatingSupply.toStringAsFixed(2)),
            buildDetailRow(
                "Total Supply", crypto.totalSupply.toStringAsFixed(2)),
          ],
        ),
      ),
    );
  }

  Widget buildDetailRow(String label, String value,
      {Color color = Colors.grey}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Color.fromARGB(255, 255, 255, 255)),
          ),
          Text(
            value,
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: color),
          ),
        ],
      ),
    );
  }
}
