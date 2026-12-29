import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/models/user_profile.dart';
import 'nutrition_targets_screen.dart';

class GoalsSetupScreen extends StatefulWidget {
  final UserProfile profile;

  const GoalsSetupScreen({super.key, required this.profile});

  @override
  State<GoalsSetupScreen> createState() => _GoalsSetupScreenState();
}

class _GoalsSetupScreenState extends State<GoalsSetupScreen> {
  String selected = 'Maintain my weight';

  final goals = [
    (
      'Lose weight',
      'Gradually work towards a lower weight.',
      Icons.trending_down,
    ),
    ('Maintain my weight', 'Maintain your current weight.', Icons.balance),
    ('Gain weight', 'Work towards a higher body weight.', Icons.trending_up),
    (
      'Build muscle',
      'Support strength and muscle development.',
      Icons.fitness_center,
    ),
    ('Eat healthier', 'Focus on balanced nutrition.', Icons.favorite),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Goals')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'What would you like to focus on?',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.deepPink,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Choose what feels right for your journey. You can change this later.',
            style: TextStyle(color: AppColors.secondaryText, height: 1.6),
          ),
          const SizedBox(height: 28),

          ...goals.map((goal) {
            final isSelected = selected == goal.$1;

            return GestureDetector(
              onTap: () => setState(() => selected = goal.$1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.lightPink : AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.hotPink : AppColors.border,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(goal.$3, color: AppColors.hotPink, size: 28),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            goal.$1,
                            style: const TextStyle(
                              color: AppColors.deepPink,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            goal.$2,
                            style: const TextStyle(
                              color: AppColors.secondaryText,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      isSelected ? Icons.check_circle : Icons.circle_outlined,
                      color: AppColors.hotPink,
                    ),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 18),
          SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                final updatedProfile = UserProfile(
                  name: widget.profile.name,
                  age: widget.profile.age,
                  height: widget.profile.height,
                  weight: widget.profile.weight,
                  activityLevel: widget.profile.activityLevel,
                  goal: selected,
                );

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        NutritionTargetsScreen(profile: updatedProfile),
                  ),
                );
              },
              child: const Text('Continue'),
            ),
          ),
        ],
      ),
    );
  }
}
