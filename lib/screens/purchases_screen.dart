// lib/screens/purchases_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PurchasesScreen extends StatelessWidget {
  const PurchasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Compras'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart,
              size: 80,
              color: AppColors.azulMarino.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            const Text(
              'Historial de compras',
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