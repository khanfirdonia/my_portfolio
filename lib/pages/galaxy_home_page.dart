import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class GalaxyHomePage extends StatelessWidget {
  const GalaxyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: Text(
            'MyPortfolio Universe',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.title,
            ),
          ),
        ),
      ),
    );
  }
}