import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:movieapp/Screen/movieshomescreen.dart';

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
              Tab(icon: Icon(Icons.photo_library_outlined), text: "Gallery"),
            ],
            unselectedLabelColor: Colors.red,
            labelColor: Colors.white,
            indicatorColor: Colors.transparent,
          ),
        ),
        body: TabBarView(
          children: [Movieshomescreen(), Scaffold(), Scaffold()],
        ),
      ),
    );
  }
}
