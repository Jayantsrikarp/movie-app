import 'package:flutter/material.dart';
import 'movies_screen.dart';
import 'favourites_screen.dart';
import 'watchlist_screen.dart';


class HomeScreen extends StatefulWidget {
const HomeScreen({super.key});


@override
State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
int index = 0;


final screens = const [
MoviesScreen(),
FavouritesScreen(),
WatchlistScreen(),
];


@override
Widget build(BuildContext context) {
return Scaffold(
body: screens[index],
bottomNavigationBar: BottomNavigationBar(
currentIndex: index,
onTap: (i) => setState(() => index = i),
items: const [
BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Movies'),
BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favourites'),
BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Watchlist'),
],
),
);
}
}