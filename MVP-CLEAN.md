# Migracao MVP → Clean Architecture

> **De:** Layer-First MVP + Contracts/Presenter/setState (branch `mvp`)
> **Para:** Feature-First Clean Architecture + Riverpod/UseCases/Either (branch `clean-architecture`)

---

## 1. O que e Clean Architecture?

Clean Architecture (Uncle Bob, 2012) organiza o software em **camadas concentricas** onde dependencias so apontam **para dentro**. O nucleo (dominio) nao depende de nada externo — nem de Flutter, nem de Firebase, nem de banco de dados.

```
┌─────────────────────────────────────────────────────────┐
│        PRESENTATION (Flutter Widgets, Riverpod)         │
│  ┌─────────────────────────────────────────────────┐    │
│  │          DATA (Firebase, Hive, API, Mock)       │    │
│  │  ┌─────────────────────────────────────────┐    │    │
│  │  │     DOMAIN (Entities, UseCases, Repos)  │    │    │
│  │  │                                         │    │    │
│  │  │     ★ Dart puro, zero dependencias ★    │    │    │
│  │  └─────────────────────────────────────────┘    │    │
│  └─────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────┘

Regra: dependencias SEMPRE apontam para dentro (→ Domain)
  - Presentation depende de Domain
  - Data depende de Domain
  - Domain NAO depende de nada
```

### As 3 Camadas no Flutter

| Camada | O que contem | Depende de | Tecnologias |
|--------|-------------|------------|-------------|
| **Domain** | Entities, Use Cases, Repository interfaces | **Nada** (Dart puro) | fpdart (Either) |
| **Data** | Models (serialization), Data Sources, Repository impls | Domain | Firebase, Hive, HTTP |
| **Presentation** | Screens, Widgets, Notifiers, Providers | Domain (via DI) | Flutter, Riverpod |

---

## 2. Diferencas MVP vs Clean Architecture

| Aspecto | MVP (branch mvp) | Clean Architecture (branch clean-architecture) |
|---------|-------------------|------------------------------------------------|
| **Organizacao** | Layer-First (`contracts/`, `presenters/`, `views/`) | **Feature-First** (`features/chat/domain/`, `features/chat/data/`, `features/chat/presentation/`) |
| **Logica de negocio** | Presenter (1 classe por tela) | **Use Cases** (1 classe por operacao) |
| **Comunicacao View ↔ Logica** | Contract (abstract class) | **Riverpod** (ref.watch/ref.read) |
| **Estado** | setState() + ValueNotifier | **StateNotifier** + AsyncValue via Riverpod |
| **Modelos** | 1 classe com dados + toMap/fromMap | **Entity** (pura) + **Model** (serialization) |
| **Repositories** | Concretos, singleton (.instance) | **Abstract** (domain) + **Impl** (data), injetados via Riverpod |
| **Data Sources** | Nao existe (repo faz tudo) | **Separados**: Remote (Firebase) + Local (Hive/Mock) |
| **Error Handling** | Nenhum (operacoes sincronas mock) | **Either<Failure, T>** com fpdart |
| **Dependency Injection** | Manual (instancia no initState) | **Riverpod** (Provider tree automatico) |
| **Testabilidade** | Boa (Presenter e Dart puro) | **Excelente** (cada camada testavel isoladamente) |
| **Pacotes de estado** | Nenhum (setState puro) | **flutter_riverpod** |
| **Tema global** | ThemeService singleton + ValueNotifier | **Riverpod Provider** em core/theme/ |

---

## 3. Comparacao de Estrutura de Pastas

### ANTES (MVP — Layer-First)

```
lib/
├── main.dart                      ValueListenableBuilder
├── router.dart
│
├── contracts/                     ← 11 interfaces View ↔ Presenter
│   ├── contacts_list_contract.dart
│   ├── mobile_chat_contract.dart
│   └── ... (11 arquivos)
│
├── presenters/                    ← 11 classes com logica
│   ├── contacts_list_presenter.dart
│   ├── mobile_chat_presenter.dart
│   └── ... (11 arquivos)
│
├── services/                      ← Singletons
│   └── theme_service.dart
│
├── models/                        ← Dados + serializacao juntos
│   ├── message.dart
│   ├── chat_contact.dart
│   ├── group.dart
│   ├── status_model.dart
│   ├── user_model.dart
│   ├── app_theme_model.dart
│   └── repositories/             ← Concretos com mock data
│       ├── chat_repository.dart
│       ├── group_repository.dart
│       └── ... (6 arquivos)
│
├── views/                         ← Tudo que e UI junto
│   ├── screens/ (11 telas)
│   └── widgets/ (16 widgets)
│
└── utils/
    ├── colors.dart
    ├── utils.dart
    └── enums/message_enum.dart
```

### DEPOIS (Clean Architecture — Feature-First)

```
lib/
├── main.dart                      ProviderScope + ConsumerWidget
├── router.dart
│
├── core/                          ← Compartilhado por todas as features
│   ├── error/
│   │   ├── failures.dart          Failure classes
│   │   └── exceptions.dart        Exception classes
│   ├── usecases/
│   │   └── usecase.dart           Base abstrata
│   ├── providers/
│   │   └── core_providers.dart    Firebase, SharedPrefs
│   ├── theme/
│   │   ├── app_theme_model.dart   Modelo de tema
│   │   └── theme_provider.dart    Riverpod provider
│   ├── utils/
│   ├── enums/
│   └── widgets/
│
├── features/
│   ├── chat/                      ← Feature completa com 3 camadas
│   │   ├── domain/                ★ Dart puro
│   │   │   ├── entities/
│   │   │   │   ├── message_entity.dart
│   │   │   │   └── chat_contact_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── chat_repository.dart       ABSTRACT
│   │   │   └── usecases/
│   │   │       ├── get_contacts.dart
│   │   │       ├── get_messages.dart
│   │   │       ├── send_message.dart
│   │   │       └── mark_messages_seen.dart
│   │   ├── data/                  ★ Implementacao externa
│   │   │   ├── models/
│   │   │   │   ├── message_model.dart         fromMap/toMap
│   │   │   │   └── chat_contact_model.dart
│   │   │   ├── datasources/
│   │   │   │   ├── chat_local_data_source.dart    Mock/Hive
│   │   │   │   └── chat_remote_data_source.dart   Firebase
│   │   │   └── repositories/
│   │   │       └── chat_repository_impl.dart
│   │   └── presentation/         ★ Flutter UI
│   │       ├── providers/
│   │       │   └── chat_providers.dart
│   │       ├── notifiers/
│   │       │   ├── contacts_notifier.dart
│   │       │   └── chat_notifier.dart
│   │       ├── screens/
│   │       │   ├── mobile_layout_screen.dart
│   │       │   └── mobile_chat_screen.dart
│   │       └── widgets/
│   │           ├── contacts_list.dart
│   │           ├── chat_list.dart
│   │           └── ... (8 widgets)
│   │
│   ├── auth/     (mesma estrutura domain/data/presentation)
│   ├── groups/   (mesma estrutura)
│   ├── status/   (mesma estrutura)
│   ├── contacts/ (mesma estrutura)
│   └── settings/ (apenas presentation — usa core/theme)
```

---

## 4. Comparacao de Codigo: Enviar Mensagem

### MVP — Como funciona hoje

```dart
// ══════ CONTRACT ══════
// lib/contracts/mobile_chat_contract.dart
abstract class MobileChatViewContract {
  void showMessages(List<Message> messages);
  void clearReplyPreview();
  void clearTextField();
}

// ══════ PRESENTER ══════
// lib/presenters/mobile_chat_presenter.dart
class MobileChatPresenter {
  final MobileChatViewContract _view;
  final ChatRepository _repo = ChatRepository.instance;  // singleton concreto

  MobileChatPresenter(this._view);

  void sendMessage({required String contactId, required String text, ...}) {
    _repo.sendMessage(contactId: contactId, text: text, ...);
    _view.clearReplyPreview();
    _view.clearTextField();
    _view.showMessages(_repo.getMessages(contactId));
  }
}

// ══════ VIEW ══════
// lib/views/screens/mobile_chat_screen.dart
class _MobileChatScreenState extends State<MobileChatScreen>
    implements MobileChatViewContract {
  late MobileChatPresenter _presenter;
  List<Message> _messages = [];

  @override
  void initState() {
    _presenter = MobileChatPresenter(this);  // DI manual
    _presenter.loadMessages(widget.uid);
  }

  @override
  void showMessages(List<Message> messages) {
    setState(() => _messages = messages);    // callback via contract
  }

  @override
  Widget build(BuildContext context) {
    // usa _messages, chama _presenter.sendMessage(...)
  }
}
```

### Clean Architecture — Como vai ficar

```dart
// ══════ ENTITY (Domain — Dart puro) ══════
// lib/features/chat/domain/entities/message_entity.dart
class MessageEntity {
  final String messageId;
  final String senderId;
  final String receiverId;
  final String text;
  final MessageEnum type;
  final DateTime timeSent;
  final bool isSeen;
  // ... sem toMap/fromMap!

  const MessageEntity({required this.messageId, ...});
}

// ══════ ABSTRACT REPOSITORY (Domain — interface) ══════
// lib/features/chat/domain/repositories/chat_repository.dart
abstract class ChatRepository {
  Future<Either<Failure, List<MessageEntity>>> getMessages(String contactId);
  Future<Either<Failure, void>> sendMessage(MessageEntity message);
}

// ══════ USE CASE (Domain — 1 operacao) ══════
// lib/features/chat/domain/usecases/send_message.dart
class SendMessage implements UseCase<void, SendMessageParams> {
  final ChatRepository repository;
  SendMessage(this.repository);

  @override
  Future<Either<Failure, void>> call(SendMessageParams params) {
    return repository.sendMessage(params.message);
  }
}

// ══════ MODEL (Data — serialization) ══════
// lib/features/chat/data/models/message_model.dart
class MessageModel extends MessageEntity {
  const MessageModel({required super.messageId, ...});

  factory MessageModel.fromMap(Map<String, dynamic> map) { ... }
  Map<String, dynamic> toMap() { ... }
}

// ══════ DATA SOURCE (Data — onde os dados vivem) ══════
// lib/features/chat/data/datasources/chat_local_data_source.dart
class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  // Mock data (hoje) — sera Hive/Firebase amanha
  final List<MessageModel> _messages = [...];

  @override
  Future<List<MessageModel>> getMessages(String contactId) async { ... }

  @override
  Future<void> sendMessage(MessageModel message) async { ... }
}

// ══════ REPOSITORY IMPL (Data — coordena data sources) ══════
// lib/features/chat/data/repositories/chat_repository_impl.dart
class ChatRepositoryImpl implements ChatRepository {
  final ChatLocalDataSource localDataSource;
  ChatRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages(String contactId) async {
    try {
      final messages = await localDataSource.getMessages(contactId);
      return Right(messages);  // MessageModel IS-A MessageEntity
    } on CacheException {
      return Left(CacheFailure());
    }
  }
}

// ══════ PROVIDERS (Presentation — DI com Riverpod) ══════
// lib/features/chat/presentation/providers/chat_providers.dart
final chatLocalDataSourceProvider = Provider<ChatLocalDataSource>((ref) {
  return ChatLocalDataSourceImpl();
});

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(localDataSource: ref.watch(chatLocalDataSourceProvider));
});

final sendMessageUseCaseProvider = Provider<SendMessage>((ref) {
  return SendMessage(ref.watch(chatRepositoryProvider));
});

final chatNotifierProvider = StateNotifierProvider
    .family<ChatNotifier, AsyncValue<List<MessageEntity>>, String>(
  (ref, contactId) => ChatNotifier(
    getMessages: ref.watch(getMessagesUseCaseProvider),
    sendMessage: ref.watch(sendMessageUseCaseProvider),
  )..loadMessages(contactId),
);

// ══════ NOTIFIER (Presentation — substitui Presenter) ══════
// lib/features/chat/presentation/notifiers/chat_notifier.dart
class ChatNotifier extends StateNotifier<AsyncValue<List<MessageEntity>>> {
  final GetMessages _getMessages;
  final SendMessage _sendMessage;

  ChatNotifier({required GetMessages getMessages, required SendMessage sendMessage})
      : _getMessages = getMessages,
        _sendMessage = sendMessage,
        super(const AsyncValue.loading());

  Future<void> loadMessages(String contactId) async {
    state = const AsyncValue.loading();
    final result = await _getMessages(GetMessagesParams(contactId: contactId));
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (messages) => AsyncValue.data(messages),
    );
  }

  Future<void> send(MessageEntity message) async {
    await _sendMessage(SendMessageParams(message: message));
    await loadMessages(message.receiverId);
  }
}

// ══════ SCREEN (Presentation — ConsumerWidget) ══════
// lib/features/chat/presentation/screens/mobile_chat_screen.dart
class MobileChatScreen extends ConsumerWidget {
  final String contactId;
  const MobileChatScreen({required this.contactId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatState = ref.watch(chatNotifierProvider(contactId));

    return Scaffold(
      body: chatState.when(
        loading: () => const Loader(),
        error: (e, _) => ErrorScreen(error: e.toString()),
        data: (messages) => ChatList(messages: messages),
      ),
    );
  }
}
```

---

## 5. Fluxo de Dados Comparado

### MVP — Fluxo de Enviar Mensagem

```
User taps Send
       │
       ▼
[BottomChatField]  ─── callback ───►  [MobileChatScreen]
                                             │
                                    _presenter.sendMessage()
                                             │
                                             ▼
                                    [MobileChatPresenter]
                                             │
                                    _repo.sendMessage()
                                             │
                                             ▼
                                    [ChatRepository.instance]  ← singleton concreto
                                             │
                                    salva em lista mock
                                             │
                                             ▼
                                    _view.showMessages()  ← callback via contract
                                             │
                                             ▼
                                    [MobileChatScreen]
                                             │
                                    setState(() => ...)
```

### Clean Architecture — Fluxo de Enviar Mensagem

```
User taps Send
       │
       ▼
[BottomChatField]  ─── callback ───►  [MobileChatScreen]
                                             │
                                    ref.read(chatNotifier).send()
                                             │
                                             ▼
                                    [ChatNotifier]  ← StateNotifier
                                             │
                                    _sendMessage(params)
                                             │
                                             ▼
                                    [SendMessage UseCase]  ← Domain (Dart puro)
                                             │
                                    repository.sendMessage()
                                             │
                                             ▼
                                    [ChatRepository]  ← Abstract interface (Domain)
                                             │
                               resolvido em runtime via Riverpod para:
                                             │
                                             ▼
                                    [ChatRepositoryImpl]  ← Data layer
                                             │
                               localDataSource.sendMessage()
                                             │
                                             ▼
                                    [ChatLocalDataSource]  ← Mock data (hoje)
                                             │                  Firebase (futuro)
                                    salva dados
                                             │
                                             ▼
                                    return Right(void)  ← Either<Failure, void>
                                             │
                                    volta pela cadeia...
                                             │
                                             ▼
                                    [ChatNotifier]
                                             │
                                    state = AsyncValue.data(messages)
                                             │
                                             ▼
                                    Riverpod notifica ConsumerWidget
                                             │
                                    UI rebuida automaticamente
```

---

## 6. Mapeamento Completo: Arquivo por Arquivo

### O que MUDA

| Arquivo MVP | Destino Clean Architecture | Tipo de mudanca |
|-------------|---------------------------|-----------------|
| `contracts/*.dart` (11 arquivos) | **DELETADOS** | Riverpod substitui contracts |
| `presenters/*.dart` (11 arquivos) | **DELETADOS** → Use Cases + Notifiers | Logica dividida em 2 |
| `services/theme_service.dart` | `core/theme/theme_provider.dart` | Singleton → Riverpod Provider |
| `models/message.dart` | `chat/domain/entities/` + `chat/data/models/` | 1 arquivo → 2 (entity + model) |
| `models/chat_contact.dart` | `chat/domain/entities/` + `chat/data/models/` | 1 → 2 |
| `models/user_model.dart` | `auth/domain/entities/` + `auth/data/models/` | 1 → 2 |
| `models/group.dart` | `groups/domain/entities/` + `groups/data/models/` | 1 → 2 |
| `models/status_model.dart` | `status/domain/entities/` + `status/data/models/` | 1 → 2 |
| `models/app_theme_model.dart` | `core/theme/app_theme_model.dart` | Apenas move |
| `models/repositories/chat_repository.dart` | `chat/domain/repos/` (abstract) + `chat/data/repos/` (impl) + `chat/data/datasources/` | 1 → 3 |
| `models/repositories/group_repository.dart` | `groups/domain/repos/` + `groups/data/repos/` + `groups/data/datasources/` | 1 → 3 |
| `models/repositories/status_repository.dart` | `status/domain/repos/` + `status/data/repos/` + `status/data/datasources/` | 1 → 3 |
| `models/repositories/auth_repository.dart` | `auth/domain/repos/` + `auth/data/repos/` + `auth/data/datasources/` | 1 → 3 |
| `models/repositories/contact_repository.dart` | `contacts/domain/repos/` + `contacts/data/repos/` + `contacts/data/datasources/` | 1 → 3 |
| `views/screens/*.dart` | `features/xxx/presentation/screens/` | Move + refatora (ConsumerWidget) |
| `views/widgets/*.dart` | `features/xxx/presentation/widgets/` ou `core/widgets/` | Move + refatora |

### O que NAO muda (apenas move)

| Arquivo MVP | Destino Clean Architecture |
|-------------|---------------------------|
| `utils/colors.dart` | `core/utils/colors.dart` |
| `utils/utils.dart` | `core/utils/utils.dart` |
| `utils/mock_profile_pics.dart` | `core/utils/mock_profile_pics.dart` |
| `utils/message_reply.dart` | `core/utils/message_reply.dart` |
| `utils/enums/message_enum.dart` | `core/enums/message_enum.dart` |
| `views/widgets/custom_button.dart` | `core/widgets/custom_button.dart` |
| `views/widgets/error.dart` | `core/widgets/error.dart` |
| `views/widgets/loader.dart` | `core/widgets/loader.dart` |
| `views/widgets/profile_avatar.dart` | `core/widgets/profile_avatar.dart` |
| `router.dart` | `router.dart` (atualiza imports) |
| `main.dart` | `main.dart` (refatora para ProviderScope) |

### O que e NOVO (nao existia no MVP)

| Novo arquivo | Proposito |
|-------------|-----------|
| `core/error/failures.dart` | Classes Failure para error handling |
| `core/error/exceptions.dart` | Classes Exception para data layer |
| `core/usecases/usecase.dart` | Classe abstrata base para Use Cases |
| `core/providers/core_providers.dart` | Providers compartilhados (Firebase, etc.) |
| `core/theme/theme_provider.dart` | Provider Riverpod para tema global |
| `features/*/domain/usecases/*.dart` | Use Cases (1 por operacao de negocio) |
| `features/*/data/datasources/*.dart` | Data Sources (local + remote) |
| `features/*/presentation/providers/*.dart` | Wiring de DI com Riverpod |
| `features/*/presentation/notifiers/*.dart` | StateNotifiers (substituem Presenters) |

---

## 7. Contagem de Arquivos

| Categoria | MVP | Clean Architecture | Diferenca |
|-----------|-----|---------------------|-----------|
| Contracts | 11 | 0 | -11 |
| Presenters | 11 | 0 | -11 |
| Services | 1 | 0 | -1 |
| Models (unico) | 7 | 0 | -7 |
| Repositories (concreto unico) | 6 | 0 | -6 |
| Core (error, usecase, providers, theme) | 0 | ~8 | +8 |
| Entities (domain) | 0 | 6 | +6 |
| Abstract Repositories (domain) | 0 | 6 | +6 |
| Use Cases (domain) | 0 | ~15 | +15 |
| Models (data, com serialization) | 0 | 6 | +6 |
| Data Sources (data) | 0 | ~12 | +12 |
| Repository Impls (data) | 0 | 6 | +6 |
| Providers (presentation) | 0 | 6 | +6 |
| Notifiers (presentation) | 0 | ~8 | +8 |
| Screens | 11 | 11 | 0 (refatorados) |
| Widgets | 16 | 16 | 0 (movidos) |
| **TOTAL** | ~63 | ~104 | **+41** |

> **Nota:** Clean Architecture tem mais arquivos, mas cada arquivo tem uma **unica responsabilidade** clara. Isso facilita testes, manutencao e troca de dependencias.

---

## 8. Vantagens e Desvantagens

### Vantagens da Clean Architecture sobre MVP

| Vantagem | Detalhe |
|----------|---------|
| **Independencia de framework** | Domain layer e Dart puro — funciona sem Flutter |
| **Testabilidade maxima** | Cada camada testavel isoladamente (unit, integration, widget) |
| **Troca facil de datasource** | Trocar mock → Firebase = mudar 1 arquivo (DataSource) |
| **Error handling robusto** | Either<Failure, T> — nunca crash inesperado |
| **DI automatica** | Riverpod gerencia lifecycle e injecao automaticamente |
| **Feature-First** | Cada feature e uma "mini-app" independente |
| **Use Cases reutilizaveis** | `SendMessage` pode ser chamado de qualquer tela |
| **State management reativo** | ConsumerWidget rebuida automaticamente quando estado muda |
| **Escalabilidade** | Adicionar feature nova = copiar estrutura, sem tocar no existente |

### Desvantagens

| Desvantagem | Detalhe |
|-------------|---------|
| **Mais arquivos** | ~41 arquivos a mais que MVP |
| **Boilerplate inicial** | Entity + Model + DataSource + Repo interface + Repo impl + UseCase + Notifier + Provider por feature |
| **Curva de aprendizado** | Precisa entender Either, Riverpod, Dependency Rule |
| **Over-engineering para apps pequenos** | Para apps simples, MVP ou MVC pode ser suficiente |
| **Mais indirections** | Screen → Notifier → UseCase → Repository → DataSource (5 niveis) |

---

## 9. Quando usar cada arquitetura?

| Cenario | Recomendacao |
|---------|--------------|
| App pequeno/prototipo | MVC ou MVP |
| App medio com 1 desenvolvedor | MVP ou Clean simplificado |
| App medio/grande com equipe | **Clean Architecture** |
| App com multiplas fontes de dados | **Clean Architecture** |
| App que vai trocar backend | **Clean Architecture** |
| App que precisa de testes extensivos | **Clean Architecture** |
| App de estudo/aprendizado | **Clean Architecture** (como o ZapZap!) |

---

## 10. Glossario

| Termo | Definicao |
|-------|-----------|
| **Entity** | Objeto de dominio puro, sem logica de serialization |
| **Model** | Objeto de dados com fromMap/toMap, extends Entity |
| **Use Case** | Uma unica operacao de negocio (ex: SendMessage) |
| **Repository (abstract)** | Interface que define as operacoes de dados (Domain) |
| **Repository (impl)** | Implementacao concreta que coordena data sources (Data) |
| **Data Source** | Acesso direto a uma fonte de dados (Firebase, Hive, Mock) |
| **Notifier** | StateNotifier do Riverpod — gerencia estado da UI |
| **Provider** | Riverpod Provider — injecao de dependencia declarativa |
| **Failure** | Classe que representa um erro de negocio (retornada via Either.Left) |
| **Either** | Tipo funcional: `Left(Failure)` para erro, `Right(T)` para sucesso |
| **Dependency Rule** | Dependencias so apontam para dentro (Presentation → Domain ← Data) |
