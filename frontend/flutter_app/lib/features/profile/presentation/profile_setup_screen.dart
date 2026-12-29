import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/models/user_profile.dart';
import '../../goals/presentation/goals_setup_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _age = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();

  String _activity = 'Moderately active';

  @override
  void dispose() {
    _name.dispose();
    _age.dispose();
    _height.dispose();
    _weight.dispose();
    super.dispose();
  }

  Widget _field(
    String label,
    String hint,
    TextEditingController controller,
    TextInputType keyboard, {
    double? min,
    double? max,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: AppColors.deepPink,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboard,
          decoration: InputDecoration(hintText: hint),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'This field is required';
            }

            if (keyboard == TextInputType.number) {
              final number = double.tryParse(value.trim());
              if (number == null ||
                  (min != null && number < min) ||
                  (max != null && number > max)) {
                return 'Enter a value between $min and $max';
              }
            }
            return null;
          },
        ),
      ],
    );
  }

  void _continue() {
    if (!_formKey.currentState!.validate()) return;

    final profile = UserProfile(
      name: _name.text.trim(),
      age: int.parse(_age.text.trim()),
      height: double.parse(_height.text.trim()),
      weight: double.parse(_weight.text.trim()),
      activityLevel: _activity,
      goal: 'Maintain my weight',
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => GoalsSetupScreen(profile: profile)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Profile')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Let’s get to know you!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: AppColors.deepPink,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Your details help us personalize your nutrition targets.',
              style: TextStyle(color: AppColors.secondaryText, height: 1.6),
            ),
            const SizedBox(height: 28),

            _field('Your name', 'Enter your name', _name, TextInputType.name),
            const SizedBox(height: 20),

            _field(
              'Age',
              'Example: 21',
              _age,
              TextInputType.number,
              min: 13,
              max: 100,
            ),
            const SizedBox(height: 20),

            _field(
              'Height (cm)',
              'Example: 165',
              _height,
              TextInputType.number,
              min: 100,
              max: 250,
            ),
            const SizedBox(height: 20),

            _field(
              'Weight (kg)',
              'Example: 60',
              _weight,
              TextInputType.number,
              min: 25,
              max: 300,
            ),
            const SizedBox(height: 20),

            const Text(
              'Activity level',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.deepPink,
              ),
            ),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: _activity,
              decoration: const InputDecoration(),
              items: const [
                DropdownMenuItem(value: 'Sedentary', child: Text('Sedentary')),
                DropdownMenuItem(
                  value: 'Lightly active',
                  child: Text('Lightly active'),
                ),
                DropdownMenuItem(
                  value: 'Moderately active',
                  child: Text('Moderately active'),
                ),
                DropdownMenuItem(
                  value: 'Very active',
                  child: Text('Very active'),
                ),
                DropdownMenuItem(
                  value: 'Extremely active',
                  child: Text('Extremely active'),
                ),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _activity = value);
              },
            ),

            const SizedBox(height: 32),
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _continue,
                child: const Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
