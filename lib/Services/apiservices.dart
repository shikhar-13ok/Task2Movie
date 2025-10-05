// ignore_for_file: avoid_print

import 'package:movieapp/Common/utils.dart';
import 'package:movieapp/Model/movie_details.dart';
import 'package:movieapp/Model/movie_recommendation.dart';
import 'package:movieapp/Model/movies_model.dart';
import 'package:http/http.dart' as http;
import 'package:movieapp/Model/search_movies.dart';
import 'package:movieapp/Model/tmdb_trending.dart';
import 'package:movieapp/Model/top_rated_movies.dart';
import 'package:movieapp/Model/trending_movies.dart';
import 'package:movieapp/Model/upcoming_movies_model.dart';

var key = "api_key=$apiKey";

class Apiservices {
  // ignore: body_might_complete_normally_nullable
  Future<Movie?> fetchMovies() async {
    //now playing movie
    try {
      const endPoint = "movie/now_playing";
      final apiUrl = "$baseUrl$endPoint?$key";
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
      final apiUrl = "$baseUrl$endPoint?$key";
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

  Future<TrendingMovies?> trendingMovies() async {
    //Trending movie
    try {
      const endPoint = "discover/movie";
      final apiUrl = "$baseUrl$endPoint?$key";
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        return trendingMoviesFromJson(response.body);
      } else {
        throw Exception("Failed to load movies");
      }
    } catch (e) {
      print("Error in fetching movies :$e");
      return null;
    }
  }

  Future<TopRatedMovies?> topRatedMovies() async {
    //Top Rated movie
    try {
      const endPoint = "movie/top_rated";
      final apiUrl = "$baseUrl$endPoint?$key";
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        return topRatedMoviesFromJson(response.body);
      } else {
        throw Exception("Failed to load movies");
      }
    } catch (e) {
      print("Error in fetching movies :$e");
      return null;
    }
  }

  Future<SearchMovies?> searchMovies(String query) async {
    //Search movie
    try {
      final endPoint = "search/movie"; //token key
      final apiUrl = "$baseUrl$endPoint?query=$query&$key";
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          "Authorization":
              "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJiZTQyYTg3ZTFiNDBjYjk4ZDc3ZDZkNGM5YWRlZDAwYyIsIm5iZiI6MTc1ODg5NjAwNS4zMzUsInN1YiI6IjY4ZDY5Zjg1YWI4NTEzOTU2MzY5Y2IwNiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.Mo7aKL8LTXQIZQigT5oX8FT01rE6xvqD9jCKRJbkhR8",
        },
      );
      if (response.statusCode == 200) {
        return searchMoviesFromJson(response.body);
      } else {
        throw Exception("Failed to load movies");
      }
    } catch (e) {
      print("Error in fetching movies :$e");
      return null;
    }
  }

  Future<MovieDetail?> movieDetail(int movieId) async {
    //Movie details:
    try {
      final endPoint = "movie/$movieId";
      final apiUrl = "$baseUrl$endPoint?$key";
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          "Authorization":
              "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJiZTQyYTg3ZTFiNDBjYjk4ZDc3ZDZkNGM5YWRlZDAwYyIsIm5iZiI6MTc1ODg5NjAwNS4zMzUsInN1YiI6IjY4ZDY5Zjg1YWI4NTEzOTU2MzY5Y2IwNiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.Mo7aKL8LTXQIZQigT5oX8FT01rE6xvqD9jCKRJbkhR8",
        },
      );
      if (response.statusCode == 200) {
        return movieDetailFromJson(response.body);
      } else {
        throw Exception("Failed to load movies");
      }
    } catch (e) {
      print("Error in fetching movies :$e");
      return null;
    }
  }

  Future<MovieRecommendation?> movieRecommendation(int movieId) async {
    //Movie Recommendation
    try {
      final endPoint = "movie/$movieId/recommendations";
      final apiUrl = "$baseUrl$endPoint?$key";
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          "Authorization":
              "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJiZTQyYTg3ZTFiNDBjYjk4ZDc3ZDZkNGM5YWRlZDAwYyIsIm5iZiI6MTc1ODg5NjAwNS4zMzUsInN1YiI6IjY4ZDY5Zjg1YWI4NTEzOTU2MzY5Y2IwNiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.Mo7aKL8LTXQIZQigT5oX8FT01rE6xvqD9jCKRJbkhR8",
        },
      );
      if (response.statusCode == 200) {
        return movieRecommendationFromJson(response.body);
      } else {
        throw Exception("Failed to load movies");
      }
    } catch (e) {
      print("Error in fetching movies :$e");
      return null;
    }
  }

  Future<TmdbTrending?> tmdbTrending() async {
    //News
    try {
      final endPoint = "trending/all/day";
      final apiUrl = "$baseUrl$endPoint?$key";
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        return tmdbTrendingFromJson(response.body);
      } else {
        throw Exception("Failed to load movies");
      }
    } catch (e) {
      print("Error in fetching movies :$e");
      return null;
    }
  }
}
