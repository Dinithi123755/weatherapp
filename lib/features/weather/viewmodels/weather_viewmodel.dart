import 'package:flutter/material.dart';
import 'package:myweatherapp/features/weather/models/weather_model.dart';
import 'package:myweatherapp/core/services/weather_api_service.dart';
import 'package:myweatherapp/core/services/local_storage_service.dart';
import 'package:myweatherapp/utils/constants/app_constants.dart';

class WeatherViewModel extends ChangeNotifier {
  final WeatherApiService apiService;
  final LocalStorageService storageService;

  WeatherData? _currentWeather;
  bool _isLoading = false;
  String? _errorMessage;

  WeatherViewModel({required this.apiService, required this.storageService});


  WeatherData? get currentWeather => _currentWeather;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;


  Future<void> fetchWeatherByCity(String cityName) async {
    _setLoading(true);
    _clearError();

    try {
      final weather = await apiService.getWeatherByCity(cityName);
      _currentWeather = weather;


      await storageService.cacheWeather(cityName, weather.toJson());

      _setLoading(false);
      notifyListeners();
    } catch (e) {
      _setError('Failed to fetch weather: ${e.toString()}');
      _setLoading(false);
    }
  }


  Future<void> fetchWeatherByCoordinates(
    double latitude,
    double longitude,
  ) async {
    _setLoading(true);
    _clearError();

    try {
      final weather = await apiService.getWeatherByCoordinates(
        latitude,
        longitude,
      );
      _currentWeather = weather;


      await storageService.cacheWeather(
        '${latitude}_$longitude',
        weather.toJson(),
      );

      _setLoading(false);
      notifyListeners();
    } catch (e) {
      _setError('Failed to fetch weather: ${e.toString()}');
      _setLoading(false);
    }
  }


  void getWeatherFromCache(String key) {
    final cached = storageService.getWeatherCache(
      key,
      AppConstants.weatherCacheDuration,
    );

    if (cached != null) {
      _currentWeather = WeatherData.fromJson(cached);
      notifyListeners();
    }
  }


  void clearWeather() {
    _currentWeather = null;
    _clearError();
    notifyListeners();
  }


  void _setLoading(bool value) {
    _isLoading = value;
  }

  void _setError(String? message) {
    _errorMessage = message;
    if (message != null) {
      notifyListeners();
    }
  }

  void _clearError() {
    _errorMessage = null;
  }
}
