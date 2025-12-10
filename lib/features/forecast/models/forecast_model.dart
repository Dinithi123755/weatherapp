class ForecastData {
  final String cityName;
  final String country;
  final List<ForecastItem> forecastItems;

  ForecastData({
    required this.cityName,
    required this.country,
    required this.forecastItems,
  });

  factory ForecastData.fromJson(Map<String, dynamic> json) {
    final list = json['list'] as List;
    final city = json['city'] as Map<String, dynamic>;

    return ForecastData(
      cityName: city['name'] ?? 'Unknown',
      country: city['country'] ?? '',
      forecastItems: list
          .map((item) => ForecastItem.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'country': country,
      'forecastItems': forecastItems.map((item) => item.toJson()).toList(),
    };
  }
}

class ForecastItem {
  final DateTime dateTime;
  final double temperature;
  final double tempMin;
  final double tempMax;
  final int humidity;
  final double windSpeed;
  final String description;
  final String main;
  final String icon;
  final double rainProbability;

  ForecastItem({
    required this.dateTime,
    required this.temperature,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.windSpeed,
    required this.description,
    required this.main,
    required this.icon,
    required this.rainProbability,
  });

  factory ForecastItem.fromJson(Map<String, dynamic> json) {
    try {
      final main = json['main'] as Map<String, dynamic>?;
      final wind = json['wind'] as Map<String, dynamic>?;
      final weatherList = json['weather'] as List?;

      if (main == null ||
          wind == null ||
          weatherList == null ||
          weatherList.isEmpty) {
        throw FormatException('Missing required fields in forecast item');
      }

      final weather = weatherList[0] as Map<String, dynamic>;

      return ForecastItem(
        dateTime: _parseDateTime(json['dt']),
        temperature: (main['temp'] as num?)?.toDouble() ?? 0.0,
        tempMin: (main['temp_min'] as num?)?.toDouble() ?? 0.0,
        tempMax: (main['temp_max'] as num?)?.toDouble() ?? 0.0,
        humidity: main['humidity'] as int? ?? 0,
        windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0.0,
        description: (weather['description'] as String?) ?? 'Unknown',
        main: (weather['main'] as String?) ?? 'Unknown',
        icon: (weather['icon'] as String?) ?? '01d',
        rainProbability: ((json['pop'] ?? 0) as num).toDouble(),
      );
    } catch (e) {
      throw FormatException('Error parsing forecast item: $e');
    }
  }

  static DateTime _parseDateTime(dynamic dt) {
    try {
      if (dt is int) {
        return DateTime.fromMillisecondsSinceEpoch(dt * 1000);
      } else if (dt is String) {
        return DateTime.parse(dt);
      } else {
        return DateTime.now();
      }
    } catch (e) {
      return DateTime.now();
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'dateTime': dateTime.toIso8601String(),
      'temperature': temperature,
      'tempMin': tempMin,
      'tempMax': tempMax,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'description': description,
      'main': main,
      'icon': icon,
      'rainProbability': rainProbability,
    };
  }
}
