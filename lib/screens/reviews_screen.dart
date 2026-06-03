// lib/screens/reviews_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reseñas'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.star,
              size: 80,
              color: AppColors.dorado,
            ),
            const SizedBox(height: 16),
            const Text(
              'Reseñas y calificaciones',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.azulMarino,
              ),
            ),
          ],
        ),
      ),
    );
  }
}