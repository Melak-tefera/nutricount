

import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/nuitration_provider.dart';
import 'package:provider/provider.dart';


import '../widgets/meal_card.dart';

class FoodDiaryScreen extends StatelessWidget {
  const FoodDiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NutritionProvider>(
      builder: (context, nutrition, child) {
        final meals = [...nutrition.meals]
          ..sort((a, b) => b.date.compareTo(a.date));

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Food Diary',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: meals.isEmpty
              ? const Center(
                  child: Text('Your food diary is empty.'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: meals.length,
                  itemBuilder: (context, index) {
                    final meal = meals[index];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (index == 0 ||
                            meals[index - 1].date.year !=
                                meal.date.year ||
                            meals[index - 1].date.month !=
                                meal.date.month ||
                            meals[index - 1].date.day !=
                                meal.date.day)
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 12,
                              bottom: 8,
                            ),
                            child: Text(
                              '${meal.date.day}/${meal.date.month}/${meal.date.year}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        MealCard(
                          meal: meal,
                          onDelete: () {
                            nutrition.deleteMeal(meal.id);
                          },
                        ),
                      ],
                    );
                  },
                ),
        );
      },
    );
  }
}
