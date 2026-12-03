

import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/nuitration_provider.dart';
import 'package:provider/provider.dart';


import '../widgets/progress_ring.dart';
import '../widgets/macro_card.dart';
import '../widgets/calorie_card.dart';
import '../widgets/meal_card.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback onAddFood;

  const DashboardScreen({
    super.key,
    required this.onAddFood,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<NutritionProvider>(
      builder: (context, nutrition, child) {
        final summary = nutrition.dailySummary;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'NutriTrack',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () => nutrition.syncWidget(),
                icon: const Icon(Icons.sync),
                tooltip: 'Refresh widget',
              ),
            ],
          ),
          body: nutrition.isLoading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : RefreshIndicator(
                  onRefresh: nutrition.loadData,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const Text(
                        'Your daily nutrition',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Track your progress and build muscle.',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),

                      const SizedBox(height: 24),

                      Center(
                        child: ProgressRing(
                          progress: summary.progress,
                          calories: summary.calories,
                          goal: summary.calorieGoal,
                        ),
                      ),

                      const SizedBox(height: 24),

                      CalorieCard(
                        calories: summary.calories,
                        goal: summary.calorieGoal,
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        'Macronutrients',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          MacroCard(
                            title: 'Protein',
                            value: summary.protein,
                            unit: 'g',
                            color: Colors.green,
                            icon: Icons.fitness_center,
                          ),
                          const SizedBox(width: 8),
                          MacroCard(
                            title: 'Carbs',
                            value: summary.carbs,
                            unit: 'g',
                            color: Colors.orange,
                            icon: Icons.bakery_dining,
                          ),
                          const SizedBox(width: 8),
                          MacroCard(
                            title: 'Fat',
                            value: summary.fat,
                            unit: 'g',
                            color: Colors.blue,
                            icon: Icons.water_drop,
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Today's meals",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: onAddFood,
                            child: const Text('+ Add food'),
                          ),
                        ],
                      ),

                      if (nutrition.todayMeals.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(25),
                          child: Center(
                            child: Text(
                              'No meals recorded yet.\nStart by adding your food!',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),

                      ...nutrition.todayMeals.map(
                        (meal) => MealCard(
                          meal: meal,
                          onDelete: () {
                            nutrition.deleteMeal(meal.id);
                          },
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: onAddFood,
            backgroundColor: const Color(0xFF16A34A),
            foregroundColor: Colors.white,
            icon: const Icon(Icons.add),
            label: const Text('Add food'),
          ),
        );
      },
    );
  }
}
