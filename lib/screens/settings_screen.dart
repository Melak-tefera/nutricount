

import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/nuitration_provider.dart';
import 'package:provider/provider.dart';



class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _goalController;

  @override
  void initState() {
    super.initState();

    final goal = context.read<NutritionProvider>().calorieGoal;

    _goalController = TextEditingController(
      text: goal.toString(),
    );
  }

  @override
  void dispose() {
    _goalController.dispose();
    super.dispose();
  }

  Future<void> _saveGoal() async {
    final goal = int.tryParse(_goalController.text);

    if (goal == null || goal <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid calorie goal.'),
        ),
      );
      return;
    }

    await context.read<NutritionProvider>().setCalorieGoal(goal);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Calorie goal updated!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Nutrition goals',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),

          TextField(
            controller: _goalController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Daily calorie target',
              suffixText: 'kcal',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 15),

          ElevatedButton(
            onPressed: _saveGoal,
            child: const Text('Save calorie goal'),
          ),

          const SizedBox(height: 30),

          const Divider(),

          const ListTile(
            leading: Icon(Icons.fitness_center),
            title: Text('Muscle building'),
            subtitle: Text('Track your daily nutrition intake'),
          ),

          const ListTile(
            leading: Icon(Icons.storage),
            title: Text('Local storage'),
            subtitle: Text('Your meals are stored on your device'),
          ),

          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('About NutriTrack'),
            subtitle: Text('Version 1.0.0'),
          ),
        ],
      ),
    );
  }
}
