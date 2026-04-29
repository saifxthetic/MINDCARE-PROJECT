import 'package:flutter/material.dart';

class MentalNotesScreen extends StatefulWidget {
  @override
  _MentalNotesScreenState createState() => _MentalNotesScreenState();
}

class _MentalNotesScreenState extends State<MentalNotesScreen> {
  TextEditingController noteController = TextEditingController();

  String selectedCategory = "General";
  String selectedMood = "🙂 Neutral";

  List<Map<String, String>> notes = [];

  final List<String> categories = [
    "General",
    "Study",
    "Stress",
    "Life",
    "Self Reflection"
  ];

  final List<String> moods = [
    "😄 Happy",
    "🙂 Neutral",
    "😔 Sad",
    "😟 Stressed",
    "🔥 Motivated"
  ];

  final List<String> quickPrompts = [
    "What made me feel good today?",
    "What is stressing me right now?",
    "One thing I learned today is...",
    "What do I want to improve?",
    "What am I grateful for today?"
  ];

  void addNote() {
    String text = noteController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      notes.insert(0, {
        "text": text,
        "category": selectedCategory,
        "mood": selectedMood,
      });

      noteController.clear();
    });
  }

  void deleteNote(int index) {
    setState(() {
      notes.removeAt(index);
    });
  }

  void fillPrompt(String prompt) {
    setState(() {
      noteController.text = prompt;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mental Notes 🧠")),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            // 🧠 QUICK PROMPTS SECTION
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: quickPrompts.map((prompt) {
                  return Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: ActionChip(
                      label: Text(prompt),
                      onPressed: () => fillPrompt(prompt),
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 10),

            // TEXT FIELD
            TextField(
              controller: noteController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Write your thoughts here...",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            // CATEGORY DROPDOWN
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                DropdownButton<String>(
                  value: selectedCategory,
                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value!;
                    });
                  },
                  items: categories.map((cat) {
                    return DropdownMenuItem(
                      value: cat,
                      child: Text(cat),
                    );
                  }).toList(),
                ),

                DropdownButton<String>(
                  value: selectedMood,
                  onChanged: (value) {
                    setState(() {
                      selectedMood = value!;
                    });
                  },
                  items: moods.map((mood) {
                    return DropdownMenuItem(
                      value: mood,
                      child: Text(mood),
                    );
                  }).toList(),
                ),
              ],
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: addNote,
              child: Text("Save Mental Note"),
            ),

            SizedBox(height: 10),

            // NOTES LIST
            Expanded(
              child: notes.isEmpty
                  ? Center(
                child: Text(
                  "No mental notes yet 🧠\nStart writing your thoughts",
                  textAlign: TextAlign.center,
                ),
              )
                  : ListView.builder(
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  final note = notes[index];

                  return Card(
                    margin: EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      title: Text(note["text"] ?? ""),
                      subtitle: Text(
                        "${note["category"]} • ${note["mood"]}",
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => deleteNote(index),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}