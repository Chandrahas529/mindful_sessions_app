import 'package:flutter/material.dart';
import 'package:mindful_sessions/providers/session_provider.dart';
import 'package:mindful_sessions/screens/reflection_screen.dart';
import 'package:provider/provider.dart';

void showEndSessionDialog(BuildContext context) {

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Colors.black54,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),

        title: const Text(
          "End Session?",
          style: TextStyle(color: Colors.white),
        ),

        content: const Text(
          "Are you sure you want to end this session?",
          style: TextStyle(color: Colors.white70),
        ),

        actions: [

          /// Cancel
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.white70),
            ),
          ),

          /// End Session
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              final session = context.read<SessionProvider>().session;

              context.read<SessionProvider>().endSession();


              /// close dialog
              Navigator.pop(context);

              /// navigate to reflection screen
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (_)=>ReflectionScreen(session:session!)));
            },
            child: const Text(
              "End",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      );
    },
  );

}