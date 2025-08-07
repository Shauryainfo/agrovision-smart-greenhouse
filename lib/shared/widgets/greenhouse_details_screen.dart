import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/greenhouse_model.dart';
import '../../core/providers/greenhouse_provider.dart';
import '../../core/theme/app_theme.dart';
import 'greenhouse_settings_screen.dart';

class GreenhouseDetailsScreen extends ConsumerWidget {
  final Greenhouse greenhouse;

  const GreenhouseDetailsScreen({
    super.key,
    required this.greenhouse,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.subtleGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Modern Header with gradient
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacing20,
                  vertical: AppTheme.spacing16,
                ),
                decoration: BoxDecoration(
                  gradient: AppTheme.successGradient,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(AppTheme.radius24),
                    bottomRight: Radius.circular(AppTheme.radius24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(AppTheme.radius16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: 'Back',
        ),
                    ),
                    const SizedBox(width: AppTheme.spacing16),
                    Expanded(
                      child: Text(
                        greenhouse.name,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontFamily: AppTheme.fontFamily,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: AppTheme.secondaryGradient,
                        borderRadius: BorderRadius.circular(AppTheme.radius16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.settings_rounded, color: Colors.white),
            onPressed: () => _navigateToSettings(context),
            tooltip: 'Settings',
          ),
                    ),
                    const SizedBox(width: AppTheme.spacing12),
                    Container(
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(AppTheme.radius16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.edit_rounded, color: Colors.white),
            onPressed: () => _showEditDialog(context),
            tooltip: 'Edit Greenhouse',
                      ),
          ),
        ],
      ),
              ),
              
              // Main content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overview Card
                      _buildOverviewCard(theme),
            
                      const SizedBox(height: AppTheme.spacing20),
            
            // Status and Health Card
                      _buildStatusHealthCard(theme),
            
                      const SizedBox(height: AppTheme.spacing20),
            
            // Sensors Card
                      _buildSensorsCard(theme),
            
                      const SizedBox(height: AppTheme.spacing20),
            
            // Settings Card
                      _buildSettingsCard(theme),
            
                      const SizedBox(height: AppTheme.spacing20),
            
            // Quick Actions Card
                      _buildQuickActionsCard(theme, context),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewCard(ThemeData theme) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.eco, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Overview',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            Text(
              greenhouse.description ?? 'No description available',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: AppTheme.spacing16),
            Row(
              children: [
                Icon(Icons.location_on, color: AppTheme.textSecondary, size: 16),
                const SizedBox(width: AppTheme.spacing4),
                Text(
                  greenhouse.location,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing8),
            Row(
              children: [
                Icon(Icons.access_time, color: AppTheme.textSecondary, size: 16),
                const SizedBox(width: AppTheme.spacing4),
                Text(
                  'Last updated: ${_formatDateTime(greenhouse.lastUpdated)}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusHealthCard(ThemeData theme) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.monitor_heart, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Status & Health',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            Row(
              children: [
                Expanded(
                  child: _buildHealthMetric(
                    'Temperature',
                    '${greenhouse.temperature.toStringAsFixed(1)}°C',
                    _getTemperatureColor(greenhouse.temperature),
                    Icons.thermostat,
                  ),
                ),
                Expanded(
                  child: _buildHealthMetric(
                    'Humidity',
                    '${greenhouse.humidity.toStringAsFixed(1)}%',
                    _getHumidityColor(greenhouse.humidity),
                    Icons.water_drop,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing12),
            Row(
              children: [
                Expanded(
                  child: _buildHealthMetric(
                    'Light Level',
                    '${greenhouse.lightLevel.toStringAsFixed(0)} lux',
                    _getLightColor(greenhouse.lightLevel),
                    Icons.lightbulb,
                  ),
                ),
                Expanded(
                  child: _buildHealthMetric(
                    'Soil Moisture',
                    '${greenhouse.soilMoisture.toStringAsFixed(1)}%',
                    _getSoilColor(greenhouse.soilMoisture),
                    Icons.grass,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthMetric(
    String label,
    String value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppTheme.radius8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color.withOpacity(0.8),
              fontFamily: AppTheme.fontFamily,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSensorsCard(ThemeData theme) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.sensors, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Sensors (${greenhouse.sensors.length})',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            ...greenhouse.sensors.map((sensor) => _buildSensorTile(sensor)),
          ],
        ),
      ),
    );
  }

  Widget _buildSensorTile(Sensor sensor) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(AppTheme.spacing8),
        decoration: BoxDecoration(
          color: sensor.isActive ? AppTheme.successColor.withOpacity(0.1) : AppTheme.textSecondary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppTheme.radius8),
        ),
        child: Icon(
          _getSensorIcon(sensor.type),
          color: sensor.isActive ? AppTheme.successColor : AppTheme.textSecondary,
          size: 20,
        ),
      ),
      title: Text(sensor.name),
      subtitle: Text('${sensor.value.toStringAsFixed(1)} ${sensor.unit} • ${sensor.location}'),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing8, vertical: AppTheme.spacing4),
        decoration: BoxDecoration(
          color: sensor.isActive ? AppTheme.successColor : AppTheme.textSecondary,
          borderRadius: BorderRadius.circular(AppTheme.radius12),
        ),
        child: Text(
          sensor.isActive ? 'Active' : 'Inactive',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w600,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsCard(ThemeData theme) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.settings, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Settings',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            if (greenhouse.settings != null) ...[
              ...greenhouse.settings!.entries.map((entry) => _buildSettingTile(entry.key, entry.value)),
            ] else ...[
              Text(
                'No settings available',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile(String key, dynamic value) {
    return ListTile(
      title: Text(_formatSettingKey(key)),
      subtitle: Text(value.toString()),
      trailing: value is bool
          ? Switch(
              value: value,
              onChanged: (newValue) {
                // Handle setting change
              },
            )
          : null,
    );
  }

  Widget _buildQuickActionsCard(ThemeData theme, BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.flash_on, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Quick Actions',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _showControlDialog(context, 'Ventilation'),
                    icon: const Icon(Icons.air, color: Colors.white),
                    label: const Text('Ventilation', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
                const SizedBox(width: AppTheme.spacing8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _showControlDialog(context, 'Irrigation'),
                    icon: const Icon(Icons.water_drop, color: Colors.white),
                    label: const Text('Irrigation', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _showControlDialog(context, 'Lighting'),
                    icon: const Icon(Icons.lightbulb, color: Colors.white),
                    label: const Text('Lighting', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
                const SizedBox(width: AppTheme.spacing8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _showControlDialog(context, 'Climate'),
                    icon: const Icon(Icons.thermostat, color: Colors.white),
                    label: const Text('Climate', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getSensorIcon(SensorType type) {
    switch (type) {
      case SensorType.temperature:
        return Icons.thermostat;
      case SensorType.humidity:
        return Icons.water_drop;
      case SensorType.light:
        return Icons.lightbulb;
      case SensorType.soilMoisture:
        return Icons.grass;
      case SensorType.ph:
        return Icons.science;
      case SensorType.co2:
        return Icons.cloud;
    }
  }

  String _formatSettingKey(String key) {
    String formatted = key.replaceAllMapped(
      RegExp(r'([A-Z])'),
      (match) => ' ${match.group(1)!.toLowerCase()}',
    );
    if (formatted.isNotEmpty) {
      formatted = formatted[0].toUpperCase() + formatted.substring(1);
    }
    return formatted;
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  Color _getTemperatureColor(double temp) {
    if (temp < 15 || temp > 35) return AppTheme.errorColor;
    if (temp < 18 || temp > 30) return AppTheme.warningColor;
    return AppTheme.successColor;
  }

  Color _getHumidityColor(double humidity) {
    if (humidity < 40 || humidity > 80) return AppTheme.errorColor;
    if (humidity < 50 || humidity > 70) return AppTheme.warningColor;
    return AppTheme.successColor;
  }

  Color _getLightColor(double light) {
    if (light < 200 || light > 1500) return AppTheme.errorColor;
    if (light < 400 || light > 1200) return AppTheme.warningColor;
    return AppTheme.successColor;
  }

  Color _getSoilColor(double soil) {
    if (soil < 30 || soil > 90) return AppTheme.errorColor;
    if (soil < 50 || soil > 80) return AppTheme.warningColor;
    return AppTheme.successColor;
  }

  void _navigateToSettings(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => GreenhouseSettingsScreen(greenhouse: greenhouse),
      ),
    );
  }

  void _showEditDialog(BuildContext context) {
    final nameController = TextEditingController(text: greenhouse.name);
    final locationController = TextEditingController(text: greenhouse.location);
    final descriptionController = TextEditingController(text: greenhouse.description ?? '');
    
    showDialog(
      context: context,
      builder: (dialogContext) => Consumer(
        builder: (context, ref, child) => AlertDialog(
          title: const Text('Edit Greenhouse'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'Name',
                    hintText: 'Enter greenhouse name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radius12),
                    ),
                    labelStyle: TextStyle(
                      color: AppTheme.textSecondary,
                      fontFamily: AppTheme.fontFamily,
                    ),
                    hintStyle: TextStyle(
                      color: AppTheme.textSecondary,
                      fontFamily: AppTheme.fontFamily,
                    ),
                  ),
                ),
                const SizedBox(height: AppTheme.spacing16),
                TextField(
                  controller: locationController,
                  decoration: InputDecoration(
                    labelText: 'Location',
                    hintText: 'Enter greenhouse location',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radius12),
                    ),
                    labelStyle: TextStyle(
                      color: AppTheme.textSecondary,
                      fontFamily: AppTheme.fontFamily,
                    ),
                    hintStyle: TextStyle(
                      color: AppTheme.textSecondary,
                      fontFamily: AppTheme.fontFamily,
                    ),
                  ),
                ),
                const SizedBox(height: AppTheme.spacing16),
                TextField(
                  controller: descriptionController,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    hintText: 'Enter greenhouse description',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radius12),
                    ),
                    labelStyle: TextStyle(
                      color: AppTheme.textSecondary,
                      fontFamily: AppTheme.fontFamily,
                    ),
                    hintStyle: TextStyle(
                      color: AppTheme.textSecondary,
                      fontFamily: AppTheme.fontFamily,
                    ),
                  ),
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty && locationController.text.isNotEmpty) {
                  final updatedGreenhouse = greenhouse.copyWith(
                    name: nameController.text,
                    location: locationController.text,
                    description: descriptionController.text.isNotEmpty 
                        ? descriptionController.text 
                        : null,
                  );
                  
                  // Update the greenhouse
                  ref.read(greenhouseProvider.notifier).updateGreenhouse(
                    greenhouse.id,
                    updatedGreenhouse,
                  );
                  
                  Navigator.of(dialogContext).pop();
                  
                  // Show success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Greenhouse updated successfully'),
                      backgroundColor: AppTheme.successColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                      behavior: SnackBarBehavior.floating,
                      margin: const EdgeInsets.all(AppTheme.spacing16),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Please fill in all required fields'),
                      backgroundColor: AppTheme.errorColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                      behavior: SnackBarBehavior.floating,
                      margin: const EdgeInsets.all(AppTheme.spacing16),
                    ),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  void _showControlDialog(BuildContext context, String control) {
    bool isEnabled = false;
    double value = 0.0;
    
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('$control Control'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Control $control for ${greenhouse.name}'),
              const SizedBox(height: AppTheme.spacing16),
              SwitchListTile(
                title: Text('Enable $control'),
                value: isEnabled,
                onChanged: (newValue) {
                  setState(() {
                    isEnabled = newValue;
                  });
                },
              ),
              if (isEnabled) ...[
                const SizedBox(height: AppTheme.spacing16),
                Text('Set $control Level'),
                Slider(
                  value: value,
                  min: 0.0,
                  max: 100.0,
                  divisions: 100,
                  label: '${value.round()}%',
                  onChanged: (newValue) {
                    setState(() {
                      value = newValue;
                    });
                  },
                ),
                Text('${value.round()}%'),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Here you would implement the actual control logic
                Navigator.of(dialogContext).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$control ${isEnabled ? 'enabled' : 'disabled'} at ${value.round()}%'),
                    backgroundColor: AppTheme.successColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radius12),
                    ),
                    behavior: SnackBarBehavior.floating,
                    margin: const EdgeInsets.all(AppTheme.spacing16),
                  ),
                );
              },
              child: const Text('Apply'),
            ),
          ],
        ),
      ),
    );
  }
} 