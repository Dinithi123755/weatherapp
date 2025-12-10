class AppConstants {
  static const String apiKey = '1add6dc949ef7e69840da6bc87f10d44';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String geoUrl = 'https://api.openweathermap.org/geo/1.0';

  static const String weatherEndpoint = '/weather';
  static const String forecastEndpoint = '/forecast';
  static const String uvIndexEndpoint = '/uvi';
  static const String geocodingEndpoint = '/direct';
  static const String reverseGeocoding = '/reverse';

  static const String temperatureUnit = 'metric';

  static const double defaultLatitude = 6.9333;
  static const double defaultLongitude = 80.0167;
  static const String defaultCity = 'Gampaha';



  static const Duration weatherCacheDuration = Duration(minutes: 30);
  static const Duration forecastCacheDuration = Duration(hours: 1);
  static const Duration favoritesCacheDuration = Duration(days: 7);
}

class AppStrings {
  static const String appTitle = 'WeatherHub';
  static const String appSubtitle = 'Real-time Weather Updates';

  // Screen titles
  static const String homeTitle = 'Current Weather';
  static const String forecastTitle = 'Forecast';
  static const String favoritesTitle = 'Favorite Cities';
  static const String alertsTitle = 'Weather Alerts';
  static const String searchTitle = 'Search Cities';

  // Button labels
  static const String addToFavorites = 'Add to Favorites';
  static const String removeFromFavorites = 'Remove from Favorites';
  static const String search = 'Search';
  static const String filter = 'Filter';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String retry = 'Retry';

  // Messages
  static const String loadingWeather = 'Loading weather data...';
  static const String errorLoadingWeather = 'Error loading weather data';
  static const String noFavorites = 'No favorite cities yet';
  static const String cityAddedToFavorites = 'Added to favorites';
  static const String cityRemovedFromFavorites = 'Removed from favorites';
  static const String alertCreated = 'Alert created successfully';
  static const String alertDeleted = 'Alert deleted successfully';

  // Error messages
  static const String noInternet = 'No internet connection';
  static const String serverError = 'Server error. Please try again.';
  static const String invalidInput = 'Invalid input';
  static const String locationDenied = 'Location permission denied';
  static const String locationDisabled = 'Location services disabled';
}
