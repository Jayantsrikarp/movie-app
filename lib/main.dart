import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/splash_screen.dart';



void main() {
runApp(const MovieApp());
}


class MovieApp extends StatelessWidget {
const MovieApp({super.key});


@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Movies App',
debugShowCheckedModeBanner: false,
theme: AppTheme.lightTheme,
home: SplashScreen(),
);
}
}