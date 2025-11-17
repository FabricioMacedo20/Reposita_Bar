// RepositaBar — Arquivo: screens/adicionar_bebida_screen.dart
// Propósito: Tela principal para adicionar bebidas usando `BebidaProvider`.
// Uso: Dropdown por tipo + chips de sugestão para preencher nomes comuns.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/bebida.dart';
import '../providers/bebida_provider.dart';

class AdicionarBebidaScreen extends StatefulWidget {
  const AdicionarBebidaScreen({Key? key}) : super(key: key);

  @override
  State<AdicionarBebidaScreen> createState() => _AdicionarBebidaScreenState();
}

class _AdicionarBebidaScreenState extends State<AdicionarBebidaScreen> {
  late TextEditingController _nomeController;
  late TextEditingController _tipoController;
  late TextEditingController _quantidadeController;
  late TextEditingController _minimoController;
  String? _selectedTipo;
  final List<String> _tiposDisponiveis = [
    'Refrigerantes',
    'Vodkas',
    'Sucos',
    'Cervejas',
    'Gin',
    'Vinhos',
  ];

  final Map<String, List<String>> _sugestoesPorTipo = {
    'Refrigerantes': ['Coca-Cola', 'Pepsi', 'Fanta', 'Sprite', 'Guaraná Antarctica'],
    'Vodkas': ['Smirnoff', 'Absolut', 'Ciroc', 'Orloff'],
    'Sucos': ['Uva', 'Laranja', 'Maracujá', 'Abacaxi', 'Limão'],
    'Cervejas': ['Heineken', 'Amstel', 'Brahma', 'Skol', 'Budweiser'],
    'Gin': ['Tanqueray', 'Bombay Sapphire', 'Beefeater', 'Gordon\'s'],
    'Vinhos': ['Tinto seco', 'Tinto suave', 'Branco seco', 'Branco suave', 'Rosé', 'Espumante'],
  };

  @override
  void initState() {
    super.initState();
    _nomeController = TextEditingController();
    _tipoController = TextEditingController();
    _quantidadeController = TextEditingController();
    _minimoController = TextEditingController();
    _selectedTipo = null;
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _tipoController.dispose();
    _quantidadeController.dispose();
    _minimoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adicionar Bebida')),
      body: Consumer<BebidaProvider>(
        builder: (context, bebidaProvider, _) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Título
                  const Text(
                    'Adicionar Nova Bebida',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Campo Nome
                  TextField(
                    controller: _nomeController,
                    decoration: const InputDecoration(
                      labelText: 'Nome da Bebida',
                      hintText: 'Ex: Cerveja Premium',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.local_drink),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Campo Tipo -> Dropdown com sugestões
                  DropdownButtonFormField<String>(
                    initialValue: _selectedTipo,
                    decoration: const InputDecoration(
                      labelText: 'Tipo',
                      hintText: 'Selecione o tipo',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.category),
                    ),
                    items: _tiposDisponiveis
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (val) {
                      setState(() {
                        _selectedTipo = val;
                        _tipoController.text = val ?? '';
                      });
                    },
                  ),
                  const SizedBox(height: 12),

                  // Sugestões de nomes por tipo (chips)
                  if (_selectedTipo != null)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: _sugestoesPorTipo[_selectedTipo]!
                            .map((s) => ActionChip(
                                  label: Text(s),
                                  onPressed: () {
                                    setState(() {
                                      _nomeController.text = s;
                                    });
                                  },
                                ))
                            .toList(),
                      ),
                    ),
                  if (_selectedTipo != null) const SizedBox(height: 16),
                  const SizedBox(height: 16),

                  // Campo Quantidade Inicial
                  TextField(
                    controller: _quantidadeController,
                    decoration: const InputDecoration(
                      labelText: 'Quantidade Inicial',
                      hintText: 'Ex: 50',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.add_box),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),

                  // Campo Quantidade Mínima
                  TextField(
                    controller: _minimoController,
                    decoration: const InputDecoration(
                      labelText: 'Quantidade Mínima (Alerta)',
                      hintText: 'Ex: 5',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.warning),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 24),

                  // Botão Adicionar
                  bebidaProvider.isLoading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              // Validar campos
                              if (_nomeController.text.isEmpty ||
                                  _tipoController.text.isEmpty ||
                                  _quantidadeController.text.isEmpty ||
                                  _minimoController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Por favor, preencha todos os campos'),
                                  ),
                                );
                                return;
                              }

                              // Criar nova bebida com ID vazio (será gerado no Firestore)
                              final bebida = Bebida(
                                id: '', // ID será gerado automaticamente
                                nome: _nomeController.text,
                                tipo: _tipoController.text,
                                quantidade: int.tryParse(_quantidadeController.text) ?? 0,
                                minimo: int.tryParse(_minimoController.text) ?? 0,
                              );

                              // Adicionar no Firestore
                              await bebidaProvider.adicionarBebida(bebida);

                              if (mounted) {
                                Navigator.of(context).pop();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Bebida adicionada com sucesso!'),
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.save),
                            label: const Text('Adicionar Bebida'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
