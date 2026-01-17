import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../models/movie.dart';
import 'movie_detail_screen.dart';
import '../widgets/loading_view.dart';
import '../widgets/error_view.dart';


class MoviesScreen extends StatefulWidget {
const MoviesScreen({super.key});


@override
State<MoviesScreen> createState() => _MoviesScreenState();
}


class _MoviesScreenState extends State<MoviesScreen> {
String query = '';


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: TextField(
decoration: const InputDecoration(hintText: 'Search movies...'),
onChanged: (value) => setState(() => query = value),
),
),
body: FutureBuilder<List<Movie>>(
future: ApiService.fetchMovies(query),
builder: (context, snapshot) {
if (snapshot.connectionState == ConnectionState.waiting) {
return const LoadingView();
} else if (snapshot.hasError) {
return const ErrorView();
} else if (snapshot.data!.isEmpty) {
return const Center(child: Text('No movies found'));
}


final movies = snapshot.data!;
return GridView.builder(
padding: const EdgeInsets.all(12),
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
crossAxisCount: 2,
childAspectRatio: 0.65,
),
itemCount: movies.length,
itemBuilder: (_, i) => GestureDetector(
onTap: () => Navigator.push(
context,
MaterialPageRoute(
builder: (_) => MovieDetailScreen(movie: movies[i]),
),
),
child: Column(
children: [
Expanded(
child: Image.network(
'https://image.tmdb.org/t/p/w500${movies[i].poster}',
fit: BoxFit.cover,
),
),
const SizedBox(height: 6),
Text(movies[i].title, maxLines: 2),
],
),
),
);
},
),
);
}
}