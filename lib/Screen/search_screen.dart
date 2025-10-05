import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movieapp/Common/utils.dart';
import 'package:movieapp/Model/search_movies.dart';
import 'package:movieapp/Services/apiservices.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  Apiservices apiservices = Apiservices();
  TextEditingController searchController = TextEditingController();
  SearchMovies? searchMovies;
  void search(String query) {
    apiservices.searchMovies(query).then((result) {
      setState(() {
        searchMovies = result;
      });
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CupertinoSearchTextField(
              controller: searchController,
              padding: EdgeInsets.all(10),
              prefixIcon: Icon(CupertinoIcons.search, color: Colors.white),
              suffixIcon: Icon(
                Icons.cancel,
                color: const Color.fromARGB(255, 254, 254, 254),
              ),
              style: TextStyle(
                backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                color: Colors.white,
              ),
              onChanged: (value) {
                if (value.isEmpty) {
                } else {
                  search(searchController.text);
                }
              },
            ),

            searchController.text.isEmpty
                ? SizedBox()
                : searchMovies == null
                ? SizedBox.shrink()
                : ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: searchMovies?.results.length,
                    itemBuilder: (context, index) {
                      final search = searchMovies!.results[index];
                      return search.backdropPath == null
                          ? SizedBox()
                          : Stack(
                              children: [
                                Padding(
                                  padding: EdgeInsets.all(5),
                                  child: InkWell(
                                    onTap: () {
                                      //  Navigator.push(context, MaterialPageRoute(builder: (context)=> MovieDetailedScreen(movieId:))). 1.31
                                    },
                                    child: Container(
                                      height: 90,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        children: [
                                          CachedNetworkImage(
                                            imageUrl:
                                                "$imageUrl${search.backdropPath}",
                                            fit: BoxFit.contain,
                                            width: 150,
                                          ),
                                          SizedBox(width: 20),
                                          Flexible(
                                            child: Text(
                                              search.title,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  child: Icon(
                                    Icons.play_circle_outline,
                                    color: Colors.white,
                                    size: 27,
                                  ),
                                ),
                              ],
                            );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
