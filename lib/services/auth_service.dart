// RepositaBar — Arquivo: services/auth_service.dart
// Propósito: Encapsula a autenticação. Usa FirebaseAuth no modo real
// ou `MockAuthService` quando as chaves do `firebase_options.dart` são placeholders.
// Uso: Fornece `login`, `register` e mapeamento de erros amigáveis em português.
import 'package:firebase_auth/firebase_auth.dart';
import 'mock_auth_service.dart';
import '../firebase_options.dart';

/// Serviço responsável por toda a autenticação do app
/// Utiliza Firebase Authentication com email e senha
class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final bool _useMock;
  final MockAuthService? _mock;

  AuthService()
      : _useMock = DefaultFirebaseOptions.currentPlatform.apiKey.toLowerCase().contains('replace') ||
            DefaultFirebaseOptions.currentPlatform.apiKey.toLowerCase().contains('demo') ||
            DefaultFirebaseOptions.currentPlatform.apiKey.toLowerCase().contains('yourreal'),
        _mock = (DefaultFirebaseOptions.currentPlatform.apiKey.toLowerCase().contains('replace') ||
                DefaultFirebaseOptions.currentPlatform.apiKey.toLowerCase().contains('demo') ||
                DefaultFirebaseOptions.currentPlatform.apiKey.toLowerCase().contains('yourreal'))
            ? MockAuthService()
            : null;

  /// Stream que monitora o estado de autenticação do usuário
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  /// Obtém o usuário atualmente autenticado
  User? get currentUser => _firebaseAuth.currentUser;

  /// Faz login com email e senha
  /// Lança exceção em caso de erro (email inválido, senha fraca, etc)
  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      if (_useMock && _mock != null) {
        return await _mock!.login(email: email, password: password);
      }
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return;
    } on FirebaseAuthException catch (e) {
      final mensagemTratada = _handleAuthException(e);
      throw Exception(mensagemTratada);
    } catch (e) {
      throw Exception('❌ Erro inesperado na autenticação');
    }
  }

  /// Cria uma nova conta com email e senha
  /// Lança exceção em caso de erro (email já utilizado, senha fraca, etc)
  Future<void> register({
    required String email,
    required String password,
    required String confirmPassword,
    required String displayName,
  }) async {
    // Validação básica
    if (password != confirmPassword) {
      throw Exception('❌ As senhas não correspondem');
    }

    if (password.length < 6) {
      throw Exception('❌ A senha deve ter no mínimo 6 caracteres');
    }

    if (displayName.trim().isEmpty) {
      throw Exception('❌ Nome é obrigatório');
    }

    try {
      if (_useMock && _mock != null) {
        return await _mock!.register(
          email: email,
          password: password,
          confirmPassword: confirmPassword,
          displayName: displayName,
        );
      }
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Atualizar displayName no Firebase
      await userCredential.user?.updateDisplayName(displayName);
      await userCredential.user?.reload();
      return;
    } on FirebaseAuthException catch (e) {
      final mensagemTratada = _handleAuthException(e);
      throw Exception(mensagemTratada);
    } catch (e) {
      throw Exception('❌ Erro inesperado na autenticação');
    }
  }

  /// Faz logout do usuário autenticado
  Future<void> logout() async {
    return await _firebaseAuth.signOut();
  }

  /// Trata exceções do Firebase e retorna mensagens amigáveis ao usuário
  String _handleAuthException(FirebaseAuthException e) {
    final code = e.code.toLowerCase();

    // Erro comum quando o arquivo `firebase_options.dart` contém chaves placeholder
    final msg = (e.message ?? '').toString().toLowerCase();
    if (code.contains('api-key-not-valid') || code.contains('invalid-api-key') || msg.contains('please-pass-a-valid-api-key') || msg.contains('api key')) {
      return '⚙️ Chave de API do Firebase inválida. Atualize suas credenciais em `lib/firebase_options.dart` ou execute `flutterfire configure` para gerar as configurações corretas.';
    }

    switch (code) {
      case 'user-not-found':
        return '❌ Este email não está cadastrado. Crie uma conta para continuar';
      case 'wrong-password':
        return '❌ Senha incorreta. Verifique e tente novamente';
      case 'email-already-in-use':
        return '❌ Este email já está cadastrado. Faça login ou use outro email';
      case 'weak-password':
        return '❌ Senha fraca. Use pelo menos 6 caracteres';
      case 'invalid-email':
        return '❌ Email inválido. Verifique o formato (exemplo@email.com)';
      case 'operation-not-allowed':
        return '❌ Operação não permitida. Contate o suporte';
      case 'too-many-requests':
        return '⏱️ Muitas tentativas. Aguarde alguns minutos e tente novamente';
      case 'network-request-failed':
        return '🌐 Erro de conexão. Verifique sua internet e tente novamente';
      case 'api-not-available':
        return '⚙️ Firebase não está configurado. Execute: flutterfire configure';
      case 'credential-already-in-use':
        return '❌ Este login já está associado a outra conta';
      case 'requires-recent-login':
        return '🔐 Sessão expirada. Faça login novamente';
      default:
          // Nunca exibir mensagens brutas da SDK ao usuário. Fornece fallback amigável.
          final detail = (e.message ?? e.code).toString().trim();
          if (detail.isNotEmpty && detail.toLowerCase() != 'error') {
            return '❌ Erro na autenticação. $detail';
          }
          return '❌ Erro na autenticação. Verifique suas credenciais e tente novamente.';
    }
  }
}


