// RepositaBar — Arquivo: screens/login_screen.dart
// Propósito: Tela de login com email e senha.
// Uso: Usa `AuthProvider.login` e mostra mensagens de erro formatadas.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          return Stack(
            children: [
              // Background decor
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Theme.of(context).colorScheme.primary.withValues(alpha: 0.12), Theme.of(context).colorScheme.secondary.withValues(alpha: 0.04)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 28),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        // Card central
                        Card(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 6,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 22.0),
                            child: Column(
                              children: [
                                // Logo/Ícone da app
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [Color(0xFFD4AF37), Color(0xFF8B4513)],
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.local_bar,
                                    size: 44,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Text(
                                  'RepositaBar',
                                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                const SizedBox(height: 6),
                                Text('Controle de Estoque de Bebidas', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).disabledColor), textAlign: TextAlign.center),
                                const SizedBox(height: 18),

                                // Campo de Email
                                TextField(
                                  controller: _emailController,
                                  decoration: InputDecoration(
                                    labelText: 'Email',
                                    hintText: 'seu.email@exemplo.com',
                                    prefixIcon: Icon(Icons.email),
                                  ),
                                  keyboardType: TextInputType.emailAddress,
                                ),
                                const SizedBox(height: 12),

                                // Campo de Senha
                                TextField(
                                  controller: _passwordController,
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    labelText: 'Senha',
                                    hintText: 'Sua senha segura',
                                    prefixIcon: Icon(Icons.lock),
                                    suffixIcon: Icon(Icons.visibility_off),
                                  ),
                                ),
                                const SizedBox(height: 18),

                                // Mensagem de erro com animação e destaque
                                if (authProvider.errorMessage != null)
                                  AnimatedContainer(
                                    duration: Duration(milliseconds: 300),
                                    width: double.infinity,
                                    padding: EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFFFCDD2),
                                      border: Border.all(color: Color(0xFFE74C3C), width: 2),
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0xFFE74C3C).withValues(alpha: 0.2),
                                          blurRadius: 8,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.warning_amber_rounded,
                                          color: Color(0xFFE74C3C),
                                          size: 28,
                                        ),
                                        SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Atenção',
                                                style: TextStyle(
                                                  color: Color(0xFFE74C3C),
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                authProvider.errorMessage!,
                                                style: TextStyle(
                                                  color: Color(0xFFC62828),
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 13,
                                                  height: 1.4,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                if (authProvider.errorMessage != null) const SizedBox(height: 12),

                                // Botão Login
                                authProvider.isLoading
                                    ? SizedBox(
                                        height: 48,
                                        child: Center(
                                          child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation(Color(0xFF8B4513))),
                                        ),
                                      )
                                    : SizedBox(
                                        width: double.infinity,
                                        height: 48,
                                        child: ElevatedButton.icon(
                                          onPressed: () async {
                                            if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
                                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Preencha todos os campos'), backgroundColor: Color(0xFFE74C3C)));
                                              return;
                                            }
                                            final success = await authProvider.login(_emailController.text, _passwordController.text);
                                            if (success && mounted) Navigator.of(context).pushReplacementNamed('/home');
                                          },
                                          icon: Icon(Icons.login),
                                          label: Text('Entrar'),
                                        ),
                                      ),
                                const SizedBox(height: 12),

                                // Separador
                                Row(children: [Expanded(child: Divider()), Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('ou')), Expanded(child: Divider())]),
                                const SizedBox(height: 12),

                                // Botão Criar Conta
                                SizedBox(
                                  width: double.infinity,
                                  height: 44,
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      authProvider.clearError();
                                      Navigator.of(context).pushNamed('/register');
                                    },
                                    icon: Icon(Icons.person_add),
                                    label: Text('Criar Conta'),
                                    style: OutlinedButton.styleFrom(foregroundColor: Color(0xFF8B4513), side: BorderSide(color: Color(0xFF8B4513), width: 2)),
                                  ),
                                ),
                                const SizedBox(height: 6),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
