import 'package:flutter/material.dart';

class MoodCheckScreen extends StatefulWidget {
  @override
  _MoodCheckScreenState createState() => _MoodCheckScreenState();
}

class _MoodCheckScreenState extends State<MoodCheckScreen> {
  double mood = 5;

  String getMoodSuggestion(double mood) {
    if (mood <= 2) {
      return """
Very Low Mood 🧠

• Take slow deep breaths (4-7-8 technique)
• Drink water and rest
• Write your thoughts down
• Avoid isolating yourself
• Talk to someone you trust

You are not alone.
""";
    } else if (mood <= 5) {
      return """
Low to Moderate Mood ⚖️

• Go for a short walk
• Reduce screen time
• Do light stretching
• Journal your thoughts
• Take a small break from stress

Small steps matter.
""";
    } else if (mood <= 7) {
      return """
Stable Mood 🙂

• Keep your routine consistent
• Stay productive
• Sleep well
• Avoid unnecessary stress

You are doing okay.
""";
    } else {
      return """
Great Mood 😄

• Help someone today
• Stay active
• Practice gratitude
• Work on your goals

Keep the positive energy going.
""";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daily Mood Check")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "How are you feeling today?",
              style: TextStyle(fontSize: 18),
            ),

            SizedBox(height: 20),

            Slider(
              value: mood,
              min: 0,
              max: 10,
              divisions: 10,
              label: mood.toString(),
              onChanged: (value) {
                setState(() {
                  mood = value;
                });
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              child: Text("Get Mental Insight"),
              onPressed: () {
                String suggestion = getMoodSuggestion(mood);

                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text("Your Mental Insight"),
                    content: SingleChildScrollView(
                      child: Text(suggestion),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text("Close"),
                      )
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}