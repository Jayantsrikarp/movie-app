import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../models/movie.dart';


class MovieDetailScreen extends StatelessWidget {
final Movie movie;
const MovieDetailScreen({super.key, required this.movie});


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: Text(movie.title)),
body: SingleChildScrollView(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Image.network('https://image.tmdb.org/t/p/w500${movie.poster}'),
Padding(
padding: const EdgeInsets.all(16),
child: Text(movie.overview),
),
Padding(
padding: const EdgeInsets.symmetric(horizontal: 16),
child: Text('Release Date: ${movie.releaseDate}'),
),
const SizedBox(height: 16),
Center(
child: CircularPercentIndicator(
radius: 60,
percent: movie.rating / 10,
center: Text(movie.rating.toString()),
progressColor: Colors.red,
),
),
const SizedBox(height: 20),
Center(
child: ElevatedButton(
onPressed: () {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(content: Text('Movie is Playing')),
);
},
child: const Text('Play Now'),
),
),
],
),
),
);
}
}