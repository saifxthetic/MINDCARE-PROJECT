import 'dart:math';
import 'package:flutter/material.dart';

class QuoteScreen extends StatefulWidget {
  @override
  _QuoteScreenState createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  final List<Map<String, String>> quotes = [
    {
      "quote": "You don’t have to be perfect, just consistent.",
      "author": "MindCare"
    },
    {
      "quote": "Small steps every day lead to big results.",
      "author": "Unknown"
    },
    {
      "quote": "Your mind is powerful — feed it positivity.",
      "author": "MindCare"
    },
    {
      "quote": "Difficult roads often lead to beautiful destinations.",
      "author": "Zig Ziglar"
    },
    {
      "quote": "It’s okay to rest, but don’t quit.",
      "author": "MindCare"
    },
    {
      "quote": "Healing takes time, and that’s perfectly fine.",
      "author": "Unknown"
    },
    {
      "quote": "You are stronger than you think.",
      "author": "MindCare"
    },
  ];

  late Map<String, String> todayQuote;

  @override
  void initState() {
    super.initState();
    generateQuote();
  }

  void generateQuote() {
    final random = Random();
    todayQuote = quotes[random.nextInt(quotes.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Quote of the Day 🌿"),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Icon(Icons.format_quote, size: 60, color: Colors.blue),

              SizedBox(height: 30),

              Text(
                "\"${todayQuote['quote']}\"",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              Text(
                "- ${todayQuote['author']}",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    generateQuote();
                  });
                },
                child: Text("New Quote"),
              )
            ],
          ),
        ),
      ),
    );
  }
}