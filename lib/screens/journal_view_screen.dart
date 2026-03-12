import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mindful_sessions/models/journal_model.dart';

class JournalViewScreen extends StatelessWidget {

  final JournalModel journal;

  const JournalViewScreen({
    super.key,
    required this.journal,
  });

  String getDayLabel(DateTime date) {
    final now = DateTime.now();

    if (DateUtils.isSameDay(date, now)) {
      return "Today";
    }

    if (DateUtils.isSameDay(
      date,
      now.subtract(const Duration(days: 1)),
    )) {
      return "Yesterday";
    }

    return DateFormat('MMM d, yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {

    final date = DateTime.parse(journal.date);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Journal"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// DATE
            Text(
              getDayLabel(date),
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 10),

            /// TITLE
            Text(
              journal.title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            /// MOOD
            Chip(
              label: Text(journal.mood),
            ),

            const SizedBox(height: 30),

            /// NOTE TITLE
            const Text(
              "Reflection",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            /// NOTE TEXT
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  journal.note,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}