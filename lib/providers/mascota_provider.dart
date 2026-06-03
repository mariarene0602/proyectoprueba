// lib/providers/mascota_provider.dart
import 'package:flutter/material.dart';
import '../services/mascota_service.dart';
import '../models/mascota_model.dart';

class MascotaProvider with ChangeNotifier {
  final MascotaService _mascotaService = MascotaService();
  List<MascotaModel> _mascotas = [];
  bool _isLoading = false;

  List<MascotaModel> get mascotas => _mascotas;
  bool get isLoading => _isLoading;

  void loadMascotas(String clienteId) {
    _isLoading = true;
    notifyListeners();
    _mascotaService.getMascotasCliente(clienteId).listen((mascotas) {
      _mascotas = mascotas;
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> addMascota(MascotaModel mascota) async {
    await _mascotaService.addMascota(mascota);
  }

  Future<void> updateMascota(String id, Map<String, dynamic> data) async {
    await _mascotaService.updateMascota(id, data);
  }

  Future<void> deleteMascota(String id) async {
    await _mascotaService.deleteMascota(id);
  }
}