// RepositaBar — Arquivo: screens/lista_bebidas_screen.dart
// Propósito: Tela que lista todas as bebidas cadastradas.
// Uso: Consome `BebidaProvider` e exibe cada item com `BebidaTile`.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bebida_provider.dart';
import '../widgets/bebida_tile.dart';

class ListaBebidasScreen extends StatelessWidget {
  const ListaBebidasScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Bebidas')),
      body: Consumer<BebidaProvider>(
        builder: (context, bebidaProvider, _) {
          if (bebidaProvider.bebidas.isEmpty) {
            return const Center(child: Text('Nenhuma bebida cadastrada'));
          }
          return ListView.builder(
            itemCount: bebidaProvider.bebidas.length,
            itemBuilder: (context, index) {
              final bebida = bebidaProvider.bebidas[index];
              return BebidaTile(
                bebida: bebida,
                onTap: () {
                  Navigator.of(context).pushNamed(
                    '/detalhes',
                    arguments: bebida.id,
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('/adicionar');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
