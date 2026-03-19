import 'package:flutter/material.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  final double progress;
  final double size;
  final Color? color;
  final Color? backgroundColor;
  final double strokeWidth;
  final String? label;
  final bool showPercentage;

  const ProgressIndicatorWidget({
    super.key,
    required this.progress,
    this.size = 60,
    this.color,
    this.backgroundColor,
    this.strokeWidth = 6,
    this.label,
    this.showPercentage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            strokeWidth: strokeWidth,
            backgroundColor: backgroundColor ?? Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(
              color ?? const Color(0xFF6C63FF),
            ),
          ),
        ),
        if (showPercentage)
          Text(
            '${(progress * 100).toInt()}%',
            style: TextStyle(
              fontSize: size * 0.2,
              fontWeight: FontWeight.bold,
              color: color ?? const Color(0xFF6C63FF),
            ),
          )
        else if (label != null)
          Text(
            label!,
            style: TextStyle(
              fontSize: size * 0.25,
              fontWeight: FontWeight.bold,
              color: color ?? const Color(0xFF6C63FF),
            ),
          ),
      ],
    );
  }
}

// Widget para barra de progreso horizontal
class HorizontalProgressBar extends StatelessWidget {
  final double progress;
  final double height;
  final Color? color;
  final Color? backgroundColor;
  final String? leftLabel;
  final String? rightLabel;
  final bool showPercentage;

  const HorizontalProgressBar({
    super.key,
    required this.progress,
    this.height = 8,
    this.color,
    this.backgroundColor,
    this.leftLabel,
    this.rightLabel,
    this.showPercentage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (leftLabel != null || rightLabel != null || showPercentage)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (leftLabel != null)
                  Text(
                    leftLabel!,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                if (showPercentage)
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: color ?? const Color(0xFF6C63FF),
                    ),
                  ),
                if (rightLabel != null)
                  Text(
                    rightLabel!,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
              ],
            ),
          ),
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: height,
              decoration: BoxDecoration(
                color: backgroundColor ?? Colors.grey[300],
                borderRadius: BorderRadius.circular(height / 2),
              ),
            ),
            Container(
              width:
                  MediaQuery.of(context).size.width * progress.clamp(0.0, 1.0),
              height: height,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    color ?? const Color(0xFF6C63FF),
                    (color ?? const Color(0xFF6C63FF)).withOpacity(0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(height / 2),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Widget para indicador de progreso de tareas diarias
class DailyProgressIndicator extends StatelessWidget {
  final int completed;
  final int total;
  final double size;

  const DailyProgressIndicator({
    super.key,
    required this.completed,
    required this.total,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {
    final progress = total > 0 ? completed / total : 0.0;

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: size * 0.1,
            backgroundColor: Colors.grey[300],
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF6C63FF)),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$completed',
              style: TextStyle(
                fontSize: size * 0.25,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF6C63FF),
              ),
            ),
            Text(
              'of $total',
              style: TextStyle(fontSize: size * 0.15, color: Colors.grey[600]),
            ),
          ],
        ),
      ],
    );
  }
}
