import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myweatherapp/features/favorites/viewmodels/favorites_viewmodel.dart';
import 'package:myweatherapp/features/weather/viewmodels/weather_viewmodel.dart';
import 'package:intl/intl.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<FavoritesViewModel>(
        builder: (context, viewModel, _) {
          if (viewModel.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  const Text('No favorite cities yet'),
                  const SizedBox(height: 16),

                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await viewModel.refreshFavorites();
            },
            child: ListView(
              padding: const EdgeInsets.all(10),
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Favorite Cities',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      Text(
                        '${viewModel.favorites.length} saved',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                ...viewModel.favorites.map((favorite) {
                  return FavoriteCityCard(
                    favorite: favorite,
                    onRemove: () {
                      viewModel.removeFavorite(
                        favorite.cityName,
                        favorite.country,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Removed from favorites'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    onTap: () {
                      context
                          .read<WeatherViewModel>()
                          .fetchWeatherByCoordinates(
                            favorite.latitude,
                            favorite.longitude,
                          );
                    },
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}

class FavoriteCityCard extends StatelessWidget {
  final dynamic favorite;
  final VoidCallback onRemove;
  final VoidCallback onTap;

  const FavoriteCityCard({
    super.key,
    required this.favorite,
    required this.onRemove,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.location_city),
        title: Text(favorite.cityName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(favorite.country),
            Text(
              'Added: ${DateFormat('MMM d, y').format(favorite.addedDate)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.close),
          onPressed: onRemove,
        ),
        onTap: onTap,
      ),
    );
  }
}
