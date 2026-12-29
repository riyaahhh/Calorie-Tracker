class UserProfile {
  final String name;
  final int age;
  final double height;
  final double weight;
  final String activityLevel;
  final String goal;

  UserProfile({
    required this.name,
    required this.age,
    required this.height,
    required this.weight,
    required this.activityLevel,
    required this.goal,
  });

  double get activityMultiplier {
    switch (activityLevel) {
      case 'Sedentary':
        return 1.2;
      case 'Lightly active':
        return 1.375;
      case 'Moderately active':
        return 1.55;
      case 'Very active':
        return 1.725;
      case 'Extremely active':
        return 1.9;
      default:
        return 1.2;
    }
  }

  // Approximate starting estimate, not a clinical prescription.
  int get suggestedCalories {
    final maintenance = weight * 24 * activityMultiplier;

    double adjusted = maintenance;

    if (goal == 'Lose weight') adjusted *= 0.9;
    if (goal == 'Gain weight' || goal == 'Build muscle') {
      adjusted *= 1.1;
    }

    return adjusted.round();
  }

  int get suggestedProtein => (weight * 1.6).round();

  int get suggestedFat => (weight * 0.8).round();

  int get suggestedCarbs {
    final remaining =
        suggestedCalories - (suggestedProtein * 4) - (suggestedFat * 9);

    return (remaining > 0 ? remaining / 4 : 0).round();
  }
}

class NutritionTargets {
  final int calories;
  final int protein;
  final int carbs;
  final int fat;

  const NutritionTargets({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  factory NutritionTargets.fromProfile(UserProfile profile) {
    return NutritionTargets(
      calories: profile.suggestedCalories,
      protein: profile.suggestedProtein,
      carbs: profile.suggestedCarbs,
      fat: profile.suggestedFat,
    );
  }

  NutritionTargets copyWith({
    int? calories,
    int? protein,
    int? carbs,
    int? fat,
  }) {
    return NutritionTargets(
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fat: fat ?? this.fat,
    );
  }
}
