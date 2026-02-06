import 'package:crypto_tracker/screens/submission_screen.dart';
import 'package:flutter/material.dart';

class PremiumPlanScreen extends StatelessWidget {
  const PremiumPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "Premium Plan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [
          Colors.red,
          Color.fromARGB(255, 188, 51, 42),
          Color.fromARGB(255, 122, 33, 27),
          Color.fromARGB(255, 70, 19, 15),
          Colors.black,
          Colors.black,
          Colors.black
        ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 120,
              ),
              const Text(
                "Why Choose Premium?",
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
              ),
              const SizedBox(height: 10),
              const Text(
                "With our premium plan, you get real-time cryptocurrency updates and alerts when you pin a coin. Unlike the free version, which shows only daily prices, premium users receive instant updates whenever prices change.",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Text(
                "Premium Features:",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text(
                "• Real-time cryptocurrency price updates.",
                style: TextStyle(color: Colors.white),
              ),
              const Text(
                "• Personalized notifications when pinned coins change.",
                style: TextStyle(color: Colors.white),
              ),
              const Text(
                "• Exclusive access to advanced analytics.",
                style: TextStyle(color: Colors.white),
              ),
              const Text(
                "• No ads, a seamless experience.",
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Text(
                "Pricing:",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text(
                "\$9.99 per month or \$99.99 per year.",
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Text(
                "Why fill the form?",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text(
                "When you fill out the form, our team will send you a private application where you can log in, complete the payment, and start using premium features immediately.",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FormScreen()),
                    );
                  },
                  child: const Text(
                    "Agree & Continue",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
