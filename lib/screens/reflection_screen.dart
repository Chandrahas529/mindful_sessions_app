import 'package:flutter/material.dart';
import 'package:mindful_sessions/models/journal_model.dart';
import 'package:mindful_sessions/models/session_model.dart';
import 'package:mindful_sessions/screens/journal_history_screen.dart';
import 'package:mindful_sessions/services/journal_service.dart';

class ReflectionScreen extends StatefulWidget {
  final SessionModel session;

  const ReflectionScreen({super.key, required this.session});

  @override
  State<ReflectionScreen> createState() => _ReflectionScreenState();
}

class _ReflectionScreenState extends State<ReflectionScreen> {

  final TextEditingController controller = TextEditingController();

  String selectedMood = "Calm";

  final List<String> moods = [
    "Calm",
    "Grounded",
    "Energized",
    "Sleepy"
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reflect & Journal"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "What is gently present with you right now?",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            /// JOURNAL INPUT
            TextField(
              controller: controller,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Write your thoughts...",
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// MOOD SELECTOR
            Wrap(
              spacing: 10,
              children: moods.map((mood) {

                final selected = selectedMood == mood;

                return ChoiceChip(
                  label: Text(mood),
                  selected: selected,
                  onSelected: (_) {
                    setState(() {
                      selectedMood = mood;
                    });
                  },
                );

              }).toList(),
            ),

            const Spacer(),

            /// SAVE BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {

                  final session = widget.session;
                  if (controller.text.trim().isEmpty) {

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please write something before saving"),
                      ),
                    );

                    return;
                  }

                  final journal = JournalModel(
                    title: session!.title,
                    mood: selectedMood,
                    note: controller.text.trim(),
                    date: DateTime.now().toIso8601String(),
                  );

                  await DatabaseHelper.instance.insertJournal(journal);

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const JournalHistoryScreen(),
                    ),
                  );
                },
                child: const Text(
                  "Save Reflection",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}