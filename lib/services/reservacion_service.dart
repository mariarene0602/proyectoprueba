// lib/services/reservacion_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/reservacion_model.dart';

class ReservacionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Crear reservación
  Future<String> createReservacion(ReservacionModel reservacion) async {
    DocumentReference doc = await _firestore
        .collection('RESERVACIONES')
        .add(reservacion.toMap());
    return doc.id;
  }

  // Obtener reservaciones de un cliente
  Stream<List<ReservacionModel>> getReservacionesCliente(String clienteId) {
    return _firestore
        .collection('RESERVACIONES')
        .where('clienteId', isEqualTo: clienteId)
        .orderBy('fechaReserva', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ReservacionModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  // Actualizar estado de reservación
  Future<void> updateEstado(String id, String estado) async {
    await _firestore.collection('RESERVACIONES').doc(id).update({
      'estado': estado,
    });
  }

  // Cancelar reservación
  Future<void> cancelReservacion(String id) async {
    await _firestore.collection('RESERVACIONES').doc(id).update({
      'estado': 'cancelada',
    });
  }
}