// RepositaBar — Arquivo: screens/home_screen.dart
// Propósito: Dashboard principal — mostra resumo do estoque e lista de itens recentes.
// Uso: Consome `AuthProvider` para exibir o nome do usuário e `BebidaProvider` para dados.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/bebida_provider.dart';
import '../widgets/bebida_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RepositaBar - Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthProvider>().logout();
              if (context.mounted) {
                Navigator.of(context).pushReplacementNamed('/login');
              }
            },
          ),
        ],
      ),
      body: Consumer<BebidaProvider>(
        builder: (context, bebidaProvider, _) {
          // Helper para extrair nome do usuário (suporta MockAuthService ou Firebase User)
          String _displayNameFromUser(dynamic user) {
            try {
              if (user == null) return 'Gestor';
              if (user is Map && user['displayName'] != null) return user['displayName'];
              if (user is Map && user['email'] != null) {
                final e = user['email'] as String;
                return e.split('@').first.split(RegExp(r'[._\-]')).map((p) => p.isEmpty ? '' : '${p[0].toUpperCase()}${p.substring(1)}').join(' ');
              }
              final dn = (user.displayName ?? ''); if (dn != null && dn.toString().isNotEmpty) return dn.toString();
              final em = (user.email ?? ''); if (em != null && em.toString().isNotEmpty) return em.toString().split('@').first;
              return 'Gestor';
            } catch (_) { return 'Gestor'; }
          }

          // Calcular totais
          final totalBebidas = bebidaProvider.bebidas.length;
          final bebidasBaixas = bebidaProvider.bebidas.where((b) => b.estaBaixa()).toList();
          final quantidadeBaixa = bebidasBaixas.length;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header com gradiente e pesquisa
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.primaryContainer],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: Offset(0,4))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Olá, ${_displayNameFromUser(context.read<AuthProvider>().user)}',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 6),
                      Text('Aqui está um resumo do estoque', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70)),
                      const SizedBox(height: 16),
                      // Search
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                        child: Row(
                          children: [
                            Icon(Icons.search, color: Theme.of(context).colorScheme.primaryContainer),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(border: InputBorder.none, hintText: 'Pesquisar bebida...'),
                              ),
                            ),
                            IconButton(icon: Icon(Icons.filter_list), onPressed: () {}),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Cards de resumo
                      Row(
                        children: [
                          Expanded(
                            child: Card(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Row(
                                  children: [
                                    CircleAvatar(backgroundColor: Theme.of(context).colorScheme.secondary, child: Icon(Icons.inventory_2, color: Colors.white)),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Total de itens', style: TextStyle(fontSize: 12, color: Theme.of(context).disabledColor)),
                                        SizedBox(height: 6),
                                        Text('$totalBebidas', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Card(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Row(
                                  children: [
                                    CircleAvatar(backgroundColor: Theme.of(context).colorScheme.error, child: Icon(Icons.warning_amber_rounded, color: Colors.white)),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Em baixa', style: TextStyle(fontSize: 12, color: Theme.of(context).disabledColor)),
                                        SizedBox(height: 6),
                                        Text('$quantidadeBaixa', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.error)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // Lista de bebidas recentes
                      Align(alignment: Alignment.centerLeft, child: Text('Itens Recentes', style: Theme.of(context).textTheme.headlineSmall)),
                      const SizedBox(height: 8),
                      if (bebidaProvider.bebidas.isEmpty)
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              children: [
                                Icon(Icons.local_bar, size: 48, color: Theme.of(context).colorScheme.primary),
                                const SizedBox(height: 8),
                                Text('Nenhuma bebida cadastrada', style: TextStyle(color: Theme.of(context).disabledColor)),
                                const SizedBox(height: 8),
                                TextButton.icon(onPressed: () => Navigator.of(context).pushNamed('/adicionar'), icon: Icon(Icons.add), label: Text('Adicionar Primeira Bebida')),
                              ],
                            ),
                          ),
                        )
                      else
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: bebidaProvider.bebidas.length.clamp(0, 8),
                          itemBuilder: (context, idx) {
                            final b = bebidaProvider.bebidas[idx];
                            return BebidaTile(bebida: b, onTap: () => Navigator.of(context).pushNamed('/detalhes', arguments: b));
                          },
                        ),

                      const SizedBox(height: 20),

                      // Ações rápidas
                      Row(
                        children: [
                          Expanded(child: ElevatedButton.icon(onPressed: () => Navigator.of(context).pushNamed('/lista'), icon: Icon(Icons.list), label: Text('Ver todas'))),
                          const SizedBox(width: 12),
                          FloatingActionButton(onPressed: () => Navigator.of(context).pushNamed('/adicionar'), child: Icon(Icons.add)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
