import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:movieapp/Screen/hot_news.dart';
import 'package:movieapp/Screen/movieshomescreen.dart';
import 'package:movieapp/Screen/search_screen.dart';

class Navigationbar extends StatelessWidget {
  const Navigationbar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        bottomNavigationBar: Container(
          color: Colors.blueGrey,
          height: 70,
          child: TabBar(
            tabs: [
              Tab(icon: Icon(Iconsax.home5), text: "Home"),
              Tab(icon: Icon(Iconsax.search_normal), text: "Search"),
              Tab(icon: Icon(Icons.photo_library_outlined), text: "News"),
            ],
            unselectedLabelColor: Colors.white,
            labelColor: Colors.green,
            indicatorColor: Colors.transparent,
          ),
        ),
        body: TabBarView(
          children: [Movieshomescreen(), SearchScreen(), HotNews()],
        ),
      ),
    );
  }
}
