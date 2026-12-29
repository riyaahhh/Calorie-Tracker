
import 'package:calorie_meter/features/food/models/food_item.dart';

import '../models/food_item.dart';

class FoodCatalog {
  static const List<FoodItem> foods = [
    // Indian staples
    FoodItem(id: 'rice', name: 'Cooked white rice', category: 'Indian',
        calories: 130, protein: 2.7, carbs: 28, fat: 0.3),
    FoodItem(id: 'roti', name: 'Wheat roti', category: 'Indian',
        calories: 297, protein: 9, carbs: 55, fat: 3.7),
    FoodItem(id: 'dal', name: 'Cooked dal', category: 'Indian',
        calories: 116, protein: 9, carbs: 20, fat: 0.4),
    FoodItem(id: 'paneer', name: 'Paneer', category: 'Indian',
        calories: 265, protein: 18.3, carbs: 1.2, fat: 20.8),
    FoodItem(id: 'idli', name: 'Idli', category: 'Indian',
        calories: 146, protein: 4.5, carbs: 29, fat: 0.7),
    FoodItem(id: 'dosa', name: 'Plain dosa', category: 'Indian',
        calories: 168, protein: 4, carbs: 28, fat: 4),
    FoodItem(id: 'poha', name: 'Poha', category: 'Indian',
        calories: 130, protein: 2.5, carbs: 25, fat: 2.5),
    FoodItem(id: 'upma', name: 'Vegetable upma', category: 'Indian',
        calories: 150, protein: 4, carbs: 25, fat: 4),
    FoodItem(id: 'rajma', name: 'Cooked rajma', category: 'Indian',
        calories: 127, protein: 8.7, carbs: 22.8, fat: 0.5),
    FoodItem(id: 'chole', name: 'Cooked chole', category: 'Indian',
        calories: 164, protein: 8.9, carbs: 27.4, fat: 2.6),
    FoodItem(id: 'curd', name: 'Plain curd', category: 'Indian',
        calories: 61, protein: 3.5, carbs: 4.7, fat: 3.3),
    FoodItem(id: 'khichdi', name: 'Moong dal khichdi', category: 'Indian',
        calories: 120, protein: 4, carbs: 20, fat: 2.5),

    // Protein sources
    FoodItem(id: 'egg', name: 'Boiled egg', category: 'Protein',
        calories: 155, protein: 12.6, carbs: 1.1, fat: 10.6),
    FoodItem(id: 'chicken', name: 'Cooked chicken breast', category: 'Protein',
        calories: 165, protein: 31, carbs: 0, fat: 3.6),
    FoodItem(id: 'fish', name: 'Cooked fish', category: 'Protein',
        calories: 128, protein: 26, carbs: 0, fat: 2.7),
    FoodItem(id: 'tofu', name: 'Tofu', category: 'Protein',
        calories: 76, protein: 8, carbs: 1.9, fat: 4.8),
    FoodItem(id: 'milk', name: 'Whole milk', category: 'Dairy',
        calories: 61, protein: 3.2, carbs: 4.8, fat: 3.3),

    // Fruits
    FoodItem(id: 'banana', name: 'Banana', category: 'Fruit',
        calories: 89, protein: 1.1, carbs: 22.8, fat: 0.3),
    FoodItem(id: 'apple', name: 'Apple', category: 'Fruit',
        calories: 52, protein: 0.3, carbs: 13.8, fat: 0.2),
    FoodItem(id: 'mango', name: 'Mango', category: 'Fruit',
        calories: 60, protein: 0.8, carbs: 15, fat: 0.4),
    FoodItem(id: 'orange', name: 'Orange', category: 'Fruit',
        calories: 47, protein: 0.9, carbs: 11.8, fat: 0.1),

    // Everyday foods
    FoodItem(id: 'oats', name: 'Oats, dry', category: 'Grains',
        calories: 389, protein: 16.9, carbs: 66.3, fat: 6.9),
    FoodItem(id: 'bread', name: 'Whole wheat bread', category: 'Grains',
        calories: 247, protein: 13, carbs: 41, fat: 4.2),
    FoodItem(id: 'peanuts', name: 'Peanuts', category: 'Nuts',
        calories: 567, protein: 25.8, carbs: 16.1, fat: 49.2),
    FoodItem(id: 'almonds', name: 'Almonds', category: 'Nuts',
        calories: 579, protein: 21.2, carbs: 21.6, fat: 49.9),
    FoodItem(id: 'potato', name: 'Boiled potato', category: 'Vegetables',
        calories: 87, protein: 1.9, carbs: 20.1, fat: 0.1),
    FoodItem(id: 'broccoli', name: 'Broccoli', category: 'Vegetables',
        calories: 34, protein: 2.8, carbs: 6.6, fat: 0.4),
  ];
}

