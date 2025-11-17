// RepositaBar — Arquivo: screens/nova_bebida_screen.dart
// Propósito: Tela alternativa para adicionar uma bebida diretamente usando `BebidaService`.
// Uso: Formulário local que cria `Bebida` e chama `BebidaService.adicionarBebida`.
import 'package:flutter/material.dart';
import '../models/bebida.dart';
import '../services/bebida_service.dart';

/// Tela para adicionar uma nova bebida
class NovaBebidasScreen extends StatefulWidget {
  const NovaBebidasScreen({Key? key}) : super(key: key);

  @override
  State<NovaBebidasScreen> createState() => _NovaBebidasScreenState();
}

class _NovaBebidasScreenState extends State<NovaBebidasScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _tipoController = TextEditingController();
  final _quantidadeController = TextEditingController(text: '0');
  final _minimoController = TextEditingController(text: '5');
  bool _isLoading = false;

  @override
  void dispose() {
    _nomeController.dispose();
    _tipoController.dispose();
    _quantidadeController.dispose();
    _minimoController.dispose();
    super.dispose();
  }

  /// Cria uma nova bebida
  Future<void> _criarBebida(BebidaService bebidaService) async {
    if (!_formKey.currentState!.validate()) return;

    try {
      setState(() => _isLoading = true);

      final quantidade = int.tryParse(_quantidadeController.text) ?? 0;
      final minimo = int.tryParse(_minimoController.text) ?? 5;

      final novaBebida = Bebida(
        id: '', // Será gerado pelo Firestore
        nome: _nomeController.text,
        tipo: _tipoController.text,
        quantidade: quantidade,
        minimo: minimo,
      );

      await bebidaService.adicionarBebida(novaBebida);

      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Bebida adicionada com sucesso!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bebidaService = BebidaService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar Nova Bebida'),
        backgroundColor: Colors.orangeAccent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Campo: Nome
              TextFormField(
                controller: _nomeController,
                decoration: InputDecoration(
                  labelText: 'Nome da Bebida',
                  prefixIcon: const Icon(Icons.local_bar),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nome é obrigatório';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Campo: Tipo
              TextFormField(
                controller: _tipoController,
                decoration: InputDecoration(
                  labelText: 'Tipo (Ex: Cerveja, Refrigerante)',
                  prefixIcon: const Icon(Icons.category),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Tipo é obrigatório';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Campo: Quantidade
              TextFormField(
                controller: _quantidadeController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Quantidade Inicial',
                  prefixIcon: const Icon(Icons.numbers),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Quantidade é obrigatória';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Digite um número válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Campo: Mínimo
              TextFormField(
                controller: _minimoController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Quantidade Mínima para Alertar',
                  prefixIcon: const Icon(Icons.warning),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Quantidade mínima é obrigatória';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Digite um número válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              // Botão de criar
              ElevatedButton(
                onPressed: _isLoading ? null : () => _criarBebida(bebidaService),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation(Colors.white),
                        ),
                      )
                    : const Text(
                        'Adicionar Bebida',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
