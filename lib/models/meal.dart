import 'food.dart';

class Meal {
  final String id;
  final String name;
  final DateTime date;
  final List<Food> foods;

  const Meal({
    required this.id,
    required this.name,
    required this.date,
    required this.foods,
  });

  double get calories => foods.fold(0, (sum, food) => sum + food.calories);

  double get protein => foods.fold(0, (sum, food) => sum + food.protein);

  double get carbs => foods.fold(0, (sum, food) => sum + food.carbs);

  double get fat => foods.fold(0, (sum, food) => sum + food.fat);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'date': date.toIso8601String(),
      'foods': foods.map((food) => food.toMap()).toList(),
    };
  }

  factory Meal.fromMap(Map<dynamic, dynamic> map) {
    return Meal(
      id: map['id'] as String,
      name: map['name'] as String,
      date: DateTime.parse(map['date'] as String),
      foods: (map['foods'] as List).map((food) => Food.fromMap(food)).toList(),
    );
  }
}
