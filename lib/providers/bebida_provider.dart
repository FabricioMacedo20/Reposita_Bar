// RepositaBar — Arquivo: providers/bebida_provider.dart
// Propósito: `ChangeNotifier` que mantém a lista de `Bebida` e opera via `BebidaService`.
// Uso: Exposto para telas que consomem a lista em tempo real via `streamBebidas()`.
import 'package:flutter/material.dart';
import '../models/bebida.dart';
import '../services/bebida_service.dart';

class BebidaProvider extends ChangeNotifier {
  final BebidaService _bebidaService = BebidaService();
  List<Bebida> _bebidas = [];
  Bebida? _bebidaSelecionada;
  bool _isLoading = false;

  List<Bebida> get bebidas => _bebidas;
  Bebida? get bebidaSelecionada => _bebidaSelecionada;
  bool get isLoading => _isLoading;

  BebidaProvider() {
    _initializeBebidas();
  }

  void _initializeBebidas() {
    _bebidaService.streamBebidas().listen((bebidas) {
      _bebidas = bebidas;
      notifyListeners();
    });
  }

  Future<void> adicionarBebida(Bebida bebida) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _bebidaService.adicionarBebida(bebida);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removerBebida(String id) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _bebidaService.removerBebida(id);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> atualizarBebida(Bebida bebida) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _bebidaService.atualizarBebida(bebida);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> adicionarQuantidade(String id, int quantidade) async {
    await _bebidaService.adicionarQuantidade(id, quantidade);
  }

  Future<void> removerQuantidade(String id, int quantidade) async {
    await _bebidaService.removerQuantidade(id, quantidade);
  }

  Future<void> carregarBebida(String id) async {
    _isLoading = true;
    notifyListeners();
    try {
      _bebidaSelecionada = await _bebidaService.getBebida(id);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
