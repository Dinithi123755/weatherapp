import 'package:flutter/foundation.dart';

import 'package:hive/hive.dart';

import 'package:myweatherapp/features/favorites/models/favorite_city_model.dart';
import 'package:myweatherapp/features/alerts/models/alert_model.dart';

class LocalStorageService {
  static const String favoritesBoxName = 'favorites';
  static const String alertsBoxName = 'alerts';
  static const String weatherCacheBoxName = 'weather_cache';
  static const String forecastCacheBoxName = 'forecast_cache';

  late Box<Map<String, dynamic>> _favoritesBox;
  late Box<Map<String, dynamic>> _alertsBox;
  late Box<Map<String, dynamic>> _weatherCacheBox;
  late Box<Map<String, dynamic>> _forecastCacheBox;

  Future<void> init() async {
    try {
      _favoritesBox = await Hive.openBox<Map<String, dynamic>>(
        favoritesBoxName,
      );
      _alertsBox = await Hive.openBox<Map<String, dynamic>>(alertsBoxName);
      _weatherCacheBox = await Hive.openBox<Map<String, dynamic>>(
        weatherCacheBoxName,
      );
      _forecastCacheBox = await Hive.openBox<Map<String, dynamic>>(
        forecastCacheBoxName,
      );
    } catch (e) {
      debugPrint(
        'LocalStorageService init warning: Could not initialize persistent storage - $e',
      );
      debugPrint('App will use session-only storage');
    }
  }

  Future<void> addFavorite(FavoriteCityModel city) async {
    await _favoritesBox.put(city.uniqueId, city.toJson());
  }

  Future<void> removeFavorite(String uniqueId) async {
    await _favoritesBox.delete(uniqueId);
  }

  List<FavoriteCityModel> getAllFavorites() {
    return _favoritesBox.values
        .map((json) => FavoriteCityModel.fromJson(json))
        .toList();
  }

  bool isFavorite(String cityName, String country) {
    final uniqueId = '$cityName-$country';
    return _favoritesBox.containsKey(uniqueId);
  }

  Future<void> clearAllFavorites() async {
    await _favoritesBox.clear();
  }

  // ===== Alerts Operations =====
  Future<void> addAlert(WeatherAlert alert) async {
    await _alertsBox.put(alert.id, alert.toJson());
  }

  Future<void> updateAlert(WeatherAlert alert) async {
    await _alertsBox.put(alert.id, alert.toJson());
  }

  Future<void> removeAlert(String alertId) async {
    await _alertsBox.delete(alertId);
  }

  List<WeatherAlert> getAllAlerts() {
    return _alertsBox.values
        .map((json) => WeatherAlert.fromJson(json))
        .toList();
  }

  List<WeatherAlert> getActiveAlerts() {
    return _alertsBox.values
        .where((json) => json['isActive'] as bool)
        .map((json) => WeatherAlert.fromJson(json))
        .toList();
  }

  List<WeatherAlert> getAlertsByCity(String cityName) {
    return _alertsBox.values
        .where((json) => json['cityName'] == cityName)
        .map((json) => WeatherAlert.fromJson(json))
        .toList();
  }

  Future<void> clearAllAlerts() async {
    await _alertsBox.clear();
  }

  // ===== Cache Operations =====
  Future<void> cacheWeather(
    String key,
    Map<String, dynamic> weatherData,
  ) async {
    final data = {
      'data': weatherData,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    await _weatherCacheBox.put(key, data);
  }

  Map<String, dynamic>? getWeatherCache(String key, Duration cacheDuration) {
    if (!_weatherCacheBox.containsKey(key)) {
      return null;
    }

    final cached = _weatherCacheBox.get(key)!;
    final timestamp = cached['timestamp'] as int;
    final age = DateTime.now().millisecondsSinceEpoch - timestamp;

    if (age > cacheDuration.inMilliseconds) {
      _weatherCacheBox.delete(key);
      return null;
    }

    return cached['data'] as Map<String, dynamic>;
  }

  Future<void> cacheForecast(
    String key,
    Map<String, dynamic> forecastData,
  ) async {
    final data = {
      'data': forecastData,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    await _forecastCacheBox.put(key, data);
  }

  Map<String, dynamic>? getForecastCache(String key, Duration cacheDuration) {
    if (!_forecastCacheBox.containsKey(key)) {
      return null;
    }

    final cached = _forecastCacheBox.get(key)!;
    final timestamp = cached['timestamp'] as int;
    final age = DateTime.now().millisecondsSinceEpoch - timestamp;

    if (age > cacheDuration.inMilliseconds) {
      _forecastCacheBox.delete(key);
      return null;
    }

    return cached['data'] as Map<String, dynamic>;
  }

  Future<void> clearWeatherCache() async {
    await _weatherCacheBox.clear();
  }

  Future<void> clearForecastCache() async {
    await _forecastCacheBox.clear();
  }

  Future<void> clearAllCache() async {
    await _weatherCacheBox.clear();
    await _forecastCacheBox.clear();
  }
}
