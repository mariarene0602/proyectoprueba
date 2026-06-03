// lib/screens/training_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Entrenamiento'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.fitness_center,
              size: 80,
              color: AppColors.azulMarino.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            const Text(
              'Próximamente',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.azulMarino,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Aquí verás tus sesiones activas',
              style: TextStyle(color: AppColors.textoClaro),
            ),
          ],
        ),
      ),
    );
  }
}