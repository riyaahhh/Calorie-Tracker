
class FoodItem {
  final String id;
  final String name;
  final String category;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;

  const FoodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  // All nutrition values are stored per 100 grams.
  double calculate(double value, double grams) => value * grams / 100;

  Map<String, dynamic> nutritionFor(double grams) {
    return {
      'calories': calculate(calories, grams).round(),
      'protein': calculate(protein, grams).round(),
      'carbs': calculate(carbs, grams).round(),
      'fat': calculate(fat, grams).round(),
    };
  }
}
