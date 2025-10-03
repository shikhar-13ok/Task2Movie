// ignore_for_file: avoid_print

import 'package:movieapp/Common/utils.dart';
import 'package:movieapp/Model/movies_model.dart';
import 'package:http/http.dart' as http;
import 'package:movieapp/Model/upcoming_movies_model.dart';

var key = "api_key = $apiKey";

class Apiservices {
  // ignore: body_might_complete_normally_nullable
  Future<Movie?> fetchMovies() async {
    //now playing movie
    try {
      const endPoint = "movie/now_playing";
      final apiUrl = "$baseUrl$endPoint$key";
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        return movieFromJson(response.body);
      } else {
        throw Exception("Failed to load movies");
      }
    } catch (e) {
      print("Error in fetching movies :$e");
      return null;
    }
  }

  Future<UpcomingMovies?> upcomingMovies() async {
    //Upcoming movie
    try {
      const endPoint = "movie/upcoming";
      final apiUrl = "$baseUrl$endPoint$key";
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        return upcomingMoviesFromJson(response.body);
      } else {
        throw Exception("Failed to load movies");
      }
    } catch (e) {
      print("Error in fetching movies :$e");
      return null;
    }
  }
}
