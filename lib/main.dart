// RepositaBar — Arquivo: main.dart
// Propósito: Ponto de entrada da aplicação Flutter.
// Contém inicialização do Firebase (se configurado), providers e rotas.
// Uso: Roda a aplicação, registra `AuthProvider` e `BebidaProvider`.
// Observação: Mantém `AuthWrapper` que decide entrar em `HomeScreen` ou `LoginScreen`.
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'providers/auth_provider.dart';
import 'providers/bebida_provider.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/lista_bebidas_screen.dart';
import 'screens/detalhes_bebida_screen.dart';
import 'screens/adicionar_bebida_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // Firebase initialization failed, but app continues (demo mode)
  }
  runApp(const RepositaBarApp());
}

class RepositaBarApp extends StatelessWidget {
  const RepositaBarApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => BebidaProvider()),
      ],
      child: MaterialApp(
        title: 'RepositaBar',
        theme: AppTheme.buildLightTheme(),
        home: const AuthWrapper(),
        routes: {
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/home': (context) => const HomeScreen(),
          '/lista': (context) => const ListaBebidasScreen(),
          '/adicionar': (context) => const AdicionarBebidaScreen(),
          '/detalhes': (context) => const DetalhesBebidaScreen(),
        },
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        if (authProvider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (authProvider.user != null) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}
