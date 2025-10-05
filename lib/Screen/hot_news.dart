import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:movieapp/Common/utils.dart';
import 'package:movieapp/Model/tmdb_trending.dart';
import 'package:movieapp/Screen/movie_detailed_screen.dart';
import 'package:movieapp/Services/apiservices.dart';

class HotNews extends StatefulWidget {
  const HotNews({super.key});

  @override
  State<HotNews> createState() => _HotNewsState();
}

class _HotNewsState extends State<HotNews> {
  final Apiservices apiservices = Apiservices();
  late Future<TmdbTrending?> tmdbTrendingAPI;

  @override
  void initState() {
    super.initState();
    tmdbTrendingAPI = apiservices.tmdbTrending();
  }

  @override
  Widget build(BuildContext context) {
    // ignore: unused_element
    String getShortName(String name) {
      return name.length > 3 ? name.substring(0, 3) : name;
    }

    // ignore: unused_element
    String formatDate(String apiDate) {
      DateTime parsedDate = DateTime.parse(apiDate);
      return DateFormat('MMMM').format(parsedDate);
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("News"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.orange,
      ),
      body: FutureBuilder(
        future: tmdbTrendingAPI,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("error: ${snapshot.error}"));
          } else if (snapshot.hasData) {
            final movies = snapshot.data!.results;
            return ListView.builder(
              itemCount: movies.length,
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                final movie = movies[index];
                String firstAirDate = movie.firstAirDate?.day.toString() ?? "";
                String releaseDate = movie.releaseDate?.day.toString() ?? "";

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              MovieDetailedScreen(movieId: movie.id),
                        ),
                      );
                    },

                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            children: [
                              Text(
                                movie.releaseDate == null
                                    ? firstAirDate
                                    : releaseDate,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                movie.releaseDate == null
                                    ? getShortName(
                                        formatDate(
                                          movie.firstAirDate?.toString() ?? "",
                                        ),
                                      )
                                    : getShortName(
                                        formatDate(
                                          movie.releaseDate?.toString() ?? "",
                                        ),
                                      ),
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),

                              Text(
                                movie.releaseDate == null
                                    ? getShortName(
                                        formatDate(
                                          movie.firstAirDate?.toString() ?? "",
                                        ),
                                      )
                                    : getShortName(
                                        formatDate(
                                          movie.releaseDate?.toString() ?? "",
                                        ),
                                      ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 8,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 300,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: CachedNetworkImageProvider(
                                      "$imageUrl${movie.backdropPath}",
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                              Row(
                                children: [
                                  Text(
                                    "Comming on...",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    movie.releaseDate == null
                                        ? firstAirDate
                                        : releaseDate,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    movie.releaseDate == null
                                        ? getShortName(
                                            formatDate(
                                              movie.firstAirDate?.toString() ??
                                                  "",
                                            ),
                                          )
                                        : getShortName(
                                            formatDate(
                                              movie.releaseDate?.toString() ??
                                                  "",
                                            ),
                                          ),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Spacer(),
                                  Icon(
                                    Icons.notifications,
                                    color: Colors.grey,
                                    size: 30,
                                  ),
                                  SizedBox(width: 5),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else {
            return Center(
              child: Text(
                "Can't retrieve data",
                style: TextStyle(color: Colors.red),
              ),
            );
          }
        },
      ),
    );
  }
}
