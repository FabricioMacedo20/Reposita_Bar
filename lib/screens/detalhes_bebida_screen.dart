// RepositaBar — Arquivo: screens/detalhes_bebida_screen.dart
// Propósito: Tela de visualização e edição de uma única `Bebida`.
// Uso: Busca a bebida pelo `id`, permite edição e reposição de estoque.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/bebida.dart';
import '../providers/bebida_provider.dart';

class DetalhesBebidaScreen extends StatefulWidget {
  final String? bebidaId;

  const DetalhesBebidaScreen({Key? key, this.bebidaId}) : super(key: key);

  @override
  State<DetalhesBebidaScreen> createState() => _DetalhesBebidaScreenState();
}

class _DetalhesBebidaScreenState extends State<DetalhesBebidaScreen> {
  late TextEditingController _nomeController;
  late TextEditingController _tipoController;
  late TextEditingController _quantidadeController;
  late TextEditingController _minimoController;
  
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _nomeController = TextEditingController();
    _tipoController = TextEditingController();
    _quantidadeController = TextEditingController();
    _minimoController = TextEditingController();
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _tipoController.dispose();
    _quantidadeController.dispose();
    _minimoController.dispose();
    super.dispose();
  }

  void _preencherCampos(Bebida bebida) {
    _nomeController.text = bebida.nome;
    _tipoController.text = bebida.tipo;
    _quantidadeController.text = bebida.quantidade.toString();
    _minimoController.text = bebida.minimo.toString();
  }

  @override
  Widget build(BuildContext context) {
    final bebidaId = widget.bebidaId ??
        ModalRoute.of(context)?.settings.arguments as String?;

    if (bebidaId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalhes')),
        body: const Center(child: Text('Bebida não encontrada')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes da Bebida'),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.close : Icons.edit),
            onPressed: () {
              setState(() {
                _isEditing = !_isEditing;
              });
            },
          ),
        ],
      ),
      body: Consumer<BebidaProvider>(
        builder: (context, bebidaProvider, _) {
          final bebida = bebidaProvider.bebidas.where((b) => b.id == bebidaId).firstOrNull;

          if (bebida == null) {
            return const Center(child: Text('Bebida não encontrada'));
          }

          // Preencher campos na primeira renderização
          if (_nomeController.text.isEmpty) {
            _preencherCampos(bebida);
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Modo visualização ou edição
                  if (!_isEditing)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bebida.nome,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Tipo: ${bebida.tipo}'),
                                const SizedBox(height: 8),
                                Text(
                                  'Quantidade: ${bebida.quantidade}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: bebida.estaBaixa() ? Colors.red : Colors.green,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text('Mínimo: ${bebida.minimo}'),
                                if (bebida.estaBaixa())
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      color: Colors.red[100],
                                      child: const Row(
                                        children: [
                                          Icon(Icons.warning, color: Colors.red),
                                          SizedBox(width: 8),
                                          Text(
                                            'Estoque em baixa quantidade',
                                            style: TextStyle(
                                              color: Colors.red,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    Column(
                      children: [
                        TextField(
                          controller: _nomeController,
                          decoration: const InputDecoration(
                            labelText: 'Nome',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _tipoController,
                          decoration: const InputDecoration(
                            labelText: 'Tipo',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _quantidadeController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Quantidade',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _minimoController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Quantidade Mínima',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () async {
                            final bebidaAtualizada = bebida.copyWith(
                              nome: _nomeController.text,
                              tipo: _tipoController.text,
                              quantidade: int.tryParse(_quantidadeController.text) ?? 0,
                              minimo: int.tryParse(_minimoController.text) ?? 0,
                            );
                            await bebidaProvider.atualizarBebida(bebidaAtualizada);
                            setState(() {
                              _isEditing = false;
                            });
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Bebida atualizada com sucesso!'),
                                ),
                              );
                            }
                          },
                          icon: const Icon(Icons.save),
                          label: const Text('Salvar Alterações'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),

                  // Seção de reposição (sempre visível)
                  const Text(
                    'Reposição de Estoque',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Botões de adicionar/remover quantidade
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            await bebidaProvider.adicionarQuantidade(bebidaId, 1);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Quantidade adicionada!'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Adicionar 1'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            await bebidaProvider.removerQuantidade(bebidaId, 1);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Quantidade removida!'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.remove),
                          label: const Text('Remover 1'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Botão deletar
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Confirmar Exclusão'),
                            content: Text(
                              'Tem certeza que deseja deletar ${bebida.nome}?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Cancelar'),
                              ),
                              TextButton(
                                onPressed: () async {
                                  await bebidaProvider.removerBebida(bebidaId);
                                  if (context.mounted) {
                                    Navigator.pop(context);
                                    Navigator.of(context).pop();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Bebida deletada com sucesso!'),
                                      ),
                                    );
                                  }
                                },
                                child: const Text(
                                  'Deletar',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      icon: const Icon(Icons.delete),
                      label: const Text('Deletar Bebida'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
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
