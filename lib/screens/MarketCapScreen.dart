import 'package:crypto_tracker/widgets/listview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/crypto_bloc.dart';
import '../bloc/crypto_state.dart';

class Marketcapscreen extends StatelessWidget {
  const Marketcapscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(children: [
        Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [
            Color.fromARGB(255, 90, 208, 94),
            Color.fromARGB(255, 36, 82, 37),
            Color.fromARGB(255, 0, 0, 0)
          ], end: Alignment.bottomCenter, begin: Alignment.topCenter)),
          child: Column(children: [
            const SizedBox(
              height: 60,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    )),
                const Text("Crypto Tracker",
                    style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        decoration: TextDecoration.none)),
                const SizedBox(
                  width: 50,
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              decoration: const BoxDecoration(color: Colors.transparent),
              height: 120,
              width: 370,
              child: Row(
                children: [
                  Container(
                    height: 90,
                    width: 90,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.all(Radius.circular(90)),
                    ),
                    child: const CircleAvatar(
                      backgroundImage:
                          AssetImage("asset/images/tradelogo.jpeg"),
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Market Cap Categorization",
                        style: TextStyle(
                            color: Colors.white,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.bold,
                            fontSize: 18),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ]),
        ),
        Expanded(
          child: BlocBuilder<CryptoBloc, CryptoState>(
            builder: (context, state) {
              if (state is CryptoLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is CryptoLoaded) {
                return ListView.builder(
                  itemCount: state.cryptos.length,
                  itemBuilder: (context, index) =>
                      CryptoTile(coin: state.cryptos[index]),
                );
              } else {
                return const Center(child: Text("Failed to load data"));
              }
            },
          ),
        )
      ]),
    );
  }
}
