import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mindful_sessions/helpers/Time_formater.dart';
import 'package:mindful_sessions/providers/ambience_provider.dart';
import 'package:mindful_sessions/providers/audio_provider.dart';
import 'package:mindful_sessions/providers/menu_index_provider.dart';
import 'package:mindful_sessions/screens/session_player_screen.dart';
import 'package:mindful_sessions/widgets/TagChips.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

class AmbienceDetailsScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final ambience = context.watch<AmbienceProvider>().getAmbience();
    if(ambience == null){
      return SizedBox();
    }
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: CircleAvatar(
            backgroundColor: Colors.black26,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                context.read<MenuindexProvider>().setIndex(0);
              },
            ),
          ),
        ),
        centerTitle: true,
        title: Text(ambience.title,style: TextStyle(fontSize: 18,color: Colors.white),),
      ),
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
                sigmaX: 80,
                sigmaY: 80,
              ),
              child: Container(
                color: Colors.black.withOpacity(0), // required
              ),
            ),
          ),

          /// Content Card
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: double.infinity,
              padding: const EdgeInsets.only(top:100,bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 250,
                    width: double.infinity,
                    child: Image.asset(ambience.image,fit: BoxFit.fill,),
                  ),

                  const SizedBox(height: 8),

                  /// Title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      ambience.title,
                      style: const TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// Duration
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Focus • ${formatDuration(ambience.duration)} min",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// Description
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      ambience.description,
                      style: const TextStyle(
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Tags
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Wrap(
                      spacing: 10,
                      children: ambience.tags.map((tag) {
                        return TagChip(label: tag);
                      }).toList(),
                    ),
                  ),

                  const Spacer(),

                  /// Start Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          context.read<AudioProvider>().setAudio(ambience.audio);
                          context.read<AudioProvider>().play();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SessionPlayerScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          "Start Session",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white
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