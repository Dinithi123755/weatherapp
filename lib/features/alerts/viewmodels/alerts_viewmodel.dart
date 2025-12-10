import 'package:flutter/material.dart';
import 'package:myweatherapp/features/alerts/models/alert_model.dart';
import 'package:myweatherapp/core/services/local_storage_service.dart';
import 'package:myweatherapp/core/services/notification_service.dart';

import 'package:uuid/uuid.dart';

class AlertsViewModel extends ChangeNotifier {
  final LocalStorageService storageService;
  final NotificationService notificationService;

  final List<WeatherAlert> _alerts = [];
  final bool _isLoading = false;
  String? _errorMessage;

  AlertsViewModel({
    required this.storageService,
    required this.notificationService,
  }) {
    _loadAlerts();
  }

  // Getters
  List<WeatherAlert> get alerts => _alerts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isEmpty => _alerts.isEmpty;


  Future<void> _loadAlerts() async {
    _alerts.clear();
    _alerts.addAll(storageService.getAllAlerts());
    notifyListeners();
  }


  Future<void> createAlert({ required String cityName, required AlertType type, required double threshold, required String description,
  }) async {
    try {const uuid = Uuid();
      final alert = WeatherAlert(
        id: uuid.v4(),
        cityName: cityName,
        type: type,
        threshold: threshold,
        description: description,
        isActive: true,
        createdDate: DateTime.now(),
      );

      await storageService.addAlert(alert);
      _alerts.add(alert);
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Failed to create alert: ${e.toString()}');
    }
  }


  Future<void> updateAlert(WeatherAlert alert) async {
    try {
      await storageService.updateAlert(alert);
      final index = _alerts.indexWhere((a) => a.id == alert.id);
      if (index != -1) {
        _alerts[index] = alert;
      }
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Failed to update alert: ${e.toString()}');
    }
  }


  Future<void> toggleAlertStatus(String alertId) async {
    try {
      final alert = _alerts.firstWhere((a) => a.id == alertId);
      final updatedAlert = alert.copyWith(isActive: !alert.isActive);
      await updateAlert(updatedAlert);
    } catch (e) {
      _setError('Failed to toggle alert: ${e.toString()}');
    }
  }


  Future<void> deleteAlert(String alertId) async {
    try {
      await storageService.removeAlert(alertId);
      _alerts.removeWhere((alert) => alert.id == alertId);
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Failed to delete alert: ${e.toString()}');
    }
  }


  List<WeatherAlert> getActiveAlerts() {
    return _alerts.where((alert) => alert.isActive).toList();
  }


  List<WeatherAlert> getAlertsByCity(String cityName) {
    return _alerts.where((alert) => alert.cityName == cityName).toList();
  }


  List<WeatherAlert> getAlertsByType(AlertType type) {
    return _alerts.where((alert) => alert.type == type).toList();
  }


  Future<void> checkWeatherAlerts({
    required String cityName,
    required double temperature,
    required double windSpeed,
    required double rainfall,
    required double uvIndex,
  }) async {
    try {
      final cityAlerts = getAlertsByCity(cityName);

      for (final alert in cityAlerts) {
        if (!alert.isActive) continue;

        bool isTriggered = false;
        String notificationBody = '';

        switch (alert.type) {
          case AlertType.temperature:
            if (temperature >= alert.threshold) {
              isTriggered = true;
              notificationBody =
                  'Temperature alert: $temperature°C (Threshold: ${alert.threshold}°C)';
            }
            break;
          case AlertType.windSpeed:
            if (windSpeed >= alert.threshold) {
              isTriggered = true;
              notificationBody =
                  'Wind speed alert: ${windSpeed}m/s (Threshold: ${alert.threshold}m/s)';
            }
            break;
          case AlertType.rainfall:
            if (rainfall >= alert.threshold) {
              isTriggered = true;
              notificationBody =
                  'Rainfall alert: ${rainfall}mm (Threshold: ${alert.threshold}mm)';
            }
            break;
          case AlertType.uvIndex:
            if (uvIndex >= alert.threshold) {
              isTriggered = true;
              notificationBody =
                  'UV Index alert: $uvIndex (Threshold: ${alert.threshold})';
            }
            break;
        }

        if (isTriggered) {

          final updatedAlert = alert.copyWith(triggeredDate: DateTime.now());
          await updateAlert(updatedAlert);


          await notificationService.showNotification(
            id: alert.id.hashCode,
            title: '⚠️ Weather Alert - $cityName',
            body: notificationBody,
            payload: alert.id,
          );
        }
      }
    } catch (e) {
      _setError('Failed to check weather alerts: ${e.toString()}');
    }
  }


  Future<void> clearAllAlerts() async {
    try {
      await storageService.clearAllAlerts();
      _alerts.clear();
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Failed to clear alerts: ${e.toString()}');
    }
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
