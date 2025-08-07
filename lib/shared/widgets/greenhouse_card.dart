import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/greenhouse_model.dart';
import '../../core/theme/app_theme.dart';

class GreenhouseCard extends ConsumerWidget {
  final Greenhouse greenhouse;
  final VoidCallback? onTap;
  final VoidCallback? onSettings;
  final VoidCallback? onViewDetails;

  const GreenhouseCard({
    super.key,
    required this.greenhouse,
    this.onTap,
    this.onSettings,
    this.onViewDetails,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacing16, vertical: AppTheme.spacing8),
      decoration: BoxDecoration(
        gradient: AppTheme.cardGradient,
        borderRadius: BorderRadius.circular(AppTheme.radius20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radius20),
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.spacing20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with status
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            greenhouse.name,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimary,
                              fontFamily: AppTheme.fontFamily,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: AppTheme.spacing4),
                          Text(
                            greenhouse.location,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                              fontFamily: AppTheme.fontFamily,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildStatusChip(greenhouse.status),
                  ],
                ),
                
                const SizedBox(height: AppTheme.spacing20),
                
                // Health indicators
                _buildHealthIndicators(),
                
                const SizedBox(height: AppTheme.spacing20),
                
                // Quick stats
                _buildQuickStats(),
                
                const SizedBox(height: AppTheme.spacing20),
                
                // Quick actions
                _buildQuickActions(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(GreenhouseStatus status) {
    Color color;
    IconData icon;
    String text;
    LinearGradient gradient;

    switch (status) {
      case GreenhouseStatus.active:
        color = AppTheme.success;
        icon = Icons.check_circle_rounded;
        text = 'Active';
        gradient = AppTheme.successGradient;
        break;
      case GreenhouseStatus.maintenance:
        color = AppTheme.warning;
        icon = Icons.build_rounded;
        text = 'Maintenance';
        gradient = AppTheme.warningGradient;
        break;
      case GreenhouseStatus.offline:
        color = AppTheme.infoColor;
        icon = Icons.offline_bolt_rounded;
        text = 'Offline';
        gradient = AppTheme.errorGradient;
        break;
      case GreenhouseStatus.error:
        color = AppTheme.errorColor;
        icon = Icons.error_rounded;
        text = 'Error';
        gradient = AppTheme.errorGradient;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing12, vertical: AppTheme.spacing8),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(AppTheme.radius16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 16,
          ),
          const SizedBox(width: AppTheme.spacing8),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthIndicators() {
    return Row(
      children: [
        _buildHealthIndicator(
          'Temperature',
          greenhouse.temperature,
          '°C',
          _getTemperatureColor(greenhouse.temperature),
          Icons.thermostat,
        ),
        const SizedBox(width: AppTheme.spacing12),
        _buildHealthIndicator(
          'Humidity',
          greenhouse.humidity,
          '%',
          _getHumidityColor(greenhouse.humidity),
          Icons.water_drop,
        ),
        const SizedBox(width: AppTheme.spacing12),
        _buildHealthIndicator(
          'Light',
          greenhouse.lightLevel,
          'lux',
          _getLightColor(greenhouse.lightLevel),
          Icons.lightbulb,
        ),
        const SizedBox(width: AppTheme.spacing12),
        _buildHealthIndicator(
          'Soil',
          greenhouse.soilMoisture,
          '%',
          _getSoilColor(greenhouse.soilMoisture),
          Icons.grass,
        ),
      ],
    );
  }

  Widget _buildHealthIndicator(
    String label,
    double value,
    String unit,
    Color color,
    IconData icon,
  ) {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.spacing12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(AppTheme.radius16),
              border: Border.all(color: color.withOpacity(0.2)),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            '${value.toStringAsFixed(1)}$unit',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: AppTheme.textSecondary,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        Expanded(
          child: _buildQuickStat(
            'Sensors',
            '${greenhouse.sensors.length}',
            Icons.sensors_rounded,
            AppTheme.info,
          ),
        ),
        const SizedBox(width: AppTheme.spacing12),
        Expanded(
          child: _buildQuickStat(
            'Sensors',
            '${greenhouse.sensors.length}',
            Icons.sensors_rounded,
            AppTheme.infoColor,
          ),
        ),
        const SizedBox(width: AppTheme.spacing12),
        Expanded(
          child: _buildQuickStat(
            'Status',
            greenhouse.status.toString().split('.').last,
            Icons.trending_up_rounded,
            AppTheme.successColor,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickStat(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppTheme.radius16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 20,
          ),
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
              fontSize: 11,
              color: AppTheme.textSecondary,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(AppTheme.radius16),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: onViewDetails,
              icon: const Icon(Icons.visibility_rounded, size: 18),
              label: Text(
                'Details',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.white,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radius16),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppTheme.spacing12),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              gradient: AppTheme.secondaryGradient,
              borderRadius: BorderRadius.circular(AppTheme.radius16),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.secondaryColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: onSettings,
              icon: const Icon(Icons.settings_rounded, size: 18),
              label: Text(
                'Settings',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.white,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radius16),
                ),
              ),
            ),
          ),
        ),
      ],
    );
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
    if (light < 1000 || light > 10000) return AppTheme.errorColor;
    if (light < 2000 || light > 8000) return AppTheme.warningColor;
    return AppTheme.successColor;
  }

  Color _getSoilColor(double soil) {
    if (soil < 20 || soil > 80) return AppTheme.errorColor;
          if (soil < 30 || soil > 70) return AppTheme.warningColor;
      return AppTheme.successColor;
  }

  String _formatLastUpdate(DateTime lastUpdated) {
    final now = DateTime.now();
    final difference = now.difference(lastUpdated);
    
    if (difference.inMinutes < 1) return 'Now';
    if (difference.inMinutes < 60) return '${difference.inMinutes}m';
    if (difference.inHours < 24) return '${difference.inHours}h';
    return '${difference.inDays}d';
  }
} 