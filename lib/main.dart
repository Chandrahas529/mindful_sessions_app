import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mindful_sessions/layout/main_layout.dart';
import 'package:mindful_sessions/providers/ambience_provider.dart';
import 'package:mindful_sessions/providers/audio_provider.dart';
import 'package:mindful_sessions/providers/menu_index_provider.dart';
import 'package:mindful_sessions/providers/session_provider.dart';
import 'package:provider/provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark, // for Android
      statusBarBrightness: Brightness.light, // for iOS
    ),
  );
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_)=>MenuindexProvider()),
    ChangeNotifierProvider(create: (_)=>AmbienceProvider()),
    ChangeNotifierProvider(create: (_)=>AudioProvider()),
    ChangeNotifierProvider(create: (_) => SessionProvider()),
  ],
  child: const MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      home: MainLayout(),
    );
  }
}
