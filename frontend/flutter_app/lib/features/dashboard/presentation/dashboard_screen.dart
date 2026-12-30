import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/models/user_profile.dart';
import '../../food/presentation/food_search_screen.dart';
import '../../food/presentation/food_scan_screen.dart';

class DashboardScreen extends StatefulWidget {
  final UserProfile profile;
  final NutritionTargets targets;

  const DashboardScreen({
    super.key,
    required this.profile,
    required this.targets,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Map<String, dynamic>> meals = [
    {
      'name': 'Breakfast',
      'icon': Icons.wb_sunny_outlined,
      'foods': <Map<String, dynamic>>[],
    },
    {
      'name': 'Lunch',
      'icon': Icons.lunch_dining_outlined,
      'foods': <Map<String, dynamic>>[],
    },
    {
      'name': 'Dinner',
      'icon': Icons.dinner_dining_outlined,
      'foods': <Map<String, dynamic>>[],
    },
    {
      'name': 'Snacks',
      'icon': Icons.cookie_outlined,
      'foods': <Map<String, dynamic>>[],
    },
  ];

  int get totalCalories => meals.fold(
    0,
    (sum, meal) =>
        sum +
        (meal['foods'] as List).fold(
          0,
          (s, food) => s + (food['calories'] as int),
        ),
  );

  int macroTotal(String macro) => meals.fold(
    0,
    (sum, meal) =>
        sum +
        (meal['foods'] as List).fold(0, (s, food) => s + (food[macro] as int)),
  );


Future<void> addFood(int index) async {
  final result = await Navigator.push<Map<String, dynamic>>(
    context,
    MaterialPageRoute(
      builder: (_) => const FoodSearchScreen(),
    ),
  );

  if (result != null && mounted) {
    setState(() {
      (meals[index]['foods'] as List<Map<String, dynamic>>).add(result);
    });
  }
}


  Widget macroCard(String name, int consumed, int target) {
    final progress = target > 0 ? (consumed / target).clamp(0.0, 1.0) : 0.0;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                color: AppColors.secondaryText,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$consumed / $target g',
              style: const TextStyle(
                color: AppColors.deepPink,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              borderRadius: BorderRadius.circular(10),
              backgroundColor: AppColors.lightPink,
              color: AppColors.hotPink,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final remaining = widget.targets.calories - totalCalories;
    final progress = widget.targets.calories > 0
        ? (totalCalories / widget.targets.calories).clamp(0.0, 1.0)
        : 0.0;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Calorie Meter',
          style: TextStyle(
            color: AppColors.deepPink,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: CircleAvatar(
              backgroundColor: AppColors.lightPink,
              child: Text(
                widget.profile.name.isNotEmpty
                    ? widget.profile.name[0].toUpperCase()
                    : '?',
                style: const TextStyle(
                  color: AppColors.deepPink,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
        children: [
          Text(
            'Hello, ${widget.profile.name} 💗',
            style: const TextStyle(
              color: AppColors.deepPink,
              fontSize: 25,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Here is your nutrition overview for today.',
            style: TextStyle(color: AppColors.secondaryText),
          ),
          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.hotPink, AppColors.deepPink],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'DAILY CALORIES',
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$totalCalories',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 9, left: 7),
                      child: Text(
                        'kcal consumed',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 11,
                    backgroundColor: Colors.white30,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${widget.targets.calories} kcal goal',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    Text(
                      remaining >= 0
                          ? '$remaining kcal left'
                          : '${remaining.abs()} kcal over',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),
          const Text(
            'Your macros',
            style: TextStyle(
              color: AppColors.deepPink,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              macroCard(
                'Protein',
                macroTotal('protein'),
                widget.targets.protein,
              ),
              const SizedBox(width: 10),
              macroCard('Carbs', macroTotal('carbs'), widget.targets.carbs),
              const SizedBox(width: 10),
              macroCard('Fat', macroTotal('fat'), widget.targets.fat),
            ],
          ),

          const SizedBox(height: 28),
          const Text(
            'Today’s meals',
            style: TextStyle(
              color: AppColors.deepPink,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 13),

          ...List.generate(meals.length, (index) {
            final meal = meals[index];
            final foods = meal['foods'] as List<Map<String, dynamic>>;
            final mealCalories = foods.fold<int>(
              0,
              (sum, food) => sum + (food['calories'] as int),
            );

            return Container(
              margin: const EdgeInsets.only(bottom: 13),
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        meal['icon'] as IconData,
                        color: AppColors.hotPink,
                        size: 25,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          meal['name'] as String,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.deepPink,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      Text(
                        '$mealCalories kcal',
                        style: const TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 12,
                        ),
                      ),
                      IconButton(
                        onPressed: () => addFood(index),
                        icon: const Icon(
                          Icons.add_circle,
                          color: AppColors.hotPink,
                        ),
                      ),
                    ],
                  ),
                  if (foods.isNotEmpty) ...[
                    const Divider(color: AppColors.border),
                    ...foods.map(
                      (food) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          children: [
                            Expanded(child: Text(food['name'] as String)),
                            Text(
                              '${food['calories']} kcal',
                              style: const TextStyle(
                                color: AppColors.secondaryText,
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                setState(() => foods.remove(food));
                              },
                              icon: const Icon(
                                Icons.close,
                                size: 17,
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ] else
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'No food added yet',
                        style: TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
  backgroundColor: AppColors.hotPink,
  foregroundColor: Colors.white,
  icon: const Icon(Icons.camera_alt_outlined),
  label: const Text('Scan Food'),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const FoodScanScreen(),
      ),
    );
  },
),
    );
  }
}
