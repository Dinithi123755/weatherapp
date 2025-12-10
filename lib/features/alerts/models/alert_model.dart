enum AlertType { temperature, rainfall, windSpeed, uvIndex }

class WeatherAlert {
  final String id;
  final String cityName;
  final AlertType type;
  final double threshold;
  final String description;
  final bool isActive;
  final DateTime createdDate;
  final DateTime? triggeredDate;

  WeatherAlert({
    required this.id,
    required this.cityName,
    required this.type,
    required this.threshold,
    required this.description,
    required this.isActive,
    required this.createdDate,
    this.triggeredDate,
  });

  factory WeatherAlert.fromJson(Map<String, dynamic> json) {
    DateTime parseDate(dynamic dateValue) {
      if (dateValue == null) return DateTime.now();
      try {
        return DateTime.parse(dateValue.toString());
      } catch (e) {
        return DateTime.now();
      }
    }

    return WeatherAlert(
      id: json['id'] ?? '',
      cityName: json['cityName'] ?? '',
      type: AlertType.values.byName(json['type'] ?? 'temperature'),
      threshold: (json['threshold'] as num).toDouble(),
      description: json['description'] ?? '',
      isActive: json['isActive'] ?? true,
      createdDate: parseDate(json['createdDate']),
      triggeredDate: json['triggeredDate'] != null
          ? parseDate(json['triggeredDate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cityName': cityName,
      'type': type.name,
      'threshold': threshold,
      'description': description,
      'isActive': isActive,
      'createdDate': createdDate.toIso8601String(),
      'triggeredDate': triggeredDate?.toIso8601String(),
    };
  }

  WeatherAlert copyWith({
    String? id,
    String? cityName,
    AlertType? type,
    double? threshold,
    String? description,
    bool? isActive,
    DateTime? createdDate,
    DateTime? triggeredDate,
  }) {
    return WeatherAlert(
      id: id ?? this.id,
      cityName: cityName ?? this.cityName,
      type: type ?? this.type,
      threshold: threshold ?? this.threshold,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
      createdDate: createdDate ?? this.createdDate,
      triggeredDate: triggeredDate ?? this.triggeredDate,
    );
  }
}
