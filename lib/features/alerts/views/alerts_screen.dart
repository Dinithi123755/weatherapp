import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myweatherapp/features/alerts/viewmodels/alerts_viewmodel.dart';
import 'package:myweatherapp/features/alerts/models/alert_model.dart';
import 'package:myweatherapp/features/weather/viewmodels/weather_viewmodel.dart';
import 'package:intl/intl.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AlertsViewModel>(
        builder: (context, viewModel, _) {
          final activeAlerts = viewModel.getActiveAlerts();
          final allAlerts = viewModel.alerts;
          final triggeredAlerts = allAlerts
              .where((a) => a.triggeredDate != null)
              .toList();

          return Column(
            children: [
              // Header with Active Count Badge
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.black87, Colors.blue.shade900],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Weather Alerts',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text(
                                '${allAlerts.length} total • ${activeAlerts.length} active',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: Colors.white70),
                              ),
                            ],
                          ),
                          // Active Count Badge
                          if (activeAlerts.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red.shade100,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.red, width: 2),
                              ),
                              child: Text(
                                '${activeAlerts.length} Active',
                                style: TextStyle(
                                  color: Colors.red.shade700,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Tab Bar
              TabBar(
                controller: _tabController,
                tabs: [
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.warning_amber),
                        const SizedBox(width: 8),
                        Text('Active (${activeAlerts.length})'),
                      ],
                    ),
                  ),


                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.settings),
                        const SizedBox(width: 8),
                        const Text('Settings'),
                      ],
                    ),
                  ),
                ],
              ),

              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // Active Alerts Tab
                    _buildActiveAlertsTab(context, viewModel, activeAlerts),

                    // Settings Tab
                    _buildSettingsTab(context),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildActiveAlertsTab(
    BuildContext context,
    AlertsViewModel viewModel,
    List<WeatherAlert> activeAlerts,
  ) {
    if (activeAlerts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No active alerts',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Create an alert to get notified about weather changes',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Create Your Alert'),
              onPressed: () => _showCreateAlertDialog(context),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        // Refresh alerts
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: activeAlerts.length,
        itemBuilder: (context, index) {
          return AlertCardEnhanced(
            alert: activeAlerts[index],
            onEdit: () => _showEditAlertDialog(context, activeAlerts[index]),
            onToggle: () => viewModel.toggleAlertStatus(activeAlerts[index].id),
            onDelete: () {
              viewModel.deleteAlert(activeAlerts[index].id);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Alert deleted'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          );
        },
      ),
    );
  }





  Widget _buildSettingsTab(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notification Preferences',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            _buildSettingItem(
              context,
              title: 'Sound Notifications',
              subtitle: 'Play sound when alert triggers',
              trailing: Switch(value: true, onChanged: (value) {}),
            ),
            const SizedBox(height: 12),
            _buildSettingItem(
              context,
              title: 'Vibration',
              subtitle: 'Vibrate device on alert',
              trailing: Switch(value: true, onChanged: (value) {}),
            ),
            const SizedBox(height: 12),
            _buildSettingItem(
              context,
              title: 'Show Details',
              subtitle: 'Display alert details in notification',
              trailing: Switch(value: true, onChanged: (value) {}),
            ),
            const SizedBox(height: 32),
            Text(
              'Manage Alerts',
              style: Theme.of(context).textTheme.headlineSmall,
            ),


            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(
                Icons.notifications_off,
                color: Colors.orange,
              ),
              title: const Text('Disable All Alerts'),
              subtitle: const Text('Turn off all active alerts temporarily'),
              onTap: () {
                _showDisableAllDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: trailing,
      ),
    );
  }

  void _showCreateAlertDialog(BuildContext context) {
    final weather = context.read<WeatherViewModel>().currentWeather;
    if (weather == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please search for a city first')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => CreateAlertDialog(
        cityName: weather.cityName,
        onAlertCreated: (type, threshold, description, notificationMode) {
          context.read<AlertsViewModel>().createAlert(
            cityName: weather.cityName,
            type: type,
            threshold: threshold,
            description: description,
          );
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Alert created successfully')),
          );
        },
      ),
    );
  }

  void _showEditAlertDialog(BuildContext context, WeatherAlert alert) {
    showDialog(
      context: context,
      builder: (context) => EditAlertDialog(
        alert: alert,
        onAlertUpdated: (updatedAlert) {
          context.read<AlertsViewModel>().updateAlert(updatedAlert);
          Navigator.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Alert updated')));
        },
      ),
    );
  }



  void _showDisableAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Disable All Alerts'),
        content: const Text(
          'All active alerts will be paused. You can resume them later.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All alerts paused')),
              );
            },
            child: const Text('Disable'),
          ),
        ],
      ),
    );
  }
}

class AlertCardEnhanced extends StatelessWidget {
  final WeatherAlert alert;
  final VoidCallback onEdit;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const AlertCardEnhanced({
    super.key,
    required this.alert,
    required this.onEdit,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final icon = _getAlertIcon(alert.type);
    final label = _getAlertLabel(alert.type);
    final color = _getAlertColor(alert.type);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(icon, color: color, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: color,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          alert.cityName,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  // Status indicator
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Active',
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Threshold: ${alert.threshold}${_getUnit(alert.type)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    if (alert.description.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Note: ${alert.description}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                    const SizedBox(height: 4),
                    Text(
                      'Created: ${DateFormat('MMM d, y').format(alert.createdDate)}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.blueGrey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Action buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    label: const Text('Delete'),
                    onPressed: onDelete,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getAlertIcon(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return Icons.thermostat;
      case AlertType.rainfall:
        return Icons.water_drop;
      case AlertType.windSpeed:
        return Icons.air;
      case AlertType.uvIndex:
        return Icons.wb_sunny;
    }
  }

  String _getAlertLabel(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return 'Temperature Alert';
      case AlertType.rainfall:
        return 'Rainfall Alert';
      case AlertType.windSpeed:
        return 'Wind Speed Alert';
      case AlertType.uvIndex:
        return 'UV Index Alert';
    }
  }

  Color _getAlertColor(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return Colors.red;
      case AlertType.rainfall:
        return Colors.blue;
      case AlertType.windSpeed:
        return Colors.orange;
      case AlertType.uvIndex:
        return Colors.amber;
    }
  }

  String _getUnit(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return '°C';
      case AlertType.rainfall:
        return ' mm';
      case AlertType.windSpeed:
        return ' m/s';
      case AlertType.uvIndex:
        return '';
    }
  }
}

class AlertHistoryCard extends StatelessWidget {
  final WeatherAlert alert;

  const AlertHistoryCard({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    final icon = _getAlertIcon(alert.type);
    final label = _getAlertLabel(alert.type);
    final color = _getAlertColor(alert.type);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(label),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(alert.cityName),
            Text(
              'Triggered: ${DateFormat('MMM d, y HH:mm').format(alert.triggeredDate!)}',
              style: TextStyle(
                color: Colors.red.shade700,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        trailing: const Icon(Icons.done, color: Colors.green),
      ),
    );
  }

  IconData _getAlertIcon(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return Icons.thermostat;
      case AlertType.rainfall:
        return Icons.water_drop;
      case AlertType.windSpeed:
        return Icons.air;
      case AlertType.uvIndex:
        return Icons.wb_sunny;
    }
  }

  String _getAlertLabel(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return 'Temperature Alert';
      case AlertType.rainfall:
        return 'Rainfall Alert';
      case AlertType.windSpeed:
        return 'Wind Speed Alert';
      case AlertType.uvIndex:
        return 'UV Index Alert';
    }
  }

  Color _getAlertColor(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return Colors.red;
      case AlertType.rainfall:
        return Colors.blue;
      case AlertType.windSpeed:
        return Colors.orange;
      case AlertType.uvIndex:
        return Colors.amber;
    }
  }
}

class CreateAlertDialog extends StatefulWidget {
  final String cityName;
  final Function(AlertType, double, String, String) onAlertCreated;

  const CreateAlertDialog({
    super.key,
    required this.cityName,
    required this.onAlertCreated,
  });

  @override
  State<CreateAlertDialog> createState() => _CreateAlertDialogState();
}

class _CreateAlertDialogState extends State<CreateAlertDialog> {
  AlertType _selectedType = AlertType.temperature;
  double _threshold = 25.0;
  String _notificationMode = 'all';
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Create Alert for ${widget.cityName}',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Text('Alert Type', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              DropdownButton<AlertType>(
                value: _selectedType,
                isExpanded: true,
                onChanged: (type) {
                  if (type != null) {
                    setState(() {
                      _selectedType = type;
                      _threshold = _getDefaultThreshold(type);
                    });
                  }
                },
                items: AlertType.values
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(_getAlertLabel(type)),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 16),
              Text(
                'Threshold ${_getUnit(_selectedType)}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Threshold Value',
                  border: const OutlineInputBorder(),
                  hintText: _getThresholdHint(_selectedType),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {
                    _threshold = double.tryParse(value) ?? 25.0;
                  });
                },
              ),



              const SizedBox(height: 16),
              Text(
                'Notification Mode',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Sound & Vibrate'),
                    selected: _notificationMode == 'all',
                    onSelected: (selected) {
                      setState(() => _notificationMode = 'all');
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Vibrate Only'),
                    selected: _notificationMode == 'vibrate',
                    onSelected: (selected) {
                      setState(() => _notificationMode = 'vibrate');
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Silent'),
                    selected: _notificationMode == 'silent',
                    onSelected: (selected) {
                      setState(() => _notificationMode = 'silent');
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () {
                      widget.onAlertCreated(
                        _selectedType,
                        _threshold,
                        _descriptionController.text,
                        _notificationMode,
                      );
                    },
                    child: const Text('Create Alert'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getAlertLabel(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return 'Temperature Alert';
      case AlertType.rainfall:
        return 'Rainfall Alert';
      case AlertType.windSpeed:
        return 'Wind Speed Alert';
      case AlertType.uvIndex:
        return 'UV Index Alert';
    }
  }

  String _getUnit(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return '(°C)';
      case AlertType.rainfall:
        return '(mm)';
      case AlertType.windSpeed:
        return '(m/s)';
      case AlertType.uvIndex:
        return '';
    }
  }

  String _getThresholdHint(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return 'e.g: 35 for high heat alert';
      case AlertType.rainfall:
        return 'e.g: 10 for heavy rain alert';
      case AlertType.windSpeed:
        return 'e.g: 20 for strong wind alert';
      case AlertType.uvIndex:
        return 'e.g: 8 for high UV alert';
    }
  }

  double _getDefaultThreshold(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return 35.0;
      case AlertType.rainfall:
        return 10.0;
      case AlertType.windSpeed:
        return 20.0;
      case AlertType.uvIndex:
        return 8.0;
    }
  }
}

class EditAlertDialog extends StatefulWidget {
  final WeatherAlert alert;
  final Function(WeatherAlert) onAlertUpdated;

  const EditAlertDialog({
    super.key,
    required this.alert,
    required this.onAlertUpdated,
  });

  @override
  State<EditAlertDialog> createState() => _EditAlertDialogState();
}

class _EditAlertDialogState extends State<EditAlertDialog> {
  late double _threshold;
  late TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _threshold = widget.alert.threshold;
    _descriptionController = TextEditingController(
      text: widget.alert.description,
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 24),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Threshold',
                  border: const OutlineInputBorder(),
                  suffixText: _getUnit(widget.alert.type),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  _threshold = double.tryParse(value) ?? widget.alert.threshold;
                },
                controller: TextEditingController(text: _threshold.toString()),
              ),

              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getUnit(AlertType type) {
    switch (type) {
      case AlertType.temperature:
        return '°C';
      case AlertType.rainfall:
        return 'mm';
      case AlertType.windSpeed:
        return 'm/s';
      case AlertType.uvIndex:
        return '';
    }
  }
}
