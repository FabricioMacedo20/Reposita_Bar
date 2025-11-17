# Instruções para Agentes de IA - RepositaBar

## 📱 Visão Geral do Projeto

**RepositaBar** é um aplicativo Flutter para controle de estoque de bebidas em bares/restaurantes. Stack: Flutter 3.0+, Firebase (Firestore + Auth), Provider para gerenciamento de estado, Dart 3.0+.

## 🏗️ Arquitetura

### Camadas de Dados
- **Models** (`lib/models/bebida.dart`): `Bebida` com métodos `fromMap()`, `toMap()`, `copyWith()`, `estaBaixa()` para integração Firestore
- **Services** (`lib/services/`): Abstraem Firebase. `BebidaService` (CRUD + streams), `AuthService` (autenticação + validação de senhas)
- **Providers** (`lib/providers/`): `ChangeNotifier`-based. `AuthProvider` gerencia estado de login/registro, `BebidaProvider` inicializa listeners em stream

### Fluxo de Dados
1. **Telas** observam Providers via `Consumer`/`watch`
2. **Providers** chamam métodos `Services` e notificam listeners
3. **Services** manipulam Firestore com coleta padrão `'bebidas'` para docs
4. **Modelos** convertem dados via `fromMap()`/`toMap()`

### Padrões Críticos
- **Firestore**: Doc IDs gerados por refs, armazenados no campo `'id'`
- **Quantidade**: Operações `adicionarQuantidade()` e `removerQuantidade()` usam `.clamp(0, 999999)` para evitar negativos
- **Streams**: `BebidaProvider._initializeBebidas()` escuta contínua de Firestore
- **Erro de Auth**: `AuthService._handleAuthException()` mapeia códigos Firebase para mensagens legíveis

## 📂 Estrutura de Arquivos

```
lib/
├── main.dart                    # MultiProvider setup, Firebase.initializeApp(), AuthWrapper nav
├── firebase_options.dart        # Template (gerado por `flutterfire configure`)
├── models/bebida.dart           # Modelo com serialização Firestore
├── services/
│   ├── auth_service.dart        # Wrapper FirebaseAuth com validação
│   └── bebida_service.dart      # Operações Firestore, streams
├── providers/
│   ├── auth_provider.dart       # ChangeNotifier com listener em stream
│   └── bebida_provider.dart     # ChangeNotifier com CRUD wrapper
├── screens/                     # Telas: login, home (dashboard), lista, detalhes, adicionar
└── widgets/                     # (Vazio - criar reutilizáveis aqui)
```

## 🔧 Fluxos de Desenvolvimento

### Adicionar Novo Campo a Bebida
1. Atualizar `lib/models/bebida.dart`: adicionar campo na classe, em `fromMap()`, `toMap()`, `copyWith()`, `toString()`
2. Atualizar `BebidaService`: se precisar de operação especial (ex: `adicionarQuantidade`), implementar método
3. Atualizar `BebidaProvider`: expor getter se necessário
4. Atualizar telas: usar `Consumer<BebidaProvider>` para ler/escrever

### Firebase Setup
Execute `flutterfire configure` após criar projeto Firebase. Isso gera `firebase_options.dart` com PlataformOptions. Firestore deve ter coleção `'bebidas'` em modo teste (desenvolvimento) ou regras apropriadas (produção).

### Testando Localmente
```bash
flutter pub get
flutter run
```
Não há testes unitários configurados — adicione em `test/` conforme necessário.

## ⚠️ Convenções & Armadilhas

1. **IDs Firestore**: Sempre inicialize `Bebida(id: '', ...)` na tela de criação; `BebidaService.adicionarBebida()` atribui ID automático
2. **Quantity Bounds**: `removerQuantidade()` clamps para 0 — não lança erro se quantidade < pedido
3. **Async Loading**: Providers setam `_isLoading = true` antes de operações async; telas devem verificar em `Consumer`
4. **Error Handling**: `AuthProvider._errorMessage` captura exceções; telas mostram via `ScaffoldMessenger` ou Dialog
5. **Português**: Código, comentários e nomes em português brasileiro

## 🔄 Integrações Firebase

- **Authentication**: Email/senha via `FirebaseAuth`. Validação de senha mínimo 6 chars em `AuthService.register()`
- **Firestore**: Coleta `'bebidas'`, docs com campos `{id, nome, tipo, minimo, quantidade}`
- **Streams**: `BebidaService.streamBebidas()` retorna `Stream<List<Bebida>>` para listeners em tempo real

## 📝 Exemplos de Padrões

### Consumir Provider (Tela)
```dart
Consumer<BebidaProvider>(
  builder: (context, provider, _) {
    if (provider.isLoading) return CircularProgressIndicator();
    return ListView(
      children: provider.bebidas.map((b) => BebidaTile(bebida: b)).toList(),
    );
  },
)
```

### Adicionar Bebida (Serviço)
```dart
final bebida = Bebida(id: '', nome: 'Cerveja', tipo: 'Lager', minimo: 5, quantidade: 20);
await bebidaProvider.adicionarBebida(bebida); // Service gera ID
```

### Verificar Status Baixo
```dart
if (bebida.estaBaixa()) {
  // Mostrar alerta visual ou cor diferente
}
```

## 🚀 Próximos Passos (Não Implementado)

- Testes unitários/widget (`test/`)
- Widgets reutilizáveis em `lib/widgets/` (ex: `BebidaTile` pode ser melhorado)
- Utilitários em `lib/utils/` (formatação, validação customizada)
- Autenticação por telefone ou Google
- Relatórios/analytics

## 📚 Referências

- README.md — Funcionalidades e requisitos
- SETUP.md — Guia configuração Firebase passo-a-passo
- PROJECT_STRUCTURE.md — Fluxo de dados detalhado
- TESTING_GUIDE.md — Cenários de teste
