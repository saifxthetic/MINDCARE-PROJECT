import 'package:flutter/material.dart';
import 'resource_detail_screen.dart';

class ResourceListScreen extends StatelessWidget {

  final List<Map<String, String>> resources = [
    {
      "title": "Stress Relief",
      "desc": "Learn how to manage stress effectively",
      "content": """
Stress is a normal part of life, but too much can affect your mental health.

Try these:
• Deep breathing (4-4-6 method)
• Take short breaks
• Exercise regularly
• Talk to someone you trust

Tip:
Break problems into smaller steps.
"""
    },

    {
      "title": "Better Sleep",
      "desc": "Improve your sleep quality",
      "content": """
Sleep improves both mental and physical health.

Improve it by:
• Fixed sleep schedule
• Avoid phone before bed
• Keep room dark and quiet
• Avoid caffeine late

Tip:
Relax your mind instead of forcing sleep.
"""
    },

    {
      "title": "Focus & Study",
      "desc": "Boost your concentration",
      "content": """
To improve focus:

• Use Pomodoro (25 min study + 5 min break)
• Remove distractions
• Study in clean environment
• Set small goals

Tip:
Consistency > Motivation
"""
    },

    {
      "title": "Motivation",
      "desc": "Stay consistent and productive",
      "content": """
Motivation is temporary — discipline lasts.

Try:
• Set small goals
• Track progress
• Celebrate small wins
• Avoid comparison

Tip:
Start first, motivation follows.
"""
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mental Health Resources 📚")),

      body: ListView.builder(
        itemCount: resources.length,
        itemBuilder: (context, index) {

          final resource = resources[index];

          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(resource['title']!),

              // 👇 still using desc for preview (this is correct)
              subtitle: Text(resource['desc']!),

              trailing: Icon(Icons.arrow_forward_ios),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ResourceDetailScreen(
                      title: resource['title']!,
                      content: resource['content']!, // ✅ FIXED
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}