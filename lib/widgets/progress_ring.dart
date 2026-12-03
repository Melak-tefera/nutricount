
import 'package:flutter/material.dart';

class ProgressRing extends StatelessWidget {
  final double progress;
  final double calories;
  final double goal;

  const ProgressRing({
    super.key,
    required this.progress,
    required this.calories,
    required this.goal,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (progress * 100).round();

    return SizedBox(
      width: 190,
      height: 190,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 13,
              strokeCap: StrokeCap.round,
              backgroundColor: Colors.green.shade100,
              valueColor: const AlwaysStoppedAnimation(
                Color(0xFF16A34A),
              ),
            ),
          ),

          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'CALORIES',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                calories.toStringAsFixed(0),
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'of ${goal.toStringAsFixed(0)} kcal',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                '$percentage% completed',
                style: const TextStyle(
                  color: Color(0xFF16A34A),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
