
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../data/food_catalog.dart';
import '../models/food_item.dart';

class FoodSearchScreen extends StatefulWidget {
  const FoodSearchScreen({super.key});

  @override
  State<FoodSearchScreen> createState() => _FoodSearchScreenState();
}

class _FoodSearchScreenState extends State<FoodSearchScreen> {
  final searchController = TextEditingController();
  String selectedCategory = 'All';
  FoodItem? selectedFood;
  double grams = 100;

  final categories = [
    'All', 'Indian', 'Protein', 'Dairy',
    'Fruit', 'Grains', 'Nuts', 'Vegetables',
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<FoodItem> get filteredFoods {
    return FoodCatalog.foods.where((food) {
      final matchesSearch = food.name.toLowerCase().contains(
        searchController.text.toLowerCase(),
      );
      final matchesCategory = selectedCategory == 'All' ||
          food.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  Widget nutritionValue(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(
          color: AppColors.deepPink,
          fontSize: 17,
          fontWeight: FontWeight.w800,
        )),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(
          color: AppColors.secondaryText,
          fontSize: 11,
        )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final food = selectedFood;
    final nutrition = food?.nutritionFor(grams);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add food'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search food... e.g. roti, paneer',
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.hotPink,
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    searchController.clear();
                    setState(() {});
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
            ),
          ),

          SizedBox(
            height: 46,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = categories[index];
                final active = selectedCategory == category;

                return ChoiceChip(
                  label: Text(category),
                  selected: active,
                  onSelected: (_) => setState(() {
                    selectedCategory = category;
                    selectedFood = null;
                  }),
                  selectedColor: AppColors.softPink,
                  backgroundColor: AppColors.white,
                  labelStyle: TextStyle(
                    color: active
                        ? AppColors.deepPink
                        : AppColors.secondaryText,
                    fontWeight: FontWeight.w600,
                  ),
                  side: BorderSide(
                    color: active
                        ? AppColors.hotPink
                        : AppColors.border,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: selectedFood == null
                ? filteredFoods.isEmpty
                    ? const Center(
                        child: Text(
                          'No foods found. Try another search.',
                          style: TextStyle(
                            color: AppColors.secondaryText,
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(20),
                        itemCount: filteredFoods.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final item = filteredFoods[index];

                          return ListTile(
                            tileColor: AppColors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: const BorderSide(
                                color: AppColors.border,
                              ),
                            ),
                            leading: Container(
                              height: 44,
                              width: 44,
                              decoration: BoxDecoration(
                                color: AppColors.lightPink,
                                borderRadius: BorderRadius.circular(13),
                              ),
                              child: const Icon(
                                Icons.restaurant_rounded,
                                color: AppColors.hotPink,
                              ),
                            ),
                            title: Text(
                              item.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.deepPink,
                              ),
                            ),
                            subtitle: Text(
                              '${item.calories.round()} kcal · per 100g',
                              style: const TextStyle(
                                color: AppColors.secondaryText,
                                fontSize: 12,
                              ),
                            ),
                            trailing: const Icon(
                              Icons.add_circle_outline,
                              color: AppColors.hotPink,
                            ),
                            onTap: () => setState(() {
                              selectedFood = item;
                              grams = 100;
                            }),
                          );
                        },
                      )
                : _buildServingEditor(food!, nutrition!),
          ),
        ],
      ),
    );
  }

  Widget _buildServingEditor(
    FoodItem food,
    Map<String, dynamic> nutrition,
  ) {
    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        Icon(
          Icons.restaurant_menu_rounded,
          color: AppColors.hotPink,
          size: 48,
        ),
        const SizedBox(height: 14),
        Text(
          food.name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.deepPink,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Nutrition is calculated from the selected quantity.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.secondaryText),
        ),
        const SizedBox(height: 28),

        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              const Text(
                'Serving quantity',
                style: TextStyle(
                  color: AppColors.deepPink,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton.filledTonal(
                    onPressed: () => setState(() {
                      grams = (grams - 10).clamp(10, 2000);
                    }),
                    icon: const Icon(Icons.remove),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    '${grams.round()} g',
                    style: const TextStyle(
                      color: AppColors.deepPink,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 20),
                  IconButton.filledTonal(
                    onPressed: () => setState(() {
                      grams = (grams + 10).clamp(10, 2000);
                    }),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              Slider(
                value: grams,
                min: 10,
                max: 500,
                divisions: 49,
                activeColor: AppColors.hotPink,
                inactiveColor: AppColors.lightPink,
                onChanged: (value) => setState(() => grams = value),
              ),
              Text(
                'Based on ${grams.round()} grams',
                style: const TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.lightPink,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            children: [
              Text(
                '${nutrition['calories']}',
                style: const TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                  color: AppColors.deepPink,
                ),
              ),
              const Text(
                'CALORIES (KCAL)',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.5,
                  color: AppColors.secondaryText,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  nutritionValue('Protein', '${nutrition['protein']}g'),
                  nutritionValue('Carbs', '${nutrition['carbs']}g'),
                  nutritionValue('Fat', '${nutrition['fat']}g'),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        SizedBox(
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context, {
                'name': food.name,
                ...nutrition,
                'quantity': grams.round(),
              });
            },
            child: const Text('Add to my diary'),
          ),
        ),

        TextButton(
          onPressed: () => setState(() {
            selectedFood = null;
          }),
          child: const Text(
            'Choose another food',
            style: TextStyle(color: AppColors.hotPink),
          ),
        ),
      ],
    );
  }
}
