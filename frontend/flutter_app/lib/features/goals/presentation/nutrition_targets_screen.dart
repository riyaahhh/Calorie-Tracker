
import 'package:calorie_meter/features/dashboard/presentation/dashboard_screen.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/user_profile.dart';
import '../../../../core/services/api_service.dart';
import '../../../dashboard/presentation/dashboard_screen.dart';

class NutritionTargetsScreen extends StatefulWidget {
  final UserProfile profile;

  const NutritionTargetsScreen({
    super.key,
    required this.profile,
  });

  @override
  State<NutritionTargetsScreen> createState() =>
      _NutritionTargetsScreenState();
}

class _NutritionTargetsScreenState
    extends State<NutritionTargetsScreen> {
  late final TextEditingController calories;
  late final TextEditingController protein;
  late final TextEditingController carbs;
  late final TextEditingController fat;

  bool isSaving = false;

  @override
  void initState() {
    super.initState();

    final targets = NutritionTargets.fromProfile(widget.profile);

    calories = TextEditingController(text: '${targets.calories}');
    protein = TextEditingController(text: '${targets.protein}');
    carbs = TextEditingController(text: '${targets.carbs}');
    fat = TextEditingController(text: '${targets.fat}');
  }

  @override
  void dispose() {
    calories.dispose();
    protein.dispose();
    carbs.dispose();
    fat.dispose();
    super.dispose();
  }

  Widget targetField(
    String label,
    TextEditingController controller,
    String unit,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.hotPink, size: 27),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.deepPink,
              ),
            ),
          ),
          SizedBox(
            width: 85,
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            unit,
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> finish() async {
    if (isSaving) return;

    final values = [
      calories.text,
      protein.text,
      carbs.text,
      fat.text,
    ].map(int.tryParse).toList();

    if (values.any((v) => v == null || v <= 0)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid positive targets.'),
        ),
      );
      return;
    }

    final targets = NutritionTargets(
      calories: values[0]!,
      protein: values[1]!,
      carbs: values[2]!,
      fat: values[3]!,
    );

    setState(() {
      isSaving = true;
    });

    try {
      await ApiService.createProfile(
        name: widget.profile.name,
        age: widget.profile.age,
        height: widget.profile.height,
        weight: widget.profile.weight,
        activityLevel: widget.profile.activityLevel,
        goal: widget.profile.goal,
        calories: targets.calories,
        protein: targets.protein,
        carbs: targets.carbs,
        fat: targets.fat,
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => DashboardScreen(
            profile: widget.profile,
            targets: targets,
          ),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to save profile: $e'),
          backgroundColor: Colors.redAccent,
          duration: const Duration(seconds: 5),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Nutrition Targets'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Your daily goals ✨',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.deepPink,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'We have created starting estimates based on your profile. '
            'You can adjust them whenever you need.',
            style: TextStyle(
              color: AppColors.secondaryText,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 28),

          targetField(
            'Calories',
            calories,
            'kcal',
            Icons.local_fire_department,
          ),
          targetField(
            'Protein',
            protein,
            'g',
            Icons.fitness_center,
          ),
          targetField(
            'Carbs',
            carbs,
            'g',
            Icons.grain,
          ),
          targetField(
            'Fat',
            fat,
            'g',
            Icons.water_drop_outlined,
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.lightPink,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              'These are approximate starting estimates, not medical advice. '
              'Your needs may vary.',
              style: TextStyle(
                color: AppColors.deepPink,
                height: 1.5,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(height: 28),

          SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: isSaving ? null : finish,
              child: isSaving
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Create my dashboard'),
            ),
          ),
        ],
      ),
    );
  }
}
