import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/greenhouse_model.dart';
import '../../core/providers/greenhouse_provider.dart';

class GreenhouseSettingsScreen extends ConsumerStatefulWidget {
  final Greenhouse greenhouse;

  const GreenhouseSettingsScreen({
    super.key,
    required this.greenhouse,
  });

  @override
  ConsumerState<GreenhouseSettingsScreen> createState() => _GreenhouseSettingsScreenState();
}

class _GreenhouseSettingsScreenState extends ConsumerState<GreenhouseSettingsScreen> {
  late TextEditingController _nameController;
  late TextEditingController _locationController;
  late TextEditingController _descriptionController;
  late TextEditingController _targetTempController;
  late TextEditingController _targetHumidityController;
  late TextEditingController _targetLightController;
  late TextEditingController _targetSoilController;
  
  late GreenhouseStatus _selectedStatus;
  late Map<String, dynamic> _settings;
  bool _isLoading = false;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    final greenhouse = widget.greenhouse;
    final settings = greenhouse.settings ?? {};
    
    _nameController = TextEditingController(text: greenhouse.name);
    _locationController = TextEditingController(text: greenhouse.location);
    _descriptionController = TextEditingController(text: greenhouse.description ?? '');
    _targetTempController = TextEditingController(text: (settings['targetTemperature'] ?? 24.0).toString());
    _targetHumidityController = TextEditingController(text: (settings['targetHumidity'] ?? 65.0).toString());
    _targetLightController = TextEditingController(text: (settings['targetLightLevel'] ?? 800.0).toString());
    _targetSoilController = TextEditingController(text: (settings['targetSoilMoisture'] ?? 75.0).toString());
    
    _selectedStatus = greenhouse.status;
    _settings = Map<String, dynamic>.from(settings);
    
    // Listen for changes
    _nameController.addListener(_onFieldChanged);
    _locationController.addListener(_onFieldChanged);
    _descriptionController.addListener(_onFieldChanged);
    _targetTempController.addListener(_onFieldChanged);
    _targetHumidityController.addListener(_onFieldChanged);
    _targetLightController.addListener(_onFieldChanged);
    _targetSoilController.addListener(_onFieldChanged);
  }

  void _onFieldChanged() {
    if (!_hasChanges) {
      setState(() {
        _hasChanges = true;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    _targetTempController.dispose();
    _targetHumidityController.dispose();
    _targetLightController.dispose();
    _targetSoilController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.greenhouse.name} Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: 'Back',
        ),
        actions: [
          if (_hasChanges)
            TextButton(
              onPressed: _isLoading ? null : _saveSettings,
              child: _isLoading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save'),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBasicInfoSection(),
                  const SizedBox(height: 24),
                  _buildStatusSection(),
                  const SizedBox(height: 24),
                  _buildTargetValuesSection(),
                  const SizedBox(height: 24),
                  _buildAutomationSection(),
                  const SizedBox(height: 24),
                  _buildDangerZone(),
                ],
              ),
            ),
    );
  }

  Widget _buildBasicInfoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  'Basic Information',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Greenhouse Name',
                hintText: 'Enter greenhouse name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.eco),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Location',
                hintText: 'Enter greenhouse location',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Enter greenhouse description',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.power_settings_new, color: Colors.orange),
                const SizedBox(width: 8),
                Text(
                  'Status',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<GreenhouseStatus>(
              value: _selectedStatus,
                             decoration: const InputDecoration(
                 labelText: 'Greenhouse Status',
                 border: OutlineInputBorder(),
                 prefixIcon: Icon(Icons.power_settings_new),
               ),
              items: GreenhouseStatus.values.map((status) {
                return DropdownMenuItem(
                  value: status,
                  child: Row(
                    children: [
                      _getStatusIcon(status),
                      const SizedBox(width: 8),
                      Text(status.name.toUpperCase()),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (newStatus) {
                if (newStatus != null) {
                  setState(() {
                    _selectedStatus = newStatus;
                    _hasChanges = true;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTargetValuesSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.tune, color: Colors.green),
                const SizedBox(width: 8),
                Text(
                  'Target Values',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _targetTempController,
                    decoration: const InputDecoration(
                      labelText: 'Temperature (°C)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.thermostat),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _targetHumidityController,
                    decoration: const InputDecoration(
                      labelText: 'Humidity (%)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.water_drop),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _targetLightController,
                    decoration: const InputDecoration(
                      labelText: 'Light Level (lux)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.lightbulb),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _targetSoilController,
                    decoration: const InputDecoration(
                      labelText: 'Soil Moisture (%)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.grass),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAutomationSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome, color: Colors.purple),
                const SizedBox(width: 8),
                Text(
                  'Automation',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Auto Ventilation'),
              subtitle: const Text('Automatically control ventilation based on temperature and humidity'),
              value: _settings['autoVentilation'] ?? false,
              secondary: const Icon(Icons.air),
              onChanged: (value) {
                setState(() {
                  _settings['autoVentilation'] = value;
                  _hasChanges = true;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Auto Irrigation'),
              subtitle: const Text('Automatically control irrigation based on soil moisture'),
              value: _settings['autoIrrigation'] ?? false,
              secondary: const Icon(Icons.water),
              onChanged: (value) {
                setState(() {
                  _settings['autoIrrigation'] = value;
                  _hasChanges = true;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Auto Lighting'),
              subtitle: const Text('Automatically control lighting based on light levels'),
              value: _settings['autoLighting'] ?? false,
              secondary: const Icon(Icons.light_mode),
              onChanged: (value) {
                setState(() {
                  _settings['autoLighting'] = value;
                  _hasChanges = true;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDangerZone() {
    return Card(
      color: Colors.red.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning, color: Colors.red.shade700),
                const SizedBox(width: 8),
                Text(
                  'Danger Zone',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Once you delete a greenhouse, there is no going back. Please be certain.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _showDeleteConfirmation(),
                icon: const Icon(Icons.delete_forever, color: Colors.red),
                label: const Text('Delete Greenhouse', style: TextStyle(color: Colors.red)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getStatusIcon(GreenhouseStatus status) {
    switch (status) {
      case GreenhouseStatus.active:
        return const Icon(Icons.check_circle, color: Colors.green);
      case GreenhouseStatus.maintenance:
        return const Icon(Icons.build, color: Colors.orange);
      case GreenhouseStatus.offline:
        return const Icon(Icons.power_off, color: Colors.grey);
      case GreenhouseStatus.error:
        return const Icon(Icons.error, color: Colors.red);
    }
  }

  void _showDeleteConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Greenhouse'),
        content: Text(
          'Are you sure you want to delete "${widget.greenhouse.name}"? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _deleteGreenhouse();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveSettings() async {
    if (!_validateForm()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Update target values in settings
      _settings['targetTemperature'] = double.tryParse(_targetTempController.text) ?? 24.0;
      _settings['targetHumidity'] = double.tryParse(_targetHumidityController.text) ?? 65.0;
      _settings['targetLightLevel'] = double.tryParse(_targetLightController.text) ?? 800.0;
      _settings['targetSoilMoisture'] = double.tryParse(_targetSoilController.text) ?? 75.0;

      // Create updated greenhouse
      final updatedGreenhouse = widget.greenhouse.copyWith(
        name: _nameController.text,
        location: _locationController.text,
        description: _descriptionController.text.isNotEmpty ? _descriptionController.text : null,
        status: _selectedStatus,
        settings: _settings,
      );

      // Update greenhouse
      await ref.read(greenhouseProvider.notifier).updateGreenhouse(
        widget.greenhouse.id,
        updatedGreenhouse,
      );

      // Update status if changed
      if (_selectedStatus != widget.greenhouse.status) {
        await ref.read(greenhouseProvider.notifier).toggleGreenhouseStatus(
          widget.greenhouse.id,
          _selectedStatus,
        );
      }

      // Update settings
      await ref.read(greenhouseProvider.notifier).updateGreenhouseSettings(
        widget.greenhouse.id,
        _settings,
      );

      setState(() {
        _hasChanges = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Settings saved successfully'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving settings: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _deleteGreenhouse() async {
    setState(() {
      _isLoading = true;
    });

    try {
      await ref.read(greenhouseProvider.notifier).deleteGreenhouse(widget.greenhouse.id);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Greenhouse deleted successfully'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop(); // Close settings screen
        Navigator.of(context).pop(); // Close details screen
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting greenhouse: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  bool _validateForm() {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a greenhouse name'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    if (_locationController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a location'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    // Validate numeric inputs
    final targetTemp = double.tryParse(_targetTempController.text);
    final targetHumidity = double.tryParse(_targetHumidityController.text);
    final targetLight = double.tryParse(_targetLightController.text);
    final targetSoil = double.tryParse(_targetSoilController.text);

    if (targetTemp == null || targetTemp < -10 || targetTemp > 50) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid temperature between -10°C and 50°C'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    if (targetHumidity == null || targetHumidity < 0 || targetHumidity > 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid humidity between 0% and 100%'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    if (targetLight == null || targetLight < 0 || targetLight > 10000) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid light level between 0 and 10000 lux'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    if (targetSoil == null || targetSoil < 0 || targetSoil > 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid soil moisture between 0% and 100%'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    return true;
  }
} 