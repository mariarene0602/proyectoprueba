// lib/screens/admin_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel Admin'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildAdminCard(
            context,
            'Gestionar Entrenadores',
            Icons.people,
            () {},
          ),
          const SizedBox(height: 12),
          _buildAdminCard(
            context,
            'Gestionar Servicios',
            Icons.miscellaneous_services,
            () {},
          ),
          const SizedBox(height: 12),
          _buildAdminCard(
            context,
            'Ver Reportes',
            Icons.bar_chart,
            () {},
          ),
          const SizedBox(height: 12),
          _buildAdminCard(
            context,
            'Gestionar Promociones',
            Icons.local_offer,
            () {},
          ),
        ],
      ),
    );
  }

  Widget _buildAdminCard(
      BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.azulMarino,
          child: Icon(icon, color: AppColors.dorado),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.azulMarino,
          ),
        ),
        trailing:
            const Icon(Icons.chevron_right, color: AppColors.dorado),
        onTap: onTap,
      ),
    );
  }
}