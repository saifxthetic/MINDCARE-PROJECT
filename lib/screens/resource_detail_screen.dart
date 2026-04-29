import 'package:flutter/material.dart';

class ResourceDetailScreen extends StatelessWidget {
  final String title;
  final String content; // 🔥 changed from desc → content

  ResourceDetailScreen({
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView( // ✅ allows long content
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 📌 Title
              Text(
                title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              // 📖 Content
              Text(
                content,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5, // better readability
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}