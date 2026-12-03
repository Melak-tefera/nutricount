
import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/nuitration_provider.dart';
import 'package:provider/provider.dart';

import '../models/food.dart';
import '../models/meal.dart';


class AddFoodScreen extends StatefulWidget {
  const AddFoodScreen({super.key});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  final _formKey = GlobalKey<FormState>();

  final _foodController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  final _unitController = TextEditingController(text: 'portion');
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatController = TextEditingController();

  String _selectedMeal = 'Breakfast';

  bool _isSaving = false;

  @override
  void dispose() {
    _foodController.dispose();
    _quantityController.dispose();
    _unitController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    super.dispose();
  }

  Widget _numberField(
    String label,
    TextEditingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          final number = double.tryParse(value ?? '');

          if (number == null || !number.isFinite || number < 0) {
            return 'Enter a valid non-negative number';
          }

          return null;
        },
      ),
    );
  }

  Future<void> _saveFood() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final food = Food(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: _foodController.text.trim(),
        quantity: double.parse(_quantityController.text),
        unit: _unitController.text.trim(),
        calories: double.parse(_caloriesController.text),
        protein: double.parse(_proteinController.text),
        carbs: double.parse(_carbsController.text),
        fat: double.parse(_fatController.text),
      );

      final meal = Meal(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: _selectedMeal,
        date: DateTime.now(),
        foods: [food],
      );

      await context.read<NutritionProvider>().addMeal(meal);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Food added successfully!'),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not save food: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Food'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text(
              'Meal information',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: _selectedMeal,
              decoration: const InputDecoration(
                labelText: 'Select meal',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Breakfast',
                  child: Text('Breakfast'),
                ),
                DropdownMenuItem(
                  value: 'Lunch',
                  child: Text('Lunch'),
                ),
                DropdownMenuItem(
                  value: 'Dinner',
                  child: Text('Dinner'),
                ),
                DropdownMenuItem(
                  value: 'Snacks',
                  child: Text('Snacks'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedMeal = value);
                }
              },
            ),

            const SizedBox(height: 25),

            const Text(
              'Food ingredients',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _foodController,
              decoration: const InputDecoration(
                labelText: 'Food name',
                hintText: 'e.g. Potato',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter food name';
                }
                return null;
              },
            ),

            const SizedBox(height: 14),

            _numberField('Quantity', _quantityController),

            TextFormField(
              controller: _unitController,
              decoration: const InputDecoration(
                labelText: 'Unit',
                hintText: 'e.g. grams, pieces, cups',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter a unit';
                }
                return null;
              },
            ),

            const SizedBox(height: 25),

            const Text(
              'Nutrition information',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            _numberField(
              'Total calories (kcal)',
              _caloriesController,
            ),

            _numberField(
              'Protein (g)',
              _proteinController,
            ),

            _numberField(
              'Carbohydrates (g)',
              _carbsController,
            ),

            _numberField(
              'Fat (g)',
              _fatController,
            ),

            const SizedBox(height: 15),

            const Text(
              'Enter nutritional values for the entire quantity above.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              height: 55,
              child: ElevatedButton.icon(
                onPressed: _isSaving ? null : _saveFood,
                icon: const Icon(Icons.add),
                label: Text(
                  _isSaving ? 'Saving...' : 'Save Food',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A34A),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

