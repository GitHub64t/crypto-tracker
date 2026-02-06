import 'package:crypto_tracker/bloc/crypto_bloc.dart';
import 'package:crypto_tracker/bloc/crypto_event.dart';
import 'package:crypto_tracker/screens/ATHATLScreen.dart';
import 'package:crypto_tracker/screens/HighLowVolatilityScreen.dart';
import 'package:crypto_tracker/screens/MarketCapScreen.dart';
import 'package:crypto_tracker/screens/formDetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'top_performing_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {
      "title": "🔥 Top Performing Coins",
      "event": FetchTopPerformingCoins(),
      "screen": TopPerformingScreen(),
      "color": Colors.orange
    },
    {
      "title": "📉 High & Low Volatility",
      "event": FetchHighLowVolatilityCoins(),
      "screen": const HighLowVolatilityScreen(),
      "color": Colors.blue
    },
    {
      "title": "🏆 ATH & ATL Leaders",
      "event": FetchATHATLCoins(),
      "screen": const Athatlscreen(),
      "color": Colors.purple
    },
    {
      "title": "💰 Market Cap Categorization",
      "event": FetchMarketCapCoins(),
      "screen": Marketcapscreen(),
      "color": Colors.green
    },
    {
      "title": "Get a Premium Account",
      "screen":
          const PremiumPlanScreen(), // Removed event as it's not needed here
      "color": Colors.red
    },
  ];

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "Crypto Tracker",
          style: TextStyle(
              color: Color.fromARGB(255, 76, 255, 181),
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return GestureDetector(
                    onTap: () {
                      if (category.containsKey("event")) {
                        BlocProvider.of<CryptoBloc>(context)
                            .add(category["event"]);
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => category["screen"]),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          colors: [
                            category["color"].withOpacity(0.8),
                            Colors.black
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          category["title"],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
