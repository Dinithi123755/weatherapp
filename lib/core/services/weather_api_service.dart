
import 'package:dio/dio.dart';

import 'package:flutter/foundation.dart';
import 'package:myweatherapp/features/weather/models/weather_model.dart';
import 'package:myweatherapp/features/forecast/models/forecast_model.dart';
import 'package:myweatherapp/utils/constants/app_constants.dart';

class WeatherApiService {
  late Dio _dio;

  WeatherApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        contentType: Headers.jsonContentType,
      ),
    );

    _dio.interceptors.add(LoggingInterceptor());
  }

  Future<WeatherData> getWeatherByCity(String cityName) async {
    try {
      final response = await _dio.get(
        AppConstants.weatherEndpoint,
        queryParameters: {
          'q': cityName,
          'appid': AppConstants.apiKey,
          'units': AppConstants.temperatureUnit,
        },
      );

      if (response.statusCode == 200) {
        return WeatherData.fromJson(response.data);
      } else {
        throw Exception('Failed to load weather: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }


  Future<WeatherData> getWeatherByCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final response = await _dio.get(
        AppConstants.weatherEndpoint,
        queryParameters: {
          'lat': latitude,
          'lon': longitude,
          'appid': AppConstants.apiKey,
          'units': AppConstants.temperatureUnit,
        },
      );

      if (response.statusCode == 200) {
        return WeatherData.fromJson(response.data);
      } else {
        throw Exception('Failed to load weather: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Get 5-day weather forecast
  Future<ForecastData> getForecastByCity(String cityName) async {
    try {
      final response = await _dio.get(
        AppConstants.forecastEndpoint,
        queryParameters: {
          'q': cityName,
          'appid': AppConstants.apiKey,
          'units': AppConstants.temperatureUnit,
        },
      );

      if (response.statusCode == 200) {
        return ForecastData.fromJson(response.data);
      } else {
        throw Exception('Failed to load forecast: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Get 5-day weather forecast by coordinates
  Future<ForecastData> getForecastByCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final response = await _dio.get(
        AppConstants.forecastEndpoint,
        queryParameters: {
          'lat': latitude,
          'lon': longitude,
          'appid': AppConstants.apiKey,
          'units': AppConstants.temperatureUnit,
        },
      );

      if (response.statusCode == 200) {
        return ForecastData.fromJson(response.data);
      } else {
        throw Exception('Failed to load forecast: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Geocoding - get coordinates from city name
  Future<List<Map<String, dynamic>>> geocodeCityName(String cityName) async {
    try {
      final response = await _dio.get(
        '${AppConstants.geoUrl}${AppConstants.geocodingEndpoint}',
        queryParameters: {
          'q': cityName,
          'limit': 5,
          'appid': AppConstants.apiKey,
        },
      );

      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(response.data ?? []);
      } else {
        throw Exception('Failed to geocode: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Reverse geocoding - get city name from coordinates
  Future<Map<String, dynamic>> reverseGeocode(
    double latitude,
    double longitude,
  ) async {
    try {
      final response = await _dio.get(
        '${AppConstants.geoUrl}${AppConstants.reverseGeocoding}',
        queryParameters: {
          'lat': latitude,
          'lon': longitude,
          'limit': 1,
          'appid': AppConstants.apiKey,
        },
      );

      if (response.statusCode == 200) {
        final list = response.data as List;
        if (list.isNotEmpty) {
          return list.first as Map<String, dynamic>;
        } else {
          throw Exception('No location found');
        }
      } else {
        throw Exception('Failed to reverse geocode: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Handle DIO errors
  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.badResponse:
        return 'Invalid response from server';
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout';
      case DioExceptionType.sendTimeout:
        return 'Send timeout';
      case DioExceptionType.unknown:
        return 'Unknown error occurred';
      case DioExceptionType.cancel:
        return 'Request was cancelled';
      case DioExceptionType.connectionError:
        return 'Connection error';
      case DioExceptionType.badCertificate:
        return 'Bad certificate error';
    }
  }
}

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    debugPrint('📡 API Request: ${options.method} ${options.path}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    debugPrint('✅ API Response: ${response.statusCode}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    debugPrint('❌ API Error: ${err.message}');
    handler.next(err);
  }
}
