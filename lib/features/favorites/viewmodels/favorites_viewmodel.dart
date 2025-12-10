import 'package:flutter/material.dart';
import 'package:myweatherapp/features/favorites/models/favorite_city_model.dart';
import 'package:myweatherapp/core/services/local_storage_service.dart';

class FavoritesViewModel extends ChangeNotifier {
  final LocalStorageService storageService;

  List<FavoriteCityModel> _favorites = [];
  bool _isLoading = false;
  String? _errorMessage;

  FavoritesViewModel({required this.storageService}) {
    _loadFavorites();
  }
  List<FavoriteCityModel> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isEmpty => _favorites.isEmpty;

  Future<void> _loadFavorites() async {
    _favorites = storageService.getAllFavorites();
    notifyListeners();
  }

  Future<void> addFavorite(FavoriteCityModel city) async {
    try {
      await storageService.addFavorite(city);
      _favorites.add(city);
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Failed to add favorite: ${e.toString()}');
    }
  }


  Future<void> removeFavorite(String cityName, String country) async {
    try {
      final uniqueId = '$cityName-$country';
      await storageService.removeFavorite(uniqueId);
      _favorites.removeWhere((city) => city.uniqueId == uniqueId);
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Failed to remove favorite: ${e.toString()}');
    }
  }


  bool isFavorite(String cityName, String country) {
    return storageService.isFavorite(cityName, country);
  }


  Future<void> refreshFavorites() async {
    _setLoading(true);
    await _loadFavorites();
    _setLoading(false);
  }


  Future<void> clearAllFavorites() async {
    try {
      await storageService.clearAllFavorites();
      _favorites.clear();
      _clearError();
      notifyListeners();
    } catch (e) {
      _setError('Failed to clear favorites: ${e.toString()}');
    }
  }


  FavoriteCityModel? getFavoriteByCity(String cityName, String country) {
    try {
      return _favorites.firstWhere(
        (city) => city.cityName == cityName && city.country == country,
      );
    } catch (e) {
      return null;
    }
  }


  void sortByName() {
    _favorites.sort((a, b) => a.cityName.compareTo(b.cityName));
    notifyListeners();
  }


  void sortByDateAdded() {
    _favorites.sort((a, b) => b.addedDate.compareTo(a.addedDate));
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
