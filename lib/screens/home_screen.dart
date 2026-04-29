import 'package:flutter/material.dart';
import 'mood_check_screen.dart';
import 'resource_list_screen.dart';
import 'mental_notes_screen.dart';
import 'quote_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MindCare Dashboard")),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          ElevatedButton(
            child: Text("Daily Mood Check"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MoodCheckScreen()),
              );
            },
          ),

          SizedBox(height: 10),

          ElevatedButton(
            child: Text("Mental Notes 📝"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MentalNotesScreen()),
              );
            },
          ),

          SizedBox(height: 10),

          ElevatedButton(
            child: Text("Resources"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ResourceListScreen()),
              );
            },
          ),

          SizedBox(height: 10),

          ElevatedButton(
            child: Text("Quote of the Day 🌿"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => QuoteScreen()),
              );
            },
          ),

        ],
      ),
    );
  }
}