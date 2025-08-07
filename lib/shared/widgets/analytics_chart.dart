import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/analytics_model.dart';

class AnalyticsChart extends ConsumerWidget {
  final ChartData chartData;
  final double height;
  final bool showGrid;
  final bool showLegend;

  const AnalyticsChart({
    super.key,
    required this.chartData,
    this.height = 200,
    this.showGrid = true,
    this.showLegend = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Chart Header
            Row(
              children: [
                Icon(
                  _getChartIcon(chartData.type),
                  color: _getColorScheme(chartData.colorScheme),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    chartData.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  chartData.unit,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Chart Content
            SizedBox(
              height: height,
              child: chartData.type == 'line' 
                  ? _buildLineChart(chartData, colorScheme)
                  : _buildBarChart(chartData, colorScheme),
            ),
            
            // Legend
            if (showLegend) ...[
              const SizedBox(height: 8),
              _buildLegend(chartData, colorScheme, theme),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLineChart(ChartData chartData, ColorScheme colorScheme) {
    final dataPoints = chartData.dataPoints;
    if (dataPoints.isEmpty) {
      return _buildEmptyChart();
    }

    final maxValue = dataPoints.map((p) => p.value).reduce((a, b) => a > b ? a : b);
    final minValue = dataPoints.map((p) => p.value).reduce((a, b) => a < b ? a : b);
    final valueRange = maxValue - minValue;

    return CustomPaint(
      size: Size.infinite,
      painter: LineChartPainter(
        dataPoints: dataPoints,
        color: _getColorScheme(chartData.colorScheme),
        backgroundColor: colorScheme.surface,
        gridColor: showGrid ? colorScheme.outline.withOpacity(0.2) : Colors.transparent,
        minValue: minValue,
        maxValue: maxValue,
        valueRange: valueRange,
      ),
    );
  }

  Widget _buildBarChart(ChartData chartData, ColorScheme colorScheme) {
    final dataPoints = chartData.dataPoints;
    if (dataPoints.isEmpty) {
      return _buildEmptyChart();
    }

    final maxValue = dataPoints.map((p) => p.value).reduce((a, b) => a > b ? a : b);
    final minValue = dataPoints.map((p) => p.value).reduce((a, b) => a < b ? a : b);
    final valueRange = maxValue - minValue;

    return CustomPaint(
      size: Size.infinite,
      painter: BarChartPainter(
        dataPoints: dataPoints,
        color: _getColorScheme(chartData.colorScheme),
        backgroundColor: colorScheme.surface,
        gridColor: showGrid ? colorScheme.outline.withOpacity(0.2) : Colors.transparent,
        minValue: minValue,
        maxValue: maxValue,
        valueRange: valueRange,
      ),
    );
  }

  Widget _buildEmptyChart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bar_chart_outlined,
            size: 48,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 8),
          Text(
            'No data available',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(ChartData chartData, ColorScheme colorScheme, ThemeData theme) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: _getColorScheme(chartData.colorScheme),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          chartData.title,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  IconData _getChartIcon(String type) {
    switch (type) {
      case 'line':
        return Icons.show_chart;
      case 'bar':
        return Icons.bar_chart;
      case 'pie':
        return Icons.pie_chart;
      default:
        return Icons.analytics;
    }
  }

  Color _getColorScheme(ChartColorScheme colorScheme) {
    switch (colorScheme) {
      case ChartColorScheme.green:
        return Colors.green;
      case ChartColorScheme.blue:
        return Colors.blue;
      case ChartColorScheme.orange:
        return Colors.orange;
      case ChartColorScheme.red:
        return Colors.red;
      case ChartColorScheme.purple:
        return Colors.purple;
      case ChartColorScheme.teal:
        return Colors.teal;
      default:
        return Colors.blue;
    }
  }
}

class LineChartPainter extends CustomPainter {
  final List<DataPoint> dataPoints;
  final Color color;
  final Color backgroundColor;
  final Color gridColor;
  final double minValue;
  final double maxValue;
  final double valueRange;

  LineChartPainter({
    required this.dataPoints,
    required this.color,
    required this.backgroundColor,
    required this.gridColor,
    required this.minValue,
    required this.maxValue,
    required this.valueRange,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (dataPoints.isEmpty) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final fillPaint = Paint()
      ..color = color.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    final path = Path();
    final fillPath = Path();

    final width = size.width;
    final height = size.height;
    final padding = 20.0;

    final chartWidth = width - 2 * padding;
    final chartHeight = height - 2 * padding;

    // Draw grid lines
    _drawGrid(canvas, size, padding);

    // Draw data line
    for (int i = 0; i < dataPoints.length; i++) {
      final point = dataPoints[i];
      final x = padding + (i / (dataPoints.length - 1)) * chartWidth;
      final y = padding + chartHeight - ((point.value - minValue) / valueRange) * chartHeight;

      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    // Complete fill path
    fillPath.lineTo(padding + chartWidth, padding + chartHeight);
    fillPath.lineTo(padding, padding + chartHeight);
    fillPath.close();

    // Draw fill and line
    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);

    // Draw data points
    _drawDataPoints(canvas, size, padding);
  }

  void _drawGrid(Canvas canvas, Size size, double padding) {
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    final width = size.width;
    final height = size.height;
    final chartWidth = width - 2 * padding;
    final chartHeight = height - 2 * padding;

    // Horizontal grid lines
    for (int i = 0; i <= 4; i++) {
      final y = padding + (i / 4) * chartHeight;
      canvas.drawLine(
        Offset(padding, y),
        Offset(padding + chartWidth, y),
        gridPaint,
      );
    }

    // Vertical grid lines
    for (int i = 0; i <= 4; i++) {
      final x = padding + (i / 4) * chartWidth;
      canvas.drawLine(
        Offset(x, padding),
        Offset(x, padding + chartHeight),
        gridPaint,
      );
    }
  }

  void _drawDataPoints(Canvas canvas, Size size, double padding) {
    final pointPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final width = size.width;
    final height = size.height;
    final chartWidth = width - 2 * padding;
    final chartHeight = height - 2 * padding;

    for (int i = 0; i < dataPoints.length; i++) {
      final point = dataPoints[i];
      final x = padding + (i / (dataPoints.length - 1)) * chartWidth;
      final y = padding + chartHeight - ((point.value - minValue) / valueRange) * chartHeight;

      canvas.drawCircle(Offset(x, y), 3, pointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class BarChartPainter extends CustomPainter {
  final List<DataPoint> dataPoints;
  final Color color;
  final Color backgroundColor;
  final Color gridColor;
  final double minValue;
  final double maxValue;
  final double valueRange;

  BarChartPainter({
    required this.dataPoints,
    required this.color,
    required this.backgroundColor,
    required this.gridColor,
    required this.minValue,
    required this.maxValue,
    required this.valueRange,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (dataPoints.isEmpty) return;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final width = size.width;
    final height = size.height;
    final padding = 20.0;

    final chartWidth = width - 2 * padding;
    final chartHeight = height - 2 * padding;

    // Draw grid lines
    _drawGrid(canvas, size, padding);

    // Draw bars
    final barWidth = chartWidth / dataPoints.length * 0.8;
    final barSpacing = chartWidth / dataPoints.length * 0.2;

    for (int i = 0; i < dataPoints.length; i++) {
      final point = dataPoints[i];
      final barHeight = ((point.value - minValue) / valueRange) * chartHeight;
      final x = padding + i * (barWidth + barSpacing) + barSpacing / 2;
      final y = padding + chartHeight - barHeight;

      final rect = Rect.fromLTWH(x, y, barWidth, barHeight);
      canvas.drawRect(rect, paint);
    }
  }

  void _drawGrid(Canvas canvas, Size size, double padding) {
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    final width = size.width;
    final height = size.height;
    final chartWidth = width - 2 * padding;
    final chartHeight = height - 2 * padding;

    // Horizontal grid lines
    for (int i = 0; i <= 4; i++) {
      final y = padding + (i / 4) * chartHeight;
      canvas.drawLine(
        Offset(padding, y),
        Offset(padding + chartWidth, y),
        gridPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
} 