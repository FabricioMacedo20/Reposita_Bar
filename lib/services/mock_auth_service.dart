import 'dart:async';

// RepositaBar — Arquivo: services/mock_auth_service.dart
// Propósito: Serviço de autenticação para desenvolvimento local (in-memory).
// Uso: Simula `authStateChanges`, `login`, `register` e `logout` sem o Firebase.
// Observação: Útil quando o `firebase_options.dart` contém chaves de exemplo.
/// Serviço de autenticação falso para desenvolvimento local.
/// Não utiliza Firebase — armazena usuários em memória para permitir testes de UI.
class MockAuthService {
  final Map<String, Map<String, String>> _users = {}; // email -> {password, displayName}
  final StreamController<dynamic> _ctrl = StreamController<dynamic>.broadcast();
  Map<String, String>? _currentUser;

  // Stream que simula authStateChanges emitindo o usuário atual (Map) ou null
  Stream<dynamic> get authStateChanges => _ctrl.stream.asBroadcastStream();

  Map<String, String>? get currentUser => _currentUser;

  Future<void> login({required String email, required String password}) async {
    await Future.delayed(Duration(milliseconds: 300));
    final key = email.toLowerCase();
    final userData = _users[key];
    if (userData == null) {
      throw Exception('❌ Este email não está cadastrado. Crie uma conta para continuar');
    }
    if (userData['password'] != password) {
      throw Exception('❌ Senha incorreta. Verifique e tente novamente');
    }
    // Simula usuário autenticado
    _currentUser = {'email': email, 'displayName': userData['displayName'] ?? email};
    _ctrl.add(_currentUser);
  }

  Future<void> register({
    required String email,
    required String password,
    required String confirmPassword,
    required String displayName,
  }) async {
    await Future.delayed(Duration(milliseconds: 400));
    final key = email.toLowerCase();
    if (_users.containsKey(key)) {
      throw Exception('❌ Este email já está cadastrado. Faça login ou use outro email');
    }
    if (password != confirmPassword) {
      throw Exception('❌ As senhas não correspondem');
    }
    if (password.length < 6) {
      throw Exception('❌ A senha deve ter no mínimo 6 caracteres');
    }
    if (displayName.trim().isEmpty) {
      throw Exception('❌ Nome é obrigatório');
    }
    _users[key] = {'password': password, 'displayName': displayName.trim()};
    _currentUser = {'email': email, 'displayName': displayName.trim()};
    _ctrl.add(_currentUser);
  }

  Future<void> logout() async {
    await Future.delayed(Duration(milliseconds: 100));
    _currentUser = null;
    _ctrl.add(_currentUser);
  }

  void dispose() {
    _ctrl.close();
  }
}
