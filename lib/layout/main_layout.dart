import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mindful_sessions/providers/menu_index_provider.dart';
import 'package:mindful_sessions/screens/ambience_details_screen.dart';
import 'package:mindful_sessions/screens/home_screen.dart';
import 'package:mindful_sessions/widgets/MiniPlayer.dart';
import 'package:provider/provider.dart';


class MainLayout extends StatefulWidget{
  @override
  State<MainLayout> createState() => MainLayoutState();
}

class MainLayoutState extends State<MainLayout>{
  List <Widget> screens = [
    HomeScreen(),
    AmbienceDetailsScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    int index = context.watch<MenuindexProvider>().getIndex();
    return PopScope(
      canPop: index == 0,
      onPopInvokedWithResult: (didPop,result){
        if(index==1){
          context.read<MenuindexProvider>().setIndex(0);
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: index,
          children: screens,
        ),
        bottomNavigationBar:  MiniPlayer(),
      ),
    );
  }
}