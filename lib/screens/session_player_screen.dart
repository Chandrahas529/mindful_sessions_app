import 'dart:ui';
import 'package:mindful_sessions/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mindful_sessions/helpers/Time_formater.dart';
import 'package:mindful_sessions/models/session_model.dart';
import 'package:mindful_sessions/providers/ambience_provider.dart';
import 'package:mindful_sessions/providers/audio_provider.dart';
import 'package:mindful_sessions/providers/session_provider.dart';
import 'package:mindful_sessions/screens/reflection_screen.dart';
import 'package:mindful_sessions/widgets/ShowModal.dart';
import 'package:mindful_sessions/widgets/TagChips.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';


class SessionPlayerScreen extends StatefulWidget {
  static bool isOpen = false;
  @override
  State<SessionPlayerScreen> createState() => _SessionPlayerScreenState();
}

class _SessionPlayerScreenState extends State<SessionPlayerScreen> {
  late AudioProvider audioProvider;
  late SessionProvider sessionProvider;
  bool navigated = false;
  @override
  void initState() {
    super.initState();

    audioProvider = context.read<AudioProvider>();
    sessionProvider = context.read<SessionProvider>();
    SessionPlayerScreen.isOpen = true;
    final ambience = context.read<AmbienceProvider>().getAmbience();

    if (ambience == null) return;

    final session = SessionModel(
      title: ambience.title,
      tag: ambience.tag,
      image: ambience.image,
      audio: ambience.audio,
      duration: ambience.duration,
    );

    audioProvider.setOnComplete(() {

      if (navigated) return;
      navigated = true;

      sessionProvider.endSession();

      if (SessionPlayerScreen.isOpen) {

        navigatorKey.currentState?.pushReplacement(
          MaterialPageRoute(
            builder: (_) => ReflectionScreen(session: session),
          ),
        );

      } else {

        navigatorKey.currentState?.push(
          MaterialPageRoute(
            builder: (_) => ReflectionScreen(session: session),
          ),
        );

      }

    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sessionProvider.startSession(session);
    });
  }

  @override
  void dispose() {
    SessionPlayerScreen.isOpen = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ambience = context.watch<AmbienceProvider>().getAmbience();
    final audio = context.watch<AudioProvider>();

    if (ambience == null) {
      return const SizedBox();
    }
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [

          /// Background Image
          Positioned.fill(
            child: Image.asset(
              ambience.image,
              fit: BoxFit.cover,
            ),
          ),

          /// Background Blur
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 10,
                sigmaY: 10,
              ),
              child: Container(
                color: Colors.black.withOpacity(0),
              ),
            ),
          ),

          /// Content
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: double.infinity,
              padding: const EdgeInsets.only(top: 100, bottom: 20),
              child: Column(
                children: [

                  /// TITLE
                  Text(
                    ambience.title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// TAG
                  TagChip(label: ambience.tag),

                  const Spacer(),

                  /// PLAY / PAUSE BUTTON
                  GestureDetector(
                    onTap: () {
                      if (audio.isPlaying) {
                        audio.pause();
                      } else {
                        audio.play();
                      }
                    },
                    child: Container(
                      height: 110,
                      width: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.2),
                      ),
                      child: Icon(
                        audio.isPlaying
                            ? Icons.pause
                            : Icons.play_arrow,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// TIMER
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Row(
                      children: [

                        Text(
                          formatDuration(audio.position),
                          style: const TextStyle(color: Colors.white),
                        ),

                        const Spacer(),

                        Text(
                          formatDuration(ambience.duration),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                  /// SLIDER
                  Slider(
                    value: audio.position.toDouble().clamp(
                      0,
                      ambience.duration.toDouble(),
                    ),
                    min: 0,
                    max: ambience.duration.toDouble(),
                    activeColor: Colors.white,
                    inactiveColor: Colors.white38,
                    onChanged: (value) {
                      audio.seek(value.toInt());
                    },
                  ),

                  const Spacer(),

                  /// START / END BUTTON
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black45,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          audio.stop();
                          showEndSessionDialog(context);
                        },
                        child: Text(
                              "End Session",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}