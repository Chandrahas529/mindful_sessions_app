import 'package:flutter/material.dart';
import 'package:mindful_sessions/providers/ambience_provider.dart';
import 'package:mindful_sessions/providers/menu_index_provider.dart';
import 'package:mindful_sessions/services/ambience_service.dart';
import 'package:mindful_sessions/widgets/AmbienceCard.dart';
import 'package:mindful_sessions/widgets/HomeAppbar.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen>{

  final service = AmbienceService();

  String searchQuery = "";
  String selectedFilter = "All";

  List filterAmbiences(List ambiences){

    return ambiences.where((ambience){

      final matchSearch =
      ambience.title.toLowerCase().contains(searchQuery.toLowerCase());

      final matchFilter =
          selectedFilter == "All" ||
              ambience.tag.toLowerCase() == selectedFilter.toLowerCase();

      return matchSearch && matchFilter;

    }).toList();
  }

  @override
  Widget build(BuildContext context) {

    final menuProvider = context.read<MenuindexProvider>();

    return Scaffold(

      appBar: AppBar(
        toolbarHeight: 120,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,

        title: HomeAppbar(

          onSearch: (value){
            setState(() {
              searchQuery = value;
            });
          },

          onFilter: (filter){
            setState(() {
              selectedFilter = filter;
            });
          },

        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        child: FutureBuilder(
          future: service.loadAmbiences(),

          builder: (context, snapshot) {

            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final ambiences = snapshot.data!;
            final filtered = filterAmbiences(ambiences);

            if (filtered.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [

                    Icon(
                      Icons.search_off,
                      size: 60,
                      color: Colors.grey,
                    ),

                    SizedBox(height: 10),

                    Text(
                      "No ambience found",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 4),

                    Text(
                      "Try a different search or filter",
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(

              padding: const EdgeInsets.only(top: 10),

              itemCount: filtered.length,

              itemBuilder: (context, index) {

                final ambience = filtered[index];

                return InkWell(
                  onTap: (){
                    context.read<AmbienceProvider>().setAmbience(ambience);
                    menuProvider.setIndex(1);
                  },

                  child: AmbienceCard(
                    title: ambience.title,
                    tag: ambience.tag,
                    duration: ambience.duration,
                    image: ambience.image,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}