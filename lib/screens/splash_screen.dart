

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';
import 'constants.dart';


class ApiService {
static Future<List<Movie>> fetchMovies(String query) async {
final url = query.isEmpty
? '${AppConstants.baseUrl}/movie/popular?api_key=${AppConstants.apiKey}'
: '${AppConstants.baseUrl}/search/movie?api_key=${AppConstants.apiKey}&query=$query';


final response = await http.get(Uri.parse(url));


if (response.statusCode == 200) {
final data = json.decode(response.body);
return (data['results'] as List)
.map((e) => Movie.fromJson(e))
.toList();
} else {
throw Exception('Failed to load movies');
}
}
}