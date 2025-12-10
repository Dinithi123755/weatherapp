import 'package:flutter/material.dart';
import 'package:myweatherapp/features/forecast/models/forecast_model.dart';
import 'package:myweatherapp/core/services/weather_api_service.dart';
import 'package:myweatherapp/core/services/local_storage_service.dart';
import 'package:myweatherapp/utils/constants/app_constants.dart';

class ForecastViewModel extends ChangeNotifier {
  final WeatherApiService apiService;
  final LocalStorageService storageService;

  ForecastData? _forecastData;
  bool _isLoading = false;
  String? _errorMessage;
  String? _selectedFilter;

  ForecastViewModel({required this.apiService, required this.storageService});

  // Getters
  ForecastData? get forecastData => _forecastData;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get selectedFilter => _selectedFilter;


  Future<void> fetchForecastByCity(String cityName) async {
    _setLoading(true);
    _clearError();

    try {
      final forecast = await apiService.getForecastByCity(cityName);
      _forecastData = forecast;
      _selectedFilter = cityName;

      // Cache the forecast data
      await storageService.cacheForecast(
        cityName,
        _serializeForecast(forecast),
      );

      _setLoading(false);
      notifyListeners();
    } catch (e) {
      _setError('Failed to fetch forecast: ${e.toString()}');
      _setLoading(false);
    }
  }

  /// Fetch forecast by coordinates
  Future<void> fetchForecastByCoordinates(
    double latitude,
    double longitude,
  ) async {
    _setLoading(true);
    _clearError();

    try {
      final forecast = await apiService.getForecastByCoordinates(
        latitude,
        longitude,
      );
      _forecastData = forecast;

      // Cache the forecast data
      await storageService.cacheForecast(
        '${latitude}_$longitude',
        _serializeForecast(forecast),
      );

      _setLoading(false);
      notifyListeners();
    } catch (e) {
      _setError('Failed to fetch forecast: ${e.toString()}');
      _setLoading(false);
    }
  }

  /// Get forecast from cache
  void getForecastFromCache(String key) {
    final cached = storageService.getForecastCache(
      key,
      AppConstants.forecastCacheDuration,
    );

    if (cached != null) {
      _forecastData = ForecastData.fromJson(cached);
      notifyListeners();
    }
  }

  /// Filter forecast by date range
  List<ForecastItem> getFilteredForecast({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    if (_forecastData == null) return [];

    return _forecastData!.forecastItems
        .where(
          (item) =>
              item.dateTime.isAfter(startDate) &&
              item.dateTime.isBefore(endDate),
        )
        .toList();
  }

  /// Get today's forecast
  List<ForecastItem> getTodayForecast() {
    if (_forecastData == null) return [];

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    return getFilteredForecast(startDate: today, endDate: tomorrow);
  }

  /// Get next 5 days forecast (grouped by day)
  Map<String, List<ForecastItem>> get groupedForecast {
    if (_forecastData == null) return {};

    final grouped = <String, List<ForecastItem>>{};

    for (final item in _forecastData!.forecastItems) {
      final dateKey =
          '${item.dateTime.year}-${item.dateTime.month}-${item.dateTime.day}';
      if (!grouped.containsKey(dateKey)) {
        grouped[dateKey] = [];
      }
      grouped[dateKey]!.add(item);
    }

    return grouped;
  }

  /// Set filter
  void setFilter(String? filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  /// Clear forecast
  void clearForecast() {
    _forecastData = null;
    _selectedFilter = null;
    _clearError();
    notifyListeners();
  }

  // Private helpers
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

  Map<String, dynamic> _serializeForecast(ForecastData forecast) {
    return {
      'cityName': forecast.cityName,
      'country': forecast.country,
      'forecastItems': forecast.forecastItems
          .map((item) => item.toJson())
          .toList(),
    };
  }
}
