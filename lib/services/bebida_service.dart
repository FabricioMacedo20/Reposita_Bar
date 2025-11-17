// RepositaBar — Arquivo: services/bebida_service.dart
// Propósito: Interface com o Firestore para operações CRUD na coleção `bebidas`.
// Principais métodos: `adicionarBebida`, `removerBebida`, `atualizarBebida`, `streamBebidas`.
// Observação: `adicionarBebida` gera ID quando `bebida.id` está vazio.
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/bebida.dart';

class BebidaService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionPath = 'bebidas';

  Future<void> adicionarBebida(Bebida bebida) async {
    final col = _firestore.collection(_collectionPath);
    if (bebida.id.isEmpty) {
      final docRef = col.doc();
      final map = bebida.toMap()..['id'] = docRef.id;
      await docRef.set(map);
    } else {
      final docRef = col.doc(bebida.id);
      final map = bebida.toMap()..['id'] = bebida.id;
      await docRef.set(map, SetOptions(merge: true));
    }
  }

  Future<void> removerBebida(String id) async {
    await _firestore.collection(_collectionPath).doc(id).delete();
  }

  Future<void> atualizarBebida(Bebida bebida) async {
    final docRef = _firestore.collection(_collectionPath).doc(bebida.id);
    await docRef.update(bebida.toMap());
  }

  Future<void> adicionarQuantidade(String id, int quantidade) async {
    final docRef = _firestore.collection(_collectionPath).doc(id);
    final doc = await docRef.get();
    if (doc.exists) {
      final data = doc.data();
      if (data != null) {
        final bebida = Bebida.fromMap({...data, 'id': doc.id});
        final nova = bebida.copyWith(quantidade: bebida.quantidade + quantidade);
        await docRef.update(nova.toMap());
      }
    }
  }

  Future<void> removerQuantidade(String id, int quantidade) async {
    final docRef = _firestore.collection(_collectionPath).doc(id);
    final doc = await docRef.get();
    if (doc.exists) {
      final data = doc.data();
      if (data != null) {
        final bebida = Bebida.fromMap({...data, 'id': doc.id});
        final novaQuantidade = (bebida.quantidade - quantidade).clamp(0, 999999);
        await docRef.update(bebida.copyWith(quantidade: novaQuantidade).toMap());
      }
    }
  }

  Stream<List<Bebida>> streamBebidas() {
    return _firestore.collection(_collectionPath).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Bebida.fromMap({...data, 'id': doc.id});
      }).toList();
    });
  }

  Future<Bebida?> getBebida(String id) async {
    final doc = await _firestore.collection(_collectionPath).doc(id).get();
    if (doc.exists) {
      final data = doc.data();
      if (data != null) {
        return Bebida.fromMap({...data, 'id': doc.id});
      }
    }
    return null;
  }
}
