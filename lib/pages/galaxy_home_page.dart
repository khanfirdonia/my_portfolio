import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/students_data.dart';

class GalaxyHomePage extends StatelessWidget {
  const GalaxyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'MyPortfolio Universe',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.title,
                ),
              ),
              const SizedBox(height: 24),
              for (final student in students)
                Text(
                  '${student.name} — ${student.technicalSkills.length} compétences techniques',
                  style: const TextStyle(fontSize: 16, color: AppColors.text),
                ),
            ],
          ),
        ),
      ),
    );
  }
}