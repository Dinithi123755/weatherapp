import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myweatherapp/features/forecast/viewmodels/forecast_viewmodel.dart';
import 'package:myweatherapp/features/weather/viewmodels/weather_viewmodel.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class ForecastScreen extends StatefulWidget {
  const ForecastScreen({super.key});

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  @override
  void initState() {
    super.initState();
    // Load forecast for current city
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final weather = context.read<WeatherViewModel>().currentWeather;
        if (weather != null) {
          context.read<ForecastViewModel>().fetchForecastByCity(
            weather.cityName,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<ForecastViewModel>(
        builder: (context, viewModel, _) {
          if (viewModel.isLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 150,
                    child: Lottie.asset(
                      'assets/lottie/loading.json',
                      repeat: true,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Loading forecast...'),
                ],
              ),
            );
          }

          if (viewModel.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      viewModel.errorMessage ?? 'An error occurred',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      final weather = context
                          .read<WeatherViewModel>()
                          .currentWeather;
                      if (weather != null) {
                        viewModel.fetchForecastByCity(weather.cityName);
                      }
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (viewModel.forecastData == null) {
            return const Center(child: Text('No forecast data available'));
          }

          final forecast = viewModel.forecastData!;
          final groupedData = viewModel.groupedForecast;

          return RefreshIndicator(
            onRefresh: () async {
              await viewModel.fetchForecastByCity(forecast.cityName);
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Weather Forecast',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(
                          '${forecast.cityName}, ${forecast.country}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  // Daily Forecast Cards - Mobile optimized
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: groupedData.entries.map((entry) {
                        final dateKey = entry.key;
                        final items = entry.value;

                        DateTime date;
                        try {
                          // Parse the dateKey (format: YYYY-MM-DD)
                          final parts = dateKey.split('-');
                          date = DateTime(
                            int.parse(parts[0]),
                            int.parse(parts[1]),
                            int.parse(parts[2]),
                          );
                        } catch (e) {
                          date = DateTime.now();
                        }
                        final avgTemp =
                            items
                                .fold<double>(
                                  0,
                                  (prev, item) => prev + item.temperature,
                                )
                                .toDouble() /
                            items.length;
                        final maxTemp = items
                            .map((item) => item.tempMax)
                            .reduce((a, b) => a > b ? a : b);
                        final minTemp = items
                            .map((item) => item.tempMin)
                            .reduce((a, b) => a < b ? a : b);
                        final icon = items.first.icon;

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Date Header
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            DateFormat(
                                              'EEE, MMM d',
                                            ).format(date),
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleLarge,
                                          ),
                                          Text(
                                            items.first.description,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 50,
                                      height: 50,
                                      child: Image.network(
                                        'https://openweathermap.org/img/wn/$icon@2x.png',
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return const Icon(Icons.cloud);
                                            },
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                // Temperature Stats
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    _buildStatColumn(context, 'Avg', avgTemp),
                                    Container(
                                      width: 1,
                                      height: 40,
                                      color: Colors.grey[300],
                                    ),
                                    _buildStatColumn(context, 'Max', maxTemp),
                                    Container(
                                      width: 1,
                                      height: 40,
                                      color: Colors.grey[300],
                                    ),
                                    _buildStatColumn(context, 'Min', minTemp),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatColumn(BuildContext context, String label, double temp) {
    return Column(
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        Text(
          '${temp.toStringAsFixed(0)}°',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }
}
