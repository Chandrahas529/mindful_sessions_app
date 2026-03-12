import 'package:flutter/material.dart';
import 'package:mindful_sessions/providers/audio_provider.dart';
import 'package:mindful_sessions/providers/session_provider.dart';
import 'package:mindful_sessions/screens/session_player_screen.dart';
import 'package:provider/provider.dart';

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {

    final audio = context.watch<AudioProvider>();
    final sessionProvider = context.watch<SessionProvider>();

    if (!sessionProvider.isActive || sessionProvider.session == null) {
      return const SizedBox();
    }

    final session = sessionProvider.session!;


    double progress = 0;

    if (session.duration > 0) {
      progress = audio.position / session.duration;
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SessionPlayerScreen(),
          ),
        );
      },
      child: Container(
        height: 70,
        color: Colors.black87,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [

            /// PROGRESS BAR
            LinearProgressIndicator(
              value: progress.clamp(0, 1),
              minHeight: 3,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation(Colors.white),
            ),

            Expanded(
              child: Row(
                children: [
                  ///Image
                  Container(
                    height: 60,
                    width: 100,
                    child: Image.asset(session.image,fit: BoxFit.fill,),
                  ),

                  SizedBox(
                    width: 10,
                  ),

                  /// TITLE
                  Expanded(
                    child: Text(
                      session.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  /// PLAY / PAUSE BUTTON
                  IconButton(
                    icon: Icon(
                      audio.isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      if (audio.isPlaying) {
                        audio.pause();
                      } else {
                        audio.play();
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}