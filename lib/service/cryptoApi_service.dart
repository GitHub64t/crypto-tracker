import 'dart:convert';
import 'package:crypto_tracker/model/cryptoModel.dart';
import 'package:http/http.dart' as http;


class CryptoRepository {
  final String _apiUrl =
      "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=100&page=1&sparkline=false";

  Future<List<Crypto>> fetchCryptos() async {
    final response = await http.get(Uri.parse(_apiUrl));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Crypto.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load cryptocurrency data");
    }
  }
}








