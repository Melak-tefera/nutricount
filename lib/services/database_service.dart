import 'package:hive_flutter/hive_flutter.dart';

import '../models/meal.dart';

class DatabaseService {
  static late Box<Map> _mealBox;
  static late Box<dynamic> _settingsBox;

  // Initialize database
  static Future<void> init() async {
    await Hive.initFlutter();

    _mealBox = await Hive.openBox<Map>('meals');
    _settingsBox = await Hive.openBox('settings');
  }

  // Save a meal
  static Future<void> saveMeal(Meal meal) async {
    await _mealBox.put(meal.id, meal.toMap());
  }

  // Get all meals
  static List<Meal> getMeals() {
    return _mealBox.values.map((meal) => Meal.fromMap(meal)).toList();
  }

  // Update meal
  static Future<void> updateMeal(Meal meal) async {
    await _mealBox.put(meal.id, meal.toMap());
  }

  // Delete meal
  static Future<void> deleteMeal(String id) async {
    await _mealBox.delete(id);
  }

  // Get calorie goal
  static int getCalorieGoal() {
    return _settingsBox.get('calorieGoal', defaultValue: 2800) as int;
  }

  // Save calorie goal
  static Future<void> saveCalorieGoal(int goal) async {
    await _settingsBox.put('calorieGoal', goal);
  }

  // Clear all meals
  static Future<void> clearMeals() async {
    await _mealBox.clear();
  }
}
