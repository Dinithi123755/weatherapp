import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:lottie/lottie.dart';

import 'package:myweatherapp/features/weather/viewmodels/weather_viewmodel.dart';
import 'package:myweatherapp/features/favorites/viewmodels/favorites_viewmodel.dart';
import 'package:myweatherapp/features/favorites/models/favorite_city_model.dart';
import 'package:myweatherapp/utils/constants/app_constants.dart';
import 'package:myweatherapp/features/forecast/views/forecast_screen.dart';
import 'package:myweatherapp/features/favorites/views/favorites_screen.dart';
import 'package:myweatherapp/features/alerts/views/alerts_screen.dart';
import 'package:myweatherapp/utils/theme/app_theme.dart';

import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedIndex = 0;
  bool _initialLoadAttempted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_initialLoadAttempted) {
        _initialLoadAttempted = true;
        _loadDefaultWeather();
      }
    });
  }

  void _loadDefaultWeather() {
    if (mounted) {
      context.read<WeatherViewModel>().fetchWeatherByCity(
        AppConstants.defaultCity,
      );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch() {
    final cityName = _searchController.text.trim();
    if (cityName.isNotEmpty) {
      context.read<WeatherViewModel>().fetchWeatherByCity(cityName);
      _searchController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  void _toggleFavorite() {
    final weather = context.read<WeatherViewModel>().currentWeather;
    if (weather == null) return;

    final favorites = context.read<FavoritesViewModel>();
    if (favorites.isFavorite(weather.cityName, weather.country)) {
      favorites.removeFavorite(weather.cityName, weather.country);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Removed from favorites'),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      final favoriteCity = FavoriteCityModel(
        cityName: weather.cityName,
        country: weather.country,
        latitude: weather.latitude,
        longitude: weather.longitude,

        addedDate: DateTime.now(),

      );
      favorites.addFavorite(favoriteCity);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Added to favorites'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomeContent(),
      const ForecastScreen(),
      const FavoritesScreen(),
      const AlertsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('WeatherHub'),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Tooltip(
              message: 'Refresh',
              child: IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  final weather = context
                      .read<WeatherViewModel>()
                      .currentWeather;
                  if (weather != null) {
                    context.read<WeatherViewModel>().fetchWeatherByCity(
                      weather.cityName,
                    );
                  } else {
                    _loadDefaultWeather();
                  }
                },
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: pages[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Forecast',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.warning), label: 'Alerts'),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return RefreshIndicator(
      onRefresh: () async {
        final weather = context.read<WeatherViewModel>().currentWeather;
        if (weather != null) {
          await context.read<WeatherViewModel>().fetchWeatherByCity(
            weather.cityName,
          );
        } else {
          await context.read<WeatherViewModel>().fetchWeatherByCity(
            AppConstants.defaultCity,
          );
        }
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            // Elegant Search Header
            Container(
              decoration: BoxDecoration(
                gradient: AppGradients.primaryGradient,
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search city...',
                          prefixIcon: const Icon(Icons.location_on_outlined),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.search),
                            onPressed: _onSearch,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        onSubmitted: (_) => _onSearch(),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Weather Content
            Consumer<WeatherViewModel>(
              builder: (context, viewModel, _) {
                if (viewModel.isLoading) {
                  return Padding(
                    padding: const EdgeInsets.all(48.0),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 120,
                          child: Lottie.asset(
                            'assets/lottie/loading.json',
                            repeat: true,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (viewModel.errorMessage != null) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.red.shade200,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.error_outline, size: 48, color: Colors.red.shade600),
                          const SizedBox(height: 12),
                          Text(
                            viewModel.errorMessage ?? 'An error occurred',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: Colors.red.shade700),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              final weather = viewModel.currentWeather;
                              if (weather != null) {
                                viewModel.fetchWeatherByCity(weather.cityName);
                              } else {
                                viewModel.fetchWeatherByCity(AppConstants.defaultCity);
                              }
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                if (viewModel.currentWeather == null) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 48.0),
                    child: Column(
                      children: [
                        Icon(Icons.cloud_off, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'Search for a city',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: _loadDefaultWeather,
                          child: const Text('Load Dubai Weather'),
                        ),
                      ],
                    ),
                  );
                }

                final weather = viewModel.currentWeather!;
                final isFavorite = context
                    .read<FavoritesViewModel>()
                    .isFavorite(weather.cityName, weather.country);

                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Elegant Weather Card
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: AppGradients.primaryGradient,
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primaryColor.withValues(alpha: 0.2),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            children: [
                              // Header
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${weather.cityName}, ${weather.country}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 20,
                                              ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          DateFormat('MMM d, yyyy')
                                              .format(weather.dateTime),
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(color: Colors.white70),
                                        ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: _toggleFavorite,
                                    child: Icon(
                                      isFavorite
                                          ? Icons.favorite_rounded
                                          : Icons.favorite_outline_rounded,
                                      color: isFavorite
                                          ? Colors.red.shade300
                                          : Colors.white,
                                      size: 28,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),

                              // Temperature Section
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.network(
                                    'https://openweathermap.org/img/wn/${weather.icon}@4x.png',
                                    width: 80,
                                    height: 80,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(Icons.cloud, size: 80, color: Colors.white);
                                    },
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        '${weather.temperature.toStringAsFixed(0)}°',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineLarge
                                            ?.copyWith(
                                              fontSize: 50,
                                              color: Colors.white,
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                      Text(
                                        'Feels like ${weather.feelsLike.toStringAsFixed(0)}°',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(color: Colors.white70),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 0),
                              Text(
                                weather.description.toUpperCase(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Colors.white70,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),

                      // Elegant Details Grid
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: 1.5,
                        mainAxisSpacing: 2,
                        crossAxisSpacing: 0,
                        children: [
                          _buildDetailCard(
                            icon: Icons.opacity,
                            label: 'Humidity',
                            value: '${weather.humidity}',
                            color: Colors.blue,
                          ),
                          _buildDetailCard(
                            icon: Icons.air,
                            label: 'Wind',
                            value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                            color: Colors.cyan,
                          ),
                          _buildDetailCard(
                            icon: Icons.compress,
                            label: 'Pressure',
                            value: '${weather.pressure} hPa',
                            color: Colors.indigo,
                          ),
                          _buildDetailCard(
                            icon: Icons.cloud,
                            label: 'Clouds',
                            value: '${weather.cloudiness}',
                            color: Colors.blueGrey,
                          ),
                          _buildDetailCard(
                            icon: Icons.visibility,
                            label: 'Visibility',
                            value: '${(weather.visibility / 1000).toStringAsFixed(1)} km',
                            color: Colors.amber,
                          ),
                          _buildDetailCard(
                            icon: Icons.wb_sunny,
                            label: 'UV Index',
                            value: weather.uvIndex.toStringAsFixed(1),
                            color: Colors.orange,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: color.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(height: 10),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
