class FavoriteCityModel {
  final String cityName;
  final String country;
  final double latitude;
  final double longitude;
  final DateTime addedDate;

  FavoriteCityModel({
    required this.cityName,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.addedDate,
  });

  factory FavoriteCityModel.fromJson(Map<String, dynamic> json) {
    DateTime parseDate(dynamic dateValue) {
      if (dateValue == null) return DateTime.now();
      try {
        return DateTime.parse(dateValue.toString());
      } catch (e) {
        return DateTime.now();
      }
    }

    return FavoriteCityModel(
      cityName: json['cityName'] ?? '',
      country: json['country'] ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      addedDate: parseDate(json['addedDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'addedDate': addedDate.toIso8601String(),
    };
  }

  String get uniqueId => '$cityName-$country';

  @override
  String toString() => 'FavoriteCityModel(city: $cityName, country: $country)';
}
