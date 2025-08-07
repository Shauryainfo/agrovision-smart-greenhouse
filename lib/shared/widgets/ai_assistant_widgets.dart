import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/ai_assistant_model.dart';

class CropAnalysisCard extends ConsumerWidget {
  final CropAnalysis analysis;
  final VoidCallback? onTap;

  const CropAnalysisCard({
    super.key,
    required this.analysis,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _getHealthColor(analysis.healthScore).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.eco,
                      color: _getHealthColor(analysis.healthScore),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          analysis.cropName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          analysis.greenhouseName,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getHealthColor(analysis.healthScore).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _getHealthColor(analysis.healthScore).withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      '${analysis.healthScore.toStringAsFixed(1)}%',
                      style: TextStyle(
                        color: _getHealthColor(analysis.healthScore),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Metrics
              Row(
                children: [
                  Expanded(
                    child: _buildMetricItem('Growth', '${analysis.growthRate.toStringAsFixed(1)}%', Icons.trending_up),
                  ),
                  Expanded(
                    child: _buildMetricItem('Nutrients', '${analysis.nutrientLevel.toStringAsFixed(1)}%', Icons.grass),
                  ),
                  Expanded(
                    child: _buildMetricItem('Water', '${analysis.waterEfficiency.toStringAsFixed(1)}%', Icons.water_drop),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Recommendations and Issues
              if (analysis.recommendations.isNotEmpty || analysis.issues.isNotEmpty) ...[
                Row(
                  children: [
                    if (analysis.recommendations.isNotEmpty)
                      Expanded(
                        child: _buildActionChip(
                          '${analysis.recommendations.length} Recommendations',
                          Icons.lightbulb,
                          Colors.blue,
                        ),
                      ),
                    if (analysis.recommendations.isNotEmpty && analysis.issues.isNotEmpty)
                      const SizedBox(width: 8),
                    if (analysis.issues.isNotEmpty)
                      Expanded(
                        child: _buildActionChip(
                          '${analysis.issues.length} Issues',
                          Icons.warning,
                          Colors.orange,
                        ),
                      ),
                  ],
                ),
              ],
              
              const SizedBox(height: 8),
              
              // Timestamp
              Text(
                'Analyzed ${_formatDateTime(analysis.analysisDate)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildActionChip(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Color _getHealthColor(double score) {
    if (score >= 90) return Colors.green;
    if (score >= 80) return Colors.orange;
    if (score >= 70) return Colors.red;
    return Colors.grey;
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inHours < 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }
}

class DiseaseDetectionCard extends ConsumerWidget {
  final DiseaseDetection detection;
  final VoidCallback? onTap;

  const DiseaseDetectionCard({
    super.key,
    required this.detection,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _getSeverityColor(detection.detectedDiseases.first.severity).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.bug_report,
                      color: _getSeverityColor(detection.detectedDiseases.first.severity),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          detection.cropName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          detection.greenhouseId,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getSeverityColor(detection.detectedDiseases.first.severity).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _getSeverityColor(detection.detectedDiseases.first.severity).withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      '${detection.confidence.toStringAsFixed(1)}%',
                      style: TextStyle(
                        color: _getSeverityColor(detection.detectedDiseases.first.severity),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Disease Info
              Text(
                detection.detectedDiseases.first.name,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                detection.detectedDiseases.first.scientificName,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Severity and Health Score
              Row(
                children: [
                  Expanded(
                    child: _buildMetricItem(
                      'Health Score',
                      '${detection.overallHealthScore.toStringAsFixed(1)}%',
                      Icons.favorite,
                    ),
                  ),
                  Expanded(
                    child: _buildMetricItem(
                      'Severity',
                      detection.detectedDiseases.first.severity.name.toUpperCase(),
                      Icons.warning,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              // Timestamp
              Text(
                'Detected ${_formatDateTime(detection.detectionDate)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Color _getSeverityColor(DiseaseSeverity severity) {
    switch (severity) {
      case DiseaseSeverity.mild:
        return Colors.green;
      case DiseaseSeverity.moderate:
        return Colors.orange;
      case DiseaseSeverity.severe:
        return Colors.red;
      case DiseaseSeverity.critical:
        return Colors.purple;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inHours < 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }
}

class YieldPredictionCard extends ConsumerWidget {
  final YieldPrediction prediction;
  final VoidCallback? onTap;

  const YieldPredictionCard({
    super.key,
    required this.prediction,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _getTrendColor(prediction.trend).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.analytics,
                      color: _getTrendColor(prediction.trend),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          prediction.cropName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          prediction.greenhouseId,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getTrendColor(prediction.trend).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _getTrendColor(prediction.trend).withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      '${prediction.confidence.toStringAsFixed(1)}%',
                      style: TextStyle(
                        color: _getTrendColor(prediction.trend),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Prediction Details
              Row(
                children: [
                  Expanded(
                    child: _buildMetricItem(
                      'Predicted Yield',
                      '${prediction.predictedYield.toStringAsFixed(1)} kg',
                      Icons.scale,
                    ),
                  ),
                  Expanded(
                    child: _buildMetricItem(
                      'Harvest Date',
                      _formatDate(prediction.harvestDate),
                      Icons.calendar_today,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Trend
              Row(
                children: [
                  Icon(
                    _getTrendIcon(prediction.trend),
                    color: _getTrendColor(prediction.trend),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Trend: ${prediction.trend.name.toUpperCase()}',
                    style: TextStyle(
                      color: _getTrendColor(prediction.trend),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              // Timestamp
              Text(
                'Predicted ${_formatDateTime(prediction.predictionDate)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Color _getTrendColor(YieldTrend trend) {
    switch (trend) {
      case YieldTrend.increasing:
        return Colors.green;
      case YieldTrend.decreasing:
        return Colors.red;
      case YieldTrend.stable:
        return Colors.blue;
      case YieldTrend.fluctuating:
        return Colors.orange;
    }
  }

  IconData _getTrendIcon(YieldTrend trend) {
    switch (trend) {
      case YieldTrend.increasing:
        return Icons.trending_up;
      case YieldTrend.decreasing:
        return Icons.trending_down;
      case YieldTrend.stable:
        return Icons.trending_flat;
      case YieldTrend.fluctuating:
        return Icons.timeline;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inHours < 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }
}

class SmartInsightCard extends ConsumerWidget {
  final SmartInsight insight;
  final VoidCallback? onTap;
  final VoidCallback? onMarkAsRead;

  const SmartInsightCard({
    super.key,
    required this.insight,
    this.onTap,
    this.onMarkAsRead,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _getPriorityColor(insight.priority).withOpacity(0.3),
              width: insight.isRead == false ? 2 : 0,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _getPriorityColor(insight.priority).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        _getInsightIcon(insight.type),
                        color: _getPriorityColor(insight.priority),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            insight.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            insight.type.name.toUpperCase(),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (insight.isRead == false)
                      IconButton(
                        onPressed: onMarkAsRead,
                        icon: const Icon(Icons.mark_email_read),
                        tooltip: 'Mark as read',
                      ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                // Description
                Text(
                  insight.description,
                  style: theme.textTheme.bodyMedium,
                ),
                
                const SizedBox(height: 12),
                
                // Confidence and Affected Greenhouses
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricItem(
                        'Confidence',
                        '${insight.confidence.toStringAsFixed(1)}%',
                        Icons.psychology,
                      ),
                    ),
                    Expanded(
                      child: _buildMetricItem(
                        'Greenhouses',
                        '${insight.affectedGreenhouses.length}',
                        Icons.business,
                      ),
                    ),
                  ],
                ),
                
                if (insight.actions != null && insight.actions!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Recommended Actions:',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  ...insight.actions!.map((action) => Padding(
                    padding: const EdgeInsets.only(left: 8, bottom: 2),
                    child: Row(
                      children: [
                        Icon(Icons.arrow_right, size: 16, color: Colors.grey.shade600),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            action,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  )),
                ],
                
                const SizedBox(height: 8),
                
                // Timestamp
                Text(
                  'Generated ${_formatDateTime(insight.createdAt)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Color _getPriorityColor(InsightPriority priority) {
    switch (priority) {
      case InsightPriority.info:
        return Colors.blue;
      case InsightPriority.warning:
        return Colors.orange;
      case InsightPriority.alert:
        return Colors.red;
      case InsightPriority.critical:
        return Colors.purple;
    }
  }

  IconData _getInsightIcon(InsightType type) {
    switch (type) {
      case InsightType.optimization:
        return Icons.auto_awesome;
      case InsightType.alert:
        return Icons.warning;
      case InsightType.prediction:
        return Icons.timeline;
      case InsightType.recommendation:
        return Icons.lightbulb;
      case InsightType.trend:
        return Icons.trending_up;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inHours < 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }
} 