// RepositaBar — Arquivo: widgets/bebida_tile.dart
// Propósito: Representa um item visual na lista de bebidas (Tile).
// Uso: Exibe nome, tipo, quantidade e um indicador visual quando estoque está baixo.
import 'package:flutter/material.dart';
import '../models/bebida.dart';

/// Widget que representa um item da lista de bebidas
/// Exibe nome, tipo, quantidade com indicação visual se está abaixo do mínimo
class BebidaTile extends StatelessWidget {
  final Bebida bebida;
  final VoidCallback onTap;

  const BebidaTile({
    Key? key,
    required this.bebida,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final estaBaixa = bebida.estaBaixa();
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final danger = theme.colorScheme.error;
    final ratio = (bebida.minimo > 0) ? (bebida.quantidade / bebida.minimo) : 1.0;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: estaBaixa ? danger.withValues(alpha: 0.06) : null,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              // Avatar / Icon
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [primary.withValues(alpha: 0.9), primary.withValues(alpha: 0.6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 6, offset: Offset(0,3)),
                  ],
                ),
                child: Icon(Icons.local_drink, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 12),

              // Texto principal
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bebida.nome,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: estaBaixa ? FontWeight.w700 : FontWeight.w600,
                        color: estaBaixa ? danger : theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.secondary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            bebida.tipo,
                            style: TextStyle(fontSize: 12, color: theme.colorScheme.secondary),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text('Mín: ${bebida.minimo}', style: TextStyle(fontSize: 12, color: theme.disabledColor)),
                      ],
                    ),
                  ],
                ),
              ),

              // Progresso e ações
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Qtd: ${bebida.quantidade}', style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 80,
                    child: LinearProgressIndicator(
                      value: (ratio > 1) ? 1 : ratio,
                      color: estaBaixa ? danger : primary,
                      backgroundColor: theme.dividerColor.withValues(alpha: 0.06),
                      minHeight: 6,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove_red_eye, size: 18),
                        onPressed: onTap,
                        tooltip: 'Detalhes',
                      ),
                      IconButton(
                        icon: Icon(Icons.more_vert, size: 18),
                        onPressed: () {},
                        tooltip: 'Mais',
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
