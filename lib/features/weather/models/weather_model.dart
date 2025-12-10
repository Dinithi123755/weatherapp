class WeatherData {
  final String cityName;
  final String country;
  final double latitude;
  final double longitude;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final int pressure;
  final double windSpeed;
  final String description;
  final String main;
  final String icon;
  final DateTime dateTime;
  final double visibility;
  final int cloudiness;
  final double uvIndex;

  WeatherData({
    required this.cityName,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.description,
    required this.main,
    required this.icon,
    required this.dateTime,
    required this.visibility,
    required this.cloudiness,
    required this.uvIndex,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final wind = json['wind'] as Map<String, dynamic>;
    final weather = (json['weather'] as List)[0] as Map<String, dynamic>;
    final clouds = json['clouds'] as Map<String, dynamic>;
    final coord = json['coord'] as Map<String, dynamic>;

    return WeatherData(
      cityName: json['name'] ?? 'Unknown',
      country: json['sys']['country'] ?? '',
      latitude: (coord['lat'] as num).toDouble(),
      longitude: (coord['lon'] as num).toDouble(),
      temperature: (main['temp'] as num).toDouble(),
      feelsLike: (main['feels_like'] as num).toDouble(),
      humidity: main['humidity'] as int,
      pressure: main['pressure'] as int,
      windSpeed: (wind['speed'] as num).toDouble(),
      description: weather['description'] ?? '',
      main: weather['main'] ?? '',
      icon: weather['icon'] ?? '',
      dateTime: DateTime.fromMillisecondsSinceEpoch((json['dt'] as int) * 1000),
      visibility: ((json['visibility'] ?? 0) as num).toDouble(),
      cloudiness: clouds['all'] as int,
      uvIndex: ((json['uvi'] ?? 0) as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'temperature': temperature,
      'feelsLike': feelsLike,
      'humidity': humidity,
      'pressure': pressure,
      'windSpeed': windSpeed,
      'description': description,
      'main': main,
      'icon': icon,
      'dateTime': dateTime.toIso8601String(),
      'visibility': visibility,
      'cloudiness': cloudiness,
      'uvIndex': uvIndex,
    };
  }

  @override
  String toString() => 'WeatherData(city: $cityName, temp: $temperature°C)';
}
