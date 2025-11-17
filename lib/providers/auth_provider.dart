// RepositaBar — Arquivo: providers/auth_provider.dart
// Propósito: `ChangeNotifier` que controla estado de autenticação na UI.
// Principais responsabilidades: login, registro, logout, estado `isLoading` e `user`.
// Observação: Suporta fallback para `MockAuthService` quando Firebase não está configurado.
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/mock_auth_service.dart';
import '../firebase_options.dart';

/// ChangeNotifier que gerencia o estado de login e registro
class AuthProvider extends ChangeNotifier {
  late final dynamic _authService; // AuthService or MockAuthService
  dynamic _user;
  bool _isLoading = true;
  String? _errorMessage;

  dynamic get user => _user; // Pode ser User ou Map dependendo do modo (firebase ou mock)
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  AuthProvider() {
    // Detecta chaves placeholder no firebase_options; se detectar, usa MockAuthService
    final apiKey = DefaultFirebaseOptions.currentPlatform.apiKey.toLowerCase();
    if (apiKey.contains('replacewithyourrealkey') || apiKey.contains('demokey') || apiKey.contains('replace') || apiKey.contains('demo') || apiKey.contains('yourreal')) {
      _authService = MockAuthService();
      _isLoading = false;
    } else {
      _authService = AuthService();
      _initializeUser();
    }
  }

  /// Inicializa ouvinte do estado de autenticação
  void _initializeUser() {
    _authService.authStateChanges.listen((dynamic user) {
      _user = user;
      _isLoading = false;
      notifyListeners();
    });
    // Timeout de segurança: após 5 segundos, sair do loading mesmo que nenhum evento chegue
    Future.delayed(Duration(seconds: 5), () {
      if (_isLoading) {
        _isLoading = false;
        notifyListeners();
      }
    });
  }

  /// Realiza o login com email e senha
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await _authService.login(email: email, password: password);
      // se o serviço expõe currentUser (mock), atualiza o estado local
      try {
        final current = _authService.currentUser;
        if (current != null) _user = current;
      } catch (_) {}
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = _cleanErrorMessage(e.toString());
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Realiza o registro com email e senha
  Future<bool> register(String email, String password, String displayName) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await _authService.register(
        email: email,
        password: password,
        confirmPassword: password,
        displayName: displayName,
      );
      // se o serviço expõe currentUser (mock), atualiza o estado local
      try {
        final current = _authService.currentUser;
        if (current != null) _user = current;
      } catch (_) {}
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = _cleanErrorMessage(e.toString());
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Limpa e formata mensagem de erro removendo prefixos desnecessários
  String _cleanErrorMessage(String errorMessage) {
    // Remove "Exception: " ou "Exception:" no início
    errorMessage = errorMessage.replaceFirst(RegExp(r'^Exception:\s*'), '');
    
    // Remove caracteres desnecessários
    errorMessage = errorMessage
        .replaceAll('Error: ', '')
        .replaceAll('[firebase_auth/api-not-available] ', '')
        .replaceAll('[firebase_auth/', '')
        .replaceAll(']', '')
        .trim();
    
    // Remove aspas extras se existirem
    if (errorMessage.startsWith("'") && errorMessage.endsWith("'")) {
      errorMessage = errorMessage.substring(1, errorMessage.length - 1);
    }
    if (errorMessage.startsWith('"') && errorMessage.endsWith('"')) {
      errorMessage = errorMessage.substring(1, errorMessage.length - 1);
    }
    
    // Se ainda assim ficar vazio ou genérico (tratando variações em minúsculas)
    final low = errorMessage.toLowerCase();
    if (errorMessage.isEmpty || low == 'error' || low == 'erro' || low.contains('unknown') || low.contains('error')) {
      errorMessage = '❌ Erro na autenticação. Verifique suas credenciais';
    }
    
    return errorMessage;
  }

  /// Realiza o logout
  Future<void> logout() async {
    await _authService.logout();
    _user = null;
    notifyListeners();
  }

  /// Limpa a mensagem de erro
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
