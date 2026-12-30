
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/app_theme.dart';
import '../data/food_recognition_service.dart';
import 'food_portion_screen.dart';

class FoodScanScreen extends StatefulWidget {
  const FoodScanScreen({super.key});

  @override
  State<FoodScanScreen> createState() => _FoodScanScreenState();
}

class _FoodScanScreenState extends State<FoodScanScreen> {
  final ImagePicker _picker = ImagePicker();
  final FoodRecognitionService _service = FoodRecognitionService();

  XFile? _selectedImage;
  Uint8List? _imageBytes;

  List<Map<String, dynamic>> _foods = [];

  bool _isLoading = false;
  String? _error;

  Future<void> _pickImage(ImageSource source) async {
    try {
      final image = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1600,
      );

      if (image == null) return;

      final bytes = await image.readAsBytes();

      setState(() {
        _selectedImage = image;
        _imageBytes = bytes;
        _foods = [];
        _error = null;
      });
    } catch (e) {
      setState(() {
        _error = 'Unable to select image. Please try again.';
      });
    }
  }

  Future<void> _recognizeFood() async {
    if (_selectedImage == null) return;

    setState(() {
      _isLoading = true;
      _error = null;
      _foods = [];
    });

    try {
      final result = await _service.identifyFood(_selectedImage!);

      final detectedFoods = (result['foods'] as List)
          .map((food) => Map<String, dynamic>.from(food))
          .toList();

      if (!mounted) return;

      setState(() {
        _foods = detectedFoods;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  void _removeFood(int index) {
    setState(() {
      _foods.removeAt(index);
    });
  }

  void _editFood(int index) {
    final controller = TextEditingController(
      text: _foods[index]['food_name']?.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit food name'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Enter food name',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = controller.text.trim();

                if (name.isNotEmpty) {
                  setState(() {
                    _foods[index]['food_name'] = name;
                  });
                }

                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildImagePickerButton(
    String label,
    IconData icon,
    ImageSource source,
  ) {
    return Expanded(
      child: OutlinedButton.icon(
        onPressed: _isLoading ? null : () => _pickImage(source),
        icon: Icon(icon),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.hotPink,
          side: const BorderSide(color: AppColors.border),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildFoodCard(int index) {
    final food = _foods[index];

    final name = food['food_name']?.toString() ?? 'Unknown food';
    final evidence = food['visual_evidence']?.toString() ?? '';
    final confidence =
        (food['confidence'] as num?)?.toDouble() ?? 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.lightPink,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.restaurant,
              color: AppColors.hotPink,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${(confidence * 100).round()}% confidence',
                  style: const TextStyle(
                    color: AppColors.hotPink,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (evidence.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    evidence,
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            tooltip: 'Edit food',
            onPressed: () => _editFood(index),
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            tooltip: 'Remove food',
            onPressed: () => _removeFood(index),
            icon: const Icon(
              Icons.close,
              color: Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('AI Food Scanner'),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'What are you eating today?',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Upload a food photo and let AI identify what is on your plate.',
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 22),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    if (_imageBytes != null) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.memory(
                          _imageBytes!,
                          width: double.infinity,
                          height: 250,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ] else ...[
                      Container(
                        height: 210,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.lightPink,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_a_photo_outlined,
                              size: 48,
                              color: AppColors.hotPink,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Your food photo goes here',
                              style: TextStyle(
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _buildImagePickerButton(
                          'Camera',
                          Icons.camera_alt_outlined,
                          ImageSource.camera,
                        ),
                        const SizedBox(width: 12),
                        _buildImagePickerButton(
                          'Gallery',
                          Icons.photo_library_outlined,
                          ImageSource.gallery,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              if (_selectedImage != null) ...[
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : _recognizeFood,
                    icon: _isLoading
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.auto_awesome),
                    label: Text(
                      _isLoading
                          ? 'Identifying your food...'
                          : 'Identify Food',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.hotPink,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],

              if (_error != null) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    _error!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ],

              if (_foods.isNotEmpty) ...[
                const SizedBox(height: 28),
                const Text(
                  'Detected foods',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Review these results before adding them to your meal.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.secondaryText,
                  ),
                ),
                const SizedBox(height: 16),
                ...List.generate(
                  _foods.length,
                  (index) => _buildFoodCard(index),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () async {
  final result = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => FoodPortionScreen(
        foods: _foods,
      ),
    ),
  );

  if (!mounted || result == null) return;

  debugPrint('Selected meal: ${result['meal_type']}');
  debugPrint('Selected foods: ${result['foods']}');
},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.hotPink,
                      side: const BorderSide(
                        color: AppColors.hotPink,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text('Continue to portion selection'),
                  ),
                ),
              ],

              if (!_isLoading &&
                  _foods.isEmpty &&
                  _selectedImage != null &&
                  _error == null) ...[
                const SizedBox(height: 14),
                const Center(
                  child: Text(
                    'Tap Identify Food to scan your photo.',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
