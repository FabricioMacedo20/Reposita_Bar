// RepositaBar — Arquivo: screens/register_screen.dart
// Propósito: Tela de cadastro de usuário (nome, email, senha).
// Uso: Coleta `displayName` e chama `AuthProvider.register`.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Criar Conta'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.read<AuthProvider>().clearError();
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
                child: Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 6,
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      children: [
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFFE74C3C), Color(0xFFE67E22)],
                            ),
                          ),
                          child: Icon(Icons.person_add, size: 40, color: Colors.white),
                        ),
                        const SizedBox(height: 12),
                        Text('Criar Sua Conta', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 6),
                        Text('Cadastre-se para começar a gerenciar\nseu estoque de bebidas', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).disabledColor), textAlign: TextAlign.center),
                        const SizedBox(height: 18),

                        TextField(controller: _nameController, decoration: InputDecoration(labelText: 'Nome Completo', hintText: 'Ex: Luiz Fabrício', prefixIcon: Icon(Icons.person))),
                        const SizedBox(height: 12),
                        TextField(controller: _emailController, decoration: InputDecoration(labelText: 'Email', hintText: 'seu.email@exemplo.com', prefixIcon: Icon(Icons.email)), keyboardType: TextInputType.emailAddress),
                        const SizedBox(height: 12),
                        TextField(controller: _passwordController, obscureText: true, decoration: InputDecoration(labelText: 'Senha', hintText: 'Mínimo 6 caracteres', prefixIcon: Icon(Icons.lock))),
                        const SizedBox(height: 12),
                        TextField(controller: _confirmPasswordController, obscureText: true, decoration: InputDecoration(labelText: 'Confirmar Senha', hintText: 'Repita sua senha', prefixIcon: Icon(Icons.lock_outline))),
                        const SizedBox(height: 16),

                        if (authProvider.errorMessage != null)
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: Color(0xFFFFCDD2), border: Border.all(color: Color(0xFFE74C3C), width: 1.5), borderRadius: BorderRadius.circular(10)),
                            child: Row(children: [Icon(Icons.warning_amber_rounded, color: Color(0xFFE74C3C)), const SizedBox(width: 8), Expanded(child: Text(authProvider.errorMessage!))]),
                          ),
                        if (authProvider.errorMessage != null) const SizedBox(height: 12),

                        authProvider.isLoading
                            ? SizedBox(height: 48, child: Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation(Color(0xFF8B4513)))))
                            : SizedBox(width: double.infinity, height: 48, child: ElevatedButton.icon(onPressed: () async {
                                if (_nameController.text.isEmpty || _emailController.text.isEmpty || _passwordController.text.isEmpty || _confirmPasswordController.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Preencha todos os campos'), backgroundColor: Color(0xFFE74C3C)));
                                  return;
                                }
                                if (_passwordController.text != _confirmPasswordController.text) {
                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('As senhas não conferem'), backgroundColor: Color(0xFFE74C3C)));
                                  return;
                                }
                                final success = await authProvider.register(_emailController.text, _passwordController.text, _nameController.text);
                                if (success && mounted) Navigator.of(context).pushReplacementNamed('/home');
                              }, icon: Icon(Icons.done), label: Text('Registrar'))),

                        const SizedBox(height: 12),
                        SizedBox(width: double.infinity, child: TextButton(onPressed: () { context.read<AuthProvider>().clearError(); Navigator.of(context).pop(); }, child: Text('Já tenho uma conta, fazer login'))),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
