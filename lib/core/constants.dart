

class AppConstants {
static const apiKey = 'e38906030ed50dc51bf804640dcc42c0';
static const baseUrl = 'https://api.themoviedb.org/3';
static const imageUrl = 'https://image.tmdb.org/t/p/w500';
}


// ============================
// core/theme.dart
// ============================


class AppTheme {
static ThemeData get lightTheme {
return ThemeData(
primarySwatch: Colors.red,
scaffoldBackgroundColor: Colors.white,
appBarTheme: const AppBarTheme(elevation: 0),
);
}
}