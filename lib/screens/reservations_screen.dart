// lib/screens/reservations_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../providers/reservacion_provider.dart';

class ReservationsScreen extends StatefulWidget {
  const ReservationsScreen({super.key});

  @override
  State<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends State<ReservationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      if (authProvider.user != null) {
        Provider.of<ReservacionProvider>(context, listen: false)
            .loadReservaciones(authProvider.user!.uid);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final reservacionProvider = Provider.of<ReservacionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Reservaciones'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNewReservationDialog(context),
        child: const Icon(Icons.add),
      ),
      body: reservacionProvider.isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.dorado),
            )
          : reservacionProvider.reservaciones.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 80,
                        color: AppColors.azulMarino.withOpacity(0.3),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'No tienes reservaciones',
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.textoClaro,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () => _showNewReservationDialog(context),
                        icon: const Icon(Icons.add),
                        label: const Text('Nueva Reservación'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: reservacionProvider.reservaciones.length,
                  itemBuilder: (context, index) {
                    final reservacion =
                        reservacionProvider.reservaciones[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  DateFormat('dd/MM/yyyy').format(
                                      reservacion.fechaReserva),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.azulMarino,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: _getStatusColor(reservacion.estado)
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    reservacion.estado.toUpperCase(),
                                    style: TextStyle(
                                      color:
                                          _getStatusColor(reservacion.estado),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Precio: \$${reservacion.precioTotal.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 16,
                                color: AppColors.doradoOscuro,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            if (reservacion.estado == 'pendiente')
                              Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: () {
                                          reservacionProvider.cancelReservacion(
                                              reservacion.id);
                                        },
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: AppColors.error,
                                          side: const BorderSide(
                                              color: AppColors.error),
                                        ),
                                        child: const Text('Cancelar'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }

  Color _getStatusColor(String estado) {
    switch (estado) {
      case 'pendiente':
        return AppColors.advertencia;
      case 'confirmada':
        return AppColors.exito;
      case 'cancelada':
        return AppColors.error;
      case 'completada':
        return AppColors.azulMarino;
      default:
        return AppColors.textoClaro;
    }
  }

  void _showNewReservationDialog(BuildContext context) {
    // Simplificado para el ejemplo
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nueva Reservación'),
        content: const Text('Aquí iría el formulario de reservación'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Reservar'),
          ),
        ],
      ),
    );
  }
}