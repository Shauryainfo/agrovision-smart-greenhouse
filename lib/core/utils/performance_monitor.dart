import 'dart:async';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'logger.dart';

/// Performance monitoring utility for tracking app performance metrics
class PerformanceMonitor {
  static final PerformanceMonitor _instance = PerformanceMonitor._internal();
  factory PerformanceMonitor() => _instance;
  PerformanceMonitor._internal();

  final Map<String, Stopwatch> _timers = {};
  final Map<String, List<double>> _metrics = {};
  final List<PerformanceEvent> _events = [];
  Timer? _periodicTimer;
  bool _isMonitoring = false;

  /// Start performance monitoring
  void startMonitoring() {
    if (_isMonitoring) return;

    _isMonitoring = true;
    _periodicTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      _collectMetrics();
    });

    Logger.info('Performance monitoring started');
  }

  /// Stop performance monitoring
  void stopMonitoring() {
    _isMonitoring = false;
    _periodicTimer?.cancel();
    _periodicTimer = null;
    Logger.info('Performance monitoring stopped');
  }

  /// Start timing an operation
  void startTimer(String operation) {
    if (!_isMonitoring) return;

    _timers[operation] = Stopwatch()..start();
    Logger.info('Started timing: $operation');
  }

  /// Stop timing an operation and record the duration
  void stopTimer(String operation) {
    if (!_isMonitoring) return;

    final timer = _timers[operation];
    if (timer != null) {
      timer.stop();
      final duration = timer.elapsedMilliseconds;
      
      _recordMetric(operation, duration.toDouble());
      _timers.remove(operation);
      
      Logger.info('Stopped timing: $operation (${duration}ms)');
      
      // Log slow operations
      if (duration > 1000) {
        Logger.warning('Slow operation detected: $operation (${duration}ms)');
      }
    }
  }

  /// Record a custom metric
  void recordMetric(String name, double value) {
    if (!_isMonitoring) return;

    _recordMetric(name, value);
  }

  /// Record a performance event
  void recordEvent(String name, {Map<String, dynamic>? data}) {
    if (!_isMonitoring) return;

    final event = PerformanceEvent(
      name: name,
      timestamp: DateTime.now(),
      data: data,
    );
    
    _events.add(event);
    
    // Keep only last 100 events
    if (_events.length > 100) {
      _events.removeAt(0);
    }
    
    Logger.info('Performance event recorded: $name');
  }

  /// Get performance statistics
  PerformanceStats getStats() {
    final stats = PerformanceStats();
    
    for (final entry in _metrics.entries) {
      final values = entry.value;
      if (values.isNotEmpty) {
        values.sort();
        
        stats.metrics[entry.key] = MetricStats(
          count: values.length,
          average: values.reduce((a, b) => a + b) / values.length,
          min: values.first,
          max: values.last,
          median: values[values.length ~/ 2],
        );
      }
    }
    
    return stats;
  }

  /// Get recent performance events
  List<PerformanceEvent> getRecentEvents({int limit = 20}) {
    final events = List<PerformanceEvent>.from(_events);
    events.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return events.take(limit).toList();
  }

  /// Clear all performance data
  void clearData() {
    _timers.clear();
    _metrics.clear();
    _events.clear();
    Logger.info('Performance data cleared');
  }

  /// Generate performance report
  String generateReport() {
    final stats = getStats();
    final recentEvents = getRecentEvents(limit: 10);
    
    final buffer = StringBuffer();
    buffer.writeln('=== Performance Report ===');
    buffer.writeln('Generated: ${DateTime.now()}');
    buffer.writeln();
    
    // Metrics summary
    buffer.writeln('Metrics Summary:');
    for (final entry in stats.metrics.entries) {
      final metric = entry.value;
      buffer.writeln('  ${entry.key}:');
      buffer.writeln('    Count: ${metric.count}');
      buffer.writeln('    Average: ${metric.average.toStringAsFixed(2)}ms');
      buffer.writeln('    Min: ${metric.min.toStringAsFixed(2)}ms');
      buffer.writeln('    Max: ${metric.max.toStringAsFixed(2)}ms');
      buffer.writeln('    Median: ${metric.median.toStringAsFixed(2)}ms');
      buffer.writeln();
    }
    
    // Recent events
    buffer.writeln('Recent Events:');
    for (final event in recentEvents) {
      buffer.writeln('  ${event.timestamp}: ${event.name}');
      if (event.data != null) {
        buffer.writeln('    Data: ${event.data}');
      }
    }
    
    return buffer.toString();
  }

  /// Record metric internally
  void _recordMetric(String name, double value) {
    if (!_metrics.containsKey(name)) {
      _metrics[name] = [];
    }
    _metrics[name]!.add(value);
    
    // Keep only last 100 values per metric
    if (_metrics[name]!.length > 100) {
      _metrics[name]!.removeAt(0);
    }
  }

  /// Collect system metrics
  void _collectMetrics() {
    // Memory usage
    final memoryInfo = _getMemoryInfo();
    recordMetric('memory_usage_mb', memoryInfo['used'] ?? 0.0);
    recordMetric('memory_available_mb', memoryInfo['available'] ?? 0.0);
    
    // Frame rate (if available)
    if (WidgetsBinding.instance.schedulerPhase == SchedulerPhase.idle) {
      final frameTime = WidgetsBinding.instance.currentFrameTimeStamp;
      if (frameTime != null) {
        recordMetric('frame_time_ms', frameTime.inMicroseconds / 1000.0);
      }
    }
    
    recordEvent('periodic_metrics_collection');
  }

  /// Get memory information
  Map<String, double> _getMemoryInfo() {
    try {
      // This is a simplified implementation
      // In a real app, you might use platform-specific code to get accurate memory info
      return {
        'used': 0.0,
        'available': 0.0,
        'total': 0.0,
      };
    } catch (e) {
      Logger.error('Error getting memory info: $e');
      return {};
    }
  }

  /// Profile a function execution
  static Future<T> profile<T>(
    String operation,
    Future<T> Function() function,
  ) async {
    final monitor = PerformanceMonitor();
    monitor.startTimer(operation);
    
    try {
      final result = await function();
      monitor.stopTimer(operation);
      return result;
    } catch (e) {
      monitor.stopTimer(operation);
      monitor.recordEvent('operation_failed', data: {
        'operation': operation,
        'error': e.toString(),
      });
      rethrow;
    }
  }

  /// Profile a synchronous function execution
  static T profileSync<T>(
    String operation,
    T Function() function,
  ) {
    final monitor = PerformanceMonitor();
    monitor.startTimer(operation);
    
    try {
      final result = function();
      monitor.stopTimer(operation);
      return result;
    } catch (e) {
      monitor.stopTimer(operation);
      monitor.recordEvent('operation_failed', data: {
        'operation': operation,
        'error': e.toString(),
      });
      rethrow;
    }
  }
}

/// Performance event model
class PerformanceEvent {
  final String name;
  final DateTime timestamp;
  final Map<String, dynamic>? data;

  PerformanceEvent({
    required this.name,
    required this.timestamp,
    this.data,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'timestamp': timestamp.toIso8601String(),
      'data': data,
    };
  }

  factory PerformanceEvent.fromJson(Map<String, dynamic> json) {
    return PerformanceEvent(
      name: json['name'],
      timestamp: DateTime.parse(json['timestamp']),
      data: json['data'],
    );
  }
}

/// Performance statistics model
class PerformanceStats {
  final Map<String, MetricStats> metrics = {};

  PerformanceStats();

  /// Get slowest operations
  List<MapEntry<String, MetricStats>> getSlowestOperations({int limit = 5}) {
    final entries = metrics.entries.toList();
    entries.sort((a, b) => b.value.average.compareTo(a.value.average));
    return entries.take(limit).toList();
  }

  /// Get most frequent operations
  List<MapEntry<String, MetricStats>> getMostFrequentOperations({int limit = 5}) {
    final entries = metrics.entries.toList();
    entries.sort((a, b) => b.value.count.compareTo(a.value.count));
    return entries.take(limit).toList();
  }

  /// Get operations with highest variance
  List<MapEntry<String, MetricStats>> getHighestVarianceOperations({int limit = 5}) {
    final entries = metrics.entries.toList();
    entries.sort((a, b) {
      final varianceA = _calculateVariance(a.value);
      final varianceB = _calculateVariance(b.value);
      return varianceB.compareTo(varianceA);
    });
    return entries.take(limit).toList();
  }

  double _calculateVariance(MetricStats stats) {
    // Simplified variance calculation
    return (stats.max - stats.min) / stats.average;
  }
}

/// Metric statistics model
class MetricStats {
  final int count;
  final double average;
  final double min;
  final double max;
  final double median;

  MetricStats({
    required this.count,
    required this.average,
    required this.min,
    required this.max,
    required this.median,
  });

  /// Check if this metric indicates a performance issue
  bool get isSlow => average > 1000; // More than 1 second

  /// Check if this metric has high variance
  bool get hasHighVariance => (max - min) / average > 2.0; // More than 200% variance
}

/// Performance optimization recommendations
class PerformanceOptimizer {
  static List<String> getRecommendations(PerformanceStats stats) {
    final recommendations = <String>[];
    
    // Check for slow operations
    final slowOperations = stats.getSlowestOperations();
    for (final entry in slowOperations) {
      if (entry.value.isSlow) {
        recommendations.add(
          'Optimize "${entry.key}" operation (avg: ${entry.value.average.toStringAsFixed(0)}ms)',
        );
      }
    }
    
    // Check for high variance operations
    final highVarianceOperations = stats.getHighestVarianceOperations();
    for (final entry in highVarianceOperations) {
      if (entry.value.hasHighVariance) {
        recommendations.add(
          'Investigate variance in "${entry.key}" operation (min: ${entry.value.min.toStringAsFixed(0)}ms, max: ${entry.value.max.toStringAsFixed(0)}ms)',
        );
      }
    }
    
    // Check memory usage
    final memoryMetric = stats.metrics['memory_usage_mb'];
    if (memoryMetric != null && memoryMetric.average > 100) {
      recommendations.add(
        'High memory usage detected (avg: ${memoryMetric.average.toStringAsFixed(0)}MB). Consider implementing memory optimization.',
      );
    }
    
    // General recommendations
    if (recommendations.isEmpty) {
      recommendations.add('Performance looks good! Continue monitoring for any degradation.');
    }
    
    return recommendations;
  }
}

/// Widget performance wrapper
class PerformanceWidget extends StatefulWidget {
  final Widget child;
  final String name;

  const PerformanceWidget({
    super.key,
    required this.child,
    required this.name,
  });

  @override
  State<PerformanceWidget> createState() => _PerformanceWidgetState();
}

class _PerformanceWidgetState extends State<PerformanceWidget> {
  @override
  void initState() {
    super.initState();
    PerformanceMonitor().recordEvent('widget_created', data: {
      'name': widget.name,
    });
  }

  @override
  Widget build(BuildContext context) {
    return PerformanceMonitor.profileSync(
      'build_${widget.name}',
      () => widget.child,
    );
  }

  @override
  void dispose() {
    PerformanceMonitor().recordEvent('widget_disposed', data: {
      'name': widget.name,
    });
    super.dispose();
  }
} 