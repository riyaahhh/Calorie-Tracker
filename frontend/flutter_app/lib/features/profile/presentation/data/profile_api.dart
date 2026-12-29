import '../../../../core/services/api_client.dart';
import '../../../../core/models/user_profile.dart';

class ProfileApi {
  static Future<Map<String, dynamic>> createProfile({
    required UserProfile profile,
    required int calories,
    required int protein,
    required int carbs,
    required int fat,
  }) async {
    final response = await ApiClient.post(
      '/profiles',
      {
        'name': profile.name,
        'age': profile.age,
        'height': profile.height,
        'weight': profile.weight,
        'activity_level': profile.activityLevel,
        'goal': profile.goal,
        'nutrition_targets': {
          'calories': calories,
          'protein': protein,
          'carbs': carbs,
          'fat': fat,
        },
      },
    );

    return Map<String, dynamic>.from(response);
  }

  static Future<Map<String, dynamic>> getCurrentProfile() async {
    final response = await ApiClient.get('/profiles/current');
    return Map<String, dynamic>.from(response);
  }

  static Future<Map<String, dynamic>> updateProfile({
    required UserProfile profile,
    required int calories,
    required int protein,
    required int carbs,
    required int fat,
  }) async {
    final response = await ApiClient.put(
      '/profiles/current',
      {
        'name': profile.name,
        'age': profile.age,
        'height': profile.height,
        'weight': profile.weight,
        'activity_level': profile.activityLevel,
        'goal': profile.goal,
        'nutrition_targets': {
          'calories': calories,
          'protein': protein,
          'carbs': carbs,
          'fat': fat,
        },
      },
    );

    return Map<String, dynamic>.from(response);
  }
}