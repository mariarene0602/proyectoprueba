// lib/services/entrenador_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/entrenador_model.dart';

class EntrenadorService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Obtener todos los entrenadores
  Stream<List<EntrenadorModel>> getEntrenadores() {
    return _firestore
        .collection('ENTRENADORES')
        .where('disponible', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => EntrenadorModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  // Obtener entrenador por ID
  Future<EntrenadorModel?> getEntrenador(String id) async {
    DocumentSnapshot doc = await _firestore.collection('ENTRENADORES').doc(id).get();
    if (doc.exists) {
      return EntrenadorModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    }
    return null;
  }
}