class DailySummary {
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final double calorieGoal;

  const DailySummary({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.calorieGoal,
  });

  double get remainingCalories =>
      (calorieGoal - calories).clamp(0, double.infinity).toDouble();

  double get progress => (calories / calorieGoal).clamp(0.0, 1.0).toDouble();

  bool get goalReached => calories >= calorieGoal;
}
