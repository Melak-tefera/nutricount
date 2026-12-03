
import 'package:flutter/material.dart';

class CalorieCard extends StatelessWidget {
  final double calories;
  final double goal;

  const CalorieCard({
    super.key,
    required this.calories,
    required this.goal,
  });

  @override
  Widget build(BuildContext context) {
    final remaining = (goal - calories).clamp(
      0.0,
      double.infinity,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF16A34A),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Calories remaining',
            style: TextStyle(
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${remaining.toStringAsFixed(0)} kcal',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${calories.toStringAsFixed(0)} consumed out of ${goal.toStringAsFixed(0)} kcal',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
