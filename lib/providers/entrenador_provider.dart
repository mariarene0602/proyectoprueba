// lib/providers/entrenador_provider.dart
import 'package:flutter/material.dart';
import '../services/entrenador_service.dart';
import '../models/entrenador_model.dart';

class EntrenadorProvider with ChangeNotifier {
  final EntrenadorService _entrenadorService = EntrenadorService();
  List<EntrenadorModel> _entrenadores = [];
  bool _isLoading = false;

  List<EntrenadorModel> get entrenadores => _entrenadores;
  bool get isLoading => _isLoading;

  void loadEntrenadores() {
    _isLoading = true;
    notifyListeners();
    _entrenadorService.getEntrenadores().listen((entrenadores) {
      _entrenadores = entrenadores;
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<EntrenadorModel?> getEntrenador(String id) async {
    return await _entrenadorService.getEntrenador(id);
  }
}