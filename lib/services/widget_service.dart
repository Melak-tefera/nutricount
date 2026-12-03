import 'package:flutter_application_1/models/daily_summery.dart';
import 'package:home_widget/home_widget.dart';

class WidgetService {
  static const String androidWidgetName = 'NutritionWidgetProvider';

  // Send nutrition data to Android widget
  static Future<void> updateWidget(DailySummary summary) async {
    await HomeWidget.saveWidgetData<double>('calories', summary.calories);

    await HomeWidget.saveWidgetData<double>('calorieGoal', summary.calorieGoal);

    await HomeWidget.saveWidgetData<double>('protein', summary.protein);

    await HomeWidget.saveWidgetData<double>('carbs', summary.carbs);

    await HomeWidget.saveWidgetData<double>('fat', summary.fat);

    await HomeWidget.saveWidgetData<double>('progress', summary.progress);

    // Request Android widget refresh
    await HomeWidget.updateWidget(androidName: androidWidgetName);
  }
}
