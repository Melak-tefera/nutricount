import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/models/daily_summery.dart';

import '../models/meal.dart';

import '../services/database_service.dart';
import '../services/widget_service.dart';
import '../services/date_service.dart';

class NutritionProvider extends ChangeNotifier {
  List<Meal> _meals = [];

  int _calorieGoal = 2800;

  bool _isLoading = false;

  // Getters
  List<Meal> get meals => List.unmodifiable(_meals);

  int get calorieGoal => _calorieGoal;

  bool get isLoading => _isLoading;

  // Get today's meals
  List<Meal> get todayMeals {
    return _meals.where((meal) {
      return DateService.isSameDay(meal.date, DateTime.now());
    }).toList();
  }

  // Calculate today's calories
  double get totalCalories {
    return todayMeals.fold(0, (sum, meal) => sum + meal.calories);
  }

  // Calculate today's protein
  double get totalProtein {
    return todayMeals.fold(0, (sum, meal) => sum + meal.protein);
  }

  // Calculate today's carbohydrates
  double get totalCarbs {
    return todayMeals.fold(0, (sum, meal) => sum + meal.carbs);
  }

  // Calculate today's fat
  double get totalFat {
    return todayMeals.fold(0, (sum, meal) => sum + meal.fat);
  }

  // Daily summary
  DailySummary get dailySummary {
    return DailySummary(
      calories: totalCalories,
      protein: totalProtein,
      carbs: totalCarbs,
      fat: totalFat,
      calorieGoal: _calorieGoal.toDouble(),
    );
  }

  // Load database data
  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _meals = DatabaseService.getMeals();
      _calorieGoal = DatabaseService.getCalorieGoal();

      await syncWidget();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add a new meal
  Future<void> addMeal(Meal meal) async {
    await DatabaseService.saveMeal(meal);

    _meals.add(meal);

    await syncWidget();

    notifyListeners();
  }

  // Update an existing meal
  Future<void> updateMeal(Meal meal) async {
    await DatabaseService.updateMeal(meal);

    final index = _meals.indexWhere((item) => item.id == meal.id);

    if (index != -1) {
      _meals[index] = meal;
    }

    await syncWidget();

    notifyListeners();
  }

  // Delete a meal
  Future<void> deleteMeal(String id) async {
    await DatabaseService.deleteMeal(id);

    _meals.removeWhere((meal) => meal.id == id);

    await syncWidget();

    notifyListeners();
  }

  // Change calorie goal
  Future<void> setCalorieGoal(int goal) async {
    if (goal <= 0) return;

    await DatabaseService.saveCalorieGoal(goal);

    _calorieGoal = goal;

    await syncWidget();

    notifyListeners();
  }

  // Update home screen widget
  Future<void> syncWidget() async {
    await WidgetService.updateWidget(dailySummary);
  }
}
