// RepositaBar — Arquivo: models/bebida.dart
// Propósito: Modelo de dados que representa uma bebida armazenada no Firestore.
// Principais campos: `id`, `nome`, `tipo`, `minimo`, `quantidade`.
// Uso: Serializa/deserializa com `toMap()` / `fromMap()` e fornece `copyWith()`.
/// Modelo que representa uma bebida no Firestore
/// Contém informações sobre o nome, tipo, quantidade e quantidade mínima
class Bebida {
  final String id;
  final String nome;
  final String tipo;
  final int minimo;
  final int quantidade;

  Bebida({
    required this.id,
    required this.nome,
    required this.tipo,
    required this.minimo,
    required this.quantidade,
  });

  /// Converte um documento do Firestore para o objeto Bebida
  factory Bebida.fromMap(Map<String, dynamic> map) {
    return Bebida(
      id: map['id'] ?? '',
      nome: map['nome'] ?? '',
      tipo: map['tipo'] ?? '',
      minimo: map['minimo'] ?? 0,
      quantidade: map['quantidade'] ?? 0,
    );
  }

  /// Converte o objeto Bebida para um mapa compatível com o Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'tipo': tipo,
      'minimo': minimo,
      'quantidade': quantidade,
    };
  }

  /// Cria uma cópia do objeto Bebida com possibilidade de alterar alguns campos
  Bebida copyWith({
    String? id,
    String? nome,
    String? tipo,
    int? minimo,
    int? quantidade,
  }) {
    return Bebida(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      tipo: tipo ?? this.tipo,
      minimo: minimo ?? this.minimo,
      quantidade: quantidade ?? this.quantidade,
    );
  }

  /// Verifica se a bebida está em baixa quantidade
  bool estaBaixa() => quantidade < minimo;

  @override
  String toString() =>
      'Bebida(id: $id, nome: $nome, tipo: $tipo, minimo: $minimo, quantidade: $quantidade)';
}
