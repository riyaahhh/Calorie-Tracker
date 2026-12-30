
import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000';

  static Future<Map<String, dynamic>> createProfile({
    required String name,
    required int age,
    required double height,
    required double weight,
    required String activityLevel,
    required String goal,
    required int calories,
    required int protein,
    required int carbs,
    required int fat,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/profiles'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'name': name,
        'age': age,
        'height': height,
        'weight': weight,
        'activity_level': activityLevel,
        'goal': goal,
        'nutrition_targets': {
          'calories': calories,
          'protein': protein,
          'carbs': carbs,
          'fat': fat,
        },
      }),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Profile creation failed: ${response.body}');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  static Future<List<dynamic>> searchFoods(String query) async {
    final uri = Uri.parse('$baseUrl/api/foods').replace(
      queryParameters: {'search': query},
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Food search failed: ${response.body}');
    }

    final result = jsonDecode(response.body);

    return result is List ? result : result['foods'] as List<dynamic>;
  }

  static Future<Map<String, dynamic>> addMealItem({
    required int foodId,
    required String mealType,
    required double quantityGrams,
    required DateTime mealDate,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/meals/items'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'food_id': foodId,
        'meal_type': mealType,
        'quantity_grams': quantityGrams,
        'meal_date':
            '${mealDate.year.toString().padLeft(4, '0')}-'
            '${mealDate.month.toString().padLeft(2, '0')}-'
            '${mealDate.day.toString().padLeft(2, '0')}',
      }),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Meal logging failed: ${response.body}');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
