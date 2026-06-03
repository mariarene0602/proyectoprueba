// lib/services/notificacion_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/notificacion_model.dart';

class NotificacionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Obtener notificaciones de un cliente
  Stream<List<NotificacionModel>> getNotificaciones(String clienteId) {
    return _firestore
        .collection('NOTIFICACIONES')
        .where('clienteId', isEqualTo: clienteId)
        .orderBy('fechaCreacion', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => NotificacionModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  // Marcar como leída
  Future<void> marcarLeida(String id) async {
    await _firestore.collection('NOTIFICACIONES').doc(id).update({
      'leida': true,
    });
  }

  // Enviar notificación
  Future<void> enviarNotificacion(NotificacionModel notificacion) async {
    await _firestore.collection('NOTIFICACIONES').add(notificacion.toMap());
  }
}