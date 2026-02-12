# ZapZap - Documentacao de Arquitetura

> **Branch:** `clean-architecture` - Feature-First Clean Architecture
> **Atualizado em:** 2026-02-12

---

## Indice

1. [Visao Geral](#visao-geral)
2. [Diagrama de Camadas](#diagrama-de-camadas)
3. [Estrutura de Pastas](#estrutura-de-pastas)
4. [Fluxo de Dados](#fluxo-de-dados)
5. [Domain Layer](#domain-layer)
6. [Data Layer](#data-layer)
7. [Presentation Layer](#presentation-layer)
8. [Core Layer](#core-layer)
9. [Dependency Injection (Riverpod)](#dependency-injection-riverpod)
10. [Navegacao e Rotas](#navegacao-e-rotas)
11. [Sistema de Tema](#sistema-de-tema)
12. [Error Handling](#error-handling)
13. [Exemplo Completo: Enviar Mensagem](#exemplo-completo-enviar-mensagem)

---

## Visao Geral

O ZapZap usa **Clean Architecture** com organizacao **Feature-First**. Cada feature (chat, auth, groups, status, contacts, settings) e uma mini-aplicacao independente com 3 camadas: **Domain**, **Data** e **Presentation**.

O gerenciamento de estado e injecao de dependencia sao feitos com **flutter_riverpod**. Error handling usa **fpdart** (tipo `Either<Failure, T>`).

**Principio fundamental: Dependency Rule**
> Dependencias de codigo-fonte so apontam **para dentro**. Domain nao depende de nada. Presentation e Data dependem de Domain, nunca o contrario.

| Camada | Significado | Tecnologias | No ZapZap |
|--------|-------------|-------------|-----------|
| **Domain** | Regras de negocio puras | Dart puro + fpdart | Entities, Use Cases, Repository interfaces |
| **Data** | Acesso a dados externos | Firebase, Hive, Mock | Models (serialization), Data Sources, Repository impls |
| **Presentation** | Interface do usuario | Flutter, Riverpod | Screens, Widgets, Notifiers, Providers |
| **Core** | Compartilhado entre features | Dart + Flutter | Failures, base UseCase, theme, utils, widgets comuns |

---

## Diagrama de Camadas

```
┌─────────────────────────────────────────────────────────┐
│                  PRESENTATION                           │
│                                                         │
│   ConsumerWidget / ConsumerStatefulWidget               │
│   Usa ref.watch() para escutar estado                   │
│   Delega acoes ao Notifier via ref.read()               │
│                                                         │
│   Screens: MobileChatScreen, LoginScreen, ...           │
│   Widgets: ContactsList, ChatList, BottomChatField      │
│   Notifiers: ChatNotifier, AuthNotifier, ...            │
└────────────────┬──────────────────────┬─────────────────┘
                 │ usa (via Riverpod)   │
       ┌─────────┘                     │
       ▼                               │
┌──────────────────────────────────────┐│
│           DOMAIN (Dart puro)         ││
│                                      ││
│   ★ Nao depende de Flutter ★         ││
│   ★ Nao depende de Firebase ★        ││
│   ★ Nao depende de Riverpod ★        ││
│                                      ││
│   Entities: MessageEntity,           ││
│             ChatContactEntity, ...   ││
│                                      ││
│   Use Cases: SendMessage,            ││
│              GetMessages,            ││
│              GetContacts, ...        ││
│                                      ││
│   Repositories: ChatRepository       ││
│                 (ABSTRACT interface)  ││
└──────────────────┬───────────────────┘│
                   ▲                    │
                   │ implementa         │
       ┌───────────┘                    │
       │                                │
┌──────┴────────────────────────────────┴─────────────────┐
│                       DATA                              │
│                                                         │
│   Models: MessageModel (fromMap/toMap, extends Entity)  │
│                                                         │
│   Data Sources:                                         │
│     ChatLocalDataSource  — Mock em memoria (hoje)       │
│     ChatRemoteDataSource — Firebase (futuro)            │
│                                                         │
│   Repository Impls:                                     │
│     ChatRepositoryImpl — implementa interface do Domain │
│     Coordena data sources, retorna Either<Failure, T>   │
└─────────────────────────────────────────────────────────┘
```

---

## Estrutura de Pastas

```
lib/
├── main.dart                                    # ProviderScope + ConsumerWidget
├── router.dart                                  # Rotas nomeadas centralizadas
├── firebase_options.dart
│
├── core/                                        # Compartilhado entre features
│   ├── error/
│   │   ├── failures.dart                        #   ServerFailure, CacheFailure
│   │   └── exceptions.dart                      #   ServerException, CacheException
│   ├── usecases/
│   │   └── usecase.dart                         #   UseCase<Type, Params> abstrato
│   ├── providers/
│   │   └── core_providers.dart                  #   Firebase, SharedPrefs providers
│   ├── theme/
│   │   ├── app_theme_model.dart                 #   Modelo de tema com presets
│   │   └── theme_provider.dart                  #   Riverpod provider para tema
│   ├── utils/
│   │   ├── colors.dart                          #   Paleta de cores
│   │   ├── utils.dart                           #   Funcoes utilitarias
│   │   ├── mock_profile_pics.dart               #   URLs de fotos mock
│   │   └── message_reply.dart                   #   Model de reply
│   ├── enums/
│   │   └── message_enum.dart                    #   text, image, video, audio, gif
│   └── widgets/
│       ├── custom_button.dart                   #   Botao padrao
│       ├── error.dart                           #   Tela de erro
│       ├── loader.dart                          #   Indicador de loading
│       └── profile_avatar.dart                  #   Avatar com foto ou letra
│
├── features/
│   ├── auth/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user_entity.dart             #   Dart puro
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart         #   Abstract interface
│   │   │   └── usecases/
│   │   │       ├── sign_in_with_phone.dart
│   │   │       ├── verify_otp.dart
│   │   │       └── save_user_data.dart
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── user_model.dart              #   fromMap/toMap, extends entity
│   │   │   ├── datasources/
│   │   │   │   ├── auth_remote_data_source.dart #   Firebase Auth (stub)
│   │   │   │   └── auth_local_data_source.dart  #   Mock
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart    #   Implements abstract
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── auth_providers.dart          #   DI wiring
│   │       ├── notifiers/
│   │       │   └── auth_notifier.dart           #   StateNotifier
│   │       └── screens/
│   │           ├── landing_screen.dart
│   │           ├── login_screen.dart
│   │           ├── otp_screen.dart
│   │           └── user_information_screen.dart
│   │
│   ├── chat/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── message_entity.dart
│   │   │   │   └── chat_contact_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── chat_repository.dart         #   Abstract interface
│   │   │   └── usecases/
│   │   │       ├── get_contacts.dart
│   │   │       ├── get_messages.dart
│   │   │       ├── send_message.dart
│   │   │       └── mark_messages_seen.dart
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── message_model.dart
│   │   │   │   └── chat_contact_model.dart
│   │   │   ├── datasources/
│   │   │   │   ├── chat_local_data_source.dart  #   Mock data (hoje)
│   │   │   │   └── chat_remote_data_source.dart #   Firebase (futuro)
│   │   │   └── repositories/
│   │   │       └── chat_repository_impl.dart
│   │   └── presentation/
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
│   │           ├── bottom_chat_field.dart
│   │           ├── message_reply_preview.dart
│   │           ├── my_message_card.dart
│   │           ├── sender_message_card.dart
│   │           ├── display_text_image_gif.dart
│   │           └── video_player_item.dart
│   │
│   ├── groups/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── group_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── group_repository.dart        #   Abstract interface
│   │   │   └── usecases/
│   │   │       ├── get_groups.dart
│   │   │       ├── create_group.dart
│   │   │       └── send_group_message.dart
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── group_model.dart
│   │   │   ├── datasources/
│   │   │   │   ├── group_local_data_source.dart
│   │   │   │   └── group_remote_data_source.dart
│   │   │   └── repositories/
│   │   │       └── group_repository_impl.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── group_providers.dart
│   │       ├── notifiers/
│   │       │   └── groups_notifier.dart
│   │       ├── screens/
│   │       │   └── create_group_screen.dart
│   │       └── widgets/
│   │           ├── groups_list.dart
│   │           └── select_contacts_group.dart
│   │
│   ├── contacts/
│   │   ├── domain/
│   │   │   ├── repositories/
│   │   │   │   └── contact_repository.dart      #   Abstract interface
│   │   │   └── usecases/
│   │   │       └── get_contacts.dart
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── contact_local_data_source.dart
│   │   │   └── repositories/
│   │   │       └── contact_repository_impl.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── contact_providers.dart
│   │       ├── notifiers/
│   │       │   └── contacts_notifier.dart
│   │       └── screens/
│   │           └── select_contacts_screen.dart
│   │
│   ├── status/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── status_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── status_repository.dart       #   Abstract interface
│   │   │   └── usecases/
│   │   │       └── get_status_contacts.dart
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── status_model.dart
│   │   │   ├── datasources/
│   │   │   │   ├── status_local_data_source.dart
│   │   │   │   └── status_remote_data_source.dart
│   │   │   └── repositories/
│   │   │       └── status_repository_impl.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── status_providers.dart
│   │       ├── notifiers/
│   │       │   └── status_notifier.dart
│   │       └── screens/
│   │           ├── status_contacts_screen.dart
│   │           └── status_screen.dart
│   │
│   └── settings/
│       └── presentation/
│           ├── providers/
│           │   └── settings_providers.dart
│           ├── screens/
│           │   └── design_settings_screen.dart
│           └── widgets/
│               ├── color_picker_tile.dart
│               └── font_picker_tile.dart
```

---

## Fluxo de Dados

### Leitura (buscar dados para exibir)

```
Screen                   Notifier              UseCase             Repository(impl)      DataSource
  │                         │                     │                     │                    │
  │  ref.watch(notifier)    │                     │                     │                    │
  │ ───────────────────────►│                     │                     │                    │
  │                         │  useCase(params)    │                     │                    │
  │                         │ ───────────────────►│                     │                    │
  │                         │                     │  repo.getData()     │                    │
  │                         │                     │ ───────────────────►│                    │
  │                         │                     │                     │  source.fetch()    │
  │                         │                     │                     │ ──────────────────►│
  │                         │                     │                     │  ◄── List<Model>   │
  │                         │                     │                     │                    │
  │                         │                     │  ◄── Either<F, T>   │                    │
  │                         │                     │                     │                    │
  │                         │  ◄── Either<F, T>   │                     │                    │
  │                         │                     │                     │                    │
  │                         │  state = AsyncValue │                     │                    │
  │  ◄── rebuild automatico │                     │                     │                    │
  │      (Riverpod)         │                     │                     │                    │
```

### Escrita (usuario dispara acao)

```
Screen                   Notifier              UseCase             Repository(impl)      DataSource
  │                         │                     │                     │                    │
  │  ref.read().action()    │                     │                     │                    │
  │ ───────────────────────►│                     │                     │                    │
  │                         │  useCase(params)    │                     │                    │
  │                         │ ───────────────────►│                     │                     │
  │                         │                     │  repo.save(entity)  │                    │
  │                         │                     │ ───────────────────►│                    │
  │                         │                     │                     │  source.save(model)│
  │                         │                     │                     │ ──────────────────►│
  │                         │                     │                     │  ◄── void          │
  │                         │                     │  ◄── Right(void)    │                    │
  │                         │  ◄── Right(void)    │                     │                    │
  │                         │                     │                     │                    │
  │                         │  recarrega dados... │                     │                    │
  │                         │  state = AsyncValue │                     │                    │
  │  ◄── rebuild automatico │                     │                     │                    │
```

---

## Domain Layer

A camada mais interna. **Dart puro** — zero dependencias externas.

### Entities

Objetos de dominio imutaveis. Representam conceitos do negocio sem logica de serialization.

```dart
// lib/features/chat/domain/entities/message_entity.dart
class MessageEntity {
  final String messageId;
  final String senderId;
  final String receiverId;
  final String text;
  final MessageEnum type;
  final DateTime timeSent;
  final bool isSeen;
  final String repliedMessage;
  final String repliedTo;
  final MessageEnum repliedMessageType;

  const MessageEntity({
    required this.messageId,
    required this.senderId,
    required this.receiverId,
    required this.text,
    required this.type,
    required this.timeSent,
    required this.isSeen,
    required this.repliedMessage,
    required this.repliedTo,
    required this.repliedMessageType,
  });
}
```

### Lista de Entities

| Entity | Campos principais | Feature |
|--------|-------------------|---------|
| `MessageEntity` | senderId, text, type, isSeen, repliedMessage | chat |
| `ChatContactEntity` | name, profilePic, lastMessage, timeSent | chat |
| `UserEntity` | name, uid, profilePic, isOnline, phoneNumber | auth |
| `GroupEntity` | name, groupId, membersUid[], groupPic, lastMessage | groups |
| `StatusEntity` | username, photoUrl[], profilePic, createdAt | status |

### Repository Interfaces

Contratos abstratos que definem operacoes de dados. Usam `Either<Failure, T>` para error handling.

```dart
// lib/features/chat/domain/repositories/chat_repository.dart
import 'package:fpdart/fpdart.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<ChatContactEntity>>> getContacts();
  Future<Either<Failure, List<MessageEntity>>> getMessages(String contactId);
  Future<Either<Failure, void>> sendMessage(MessageEntity message);
  Future<Either<Failure, void>> markMessagesSeen(String contactId);
}
```

### Use Cases

Uma classe por operacao de negocio. Recebe o repository via construtor (injecao).

```dart
// lib/core/usecases/usecase.dart
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class NoParams {
  const NoParams();
}

// lib/features/chat/domain/usecases/send_message.dart
class SendMessage implements UseCase<void, SendMessageParams> {
  final ChatRepository repository;

  const SendMessage(this.repository);

  @override
  Future<Either<Failure, void>> call(SendMessageParams params) {
    return repository.sendMessage(params.message);
  }
}

class SendMessageParams {
  final MessageEntity message;
  const SendMessageParams({required this.message});
}
```

### Lista de Use Cases

| Use Case | Feature | Retorno |
|----------|---------|---------|
| `GetContacts` | chat | `Either<Failure, List<ChatContactEntity>>` |
| `GetMessages` | chat | `Either<Failure, List<MessageEntity>>` |
| `SendMessage` | chat | `Either<Failure, void>` |
| `MarkMessagesSeen` | chat | `Either<Failure, void>` |
| `SignInWithPhone` | auth | `Either<Failure, void>` |
| `VerifyOtp` | auth | `Either<Failure, UserEntity>` |
| `SaveUserData` | auth | `Either<Failure, void>` |
| `GetGroups` | groups | `Either<Failure, List<GroupEntity>>` |
| `CreateGroup` | groups | `Either<Failure, void>` |
| `SendGroupMessage` | groups | `Either<Failure, void>` |
| `GetStatusContacts` | status | `Either<Failure, List<StatusEntity>>` |
| `GetSelectContacts` | contacts | `Either<Failure, List<UserEntity>>` |

---

## Data Layer

Implementacao concreta de acesso a dados. Depende da Domain layer.

### Models

Estendem as Entities adicionando serialization (fromMap/toMap).

```dart
// lib/features/chat/data/models/message_model.dart
class MessageModel extends MessageEntity {
  const MessageModel({
    required super.messageId,
    required super.senderId,
    required super.receiverId,
    required super.text,
    required super.type,
    required super.timeSent,
    required super.isSeen,
    required super.repliedMessage,
    required super.repliedTo,
    required super.repliedMessageType,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      messageId: map['messageId'] ?? '',
      senderId: map['senderId'] ?? '',
      // ...
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'messageId': messageId,
      'senderId': senderId,
      // ...
    };
  }

  factory MessageModel.fromEntity(MessageEntity entity) {
    return MessageModel(
      messageId: entity.messageId,
      senderId: entity.senderId,
      // ...
    );
  }
}
```

### Data Sources

Acesso direto a uma fonte de dados especifica. Abstraidos por interface.

```dart
// lib/features/chat/data/datasources/chat_local_data_source.dart
abstract class ChatLocalDataSource {
  Future<List<MessageModel>> getMessages(String contactId);
  Future<void> sendMessage(MessageModel message);
  Future<List<ChatContactModel>> getContacts();
  Future<void> markMessagesSeen(String contactId);
}

class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  // Dados mock em memoria (sera substituido por Hive/Firebase depois)
  final List<ChatContactModel> _contacts = [...];
  final Map<String, List<MessageModel>> _messages = {...};

  @override
  Future<List<MessageModel>> getMessages(String contactId) async {
    return List.unmodifiable(_messages[contactId] ?? []);
  }
  // ...
}
```

### Repository Implementations

Implementam a interface do Domain. Coordenam data sources e retornam `Either<Failure, T>`.

```dart
// lib/features/chat/data/repositories/chat_repository_impl.dart
class ChatRepositoryImpl implements ChatRepository {
  final ChatLocalDataSource localDataSource;

  ChatRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages(String contactId) async {
    try {
      final messages = await localDataSource.getMessages(contactId);
      return Right(messages);  // MessageModel IS-A MessageEntity
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> sendMessage(MessageEntity message) async {
    try {
      final model = MessageModel.fromEntity(message);
      await localDataSource.sendMessage(model);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}
```

**Quando Firebase for reativado**, basta:
1. Implementar `ChatRemoteDataSource` com chamadas reais
2. Atualizar `ChatRepositoryImpl` para usar remote + local
3. Nenhuma mudanca no Domain nem Presentation!

---

## Presentation Layer

Camada de UI. Depende do Domain (via Riverpod providers).

### Notifiers (StateNotifier)

Substituem os Presenters do MVP. Gerenciam estado reativo.

```dart
// lib/features/chat/presentation/notifiers/chat_notifier.dart
class ChatNotifier extends StateNotifier<AsyncValue<List<MessageEntity>>> {
  final GetMessages _getMessages;
  final SendMessage _sendMessage;
  final MarkMessagesSeen _markSeen;

  ChatNotifier({
    required GetMessages getMessages,
    required SendMessage sendMessage,
    required MarkMessagesSeen markSeen,
  })  : _getMessages = getMessages,
        _sendMessage = sendMessage,
        _markSeen = markSeen,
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
    final result = await _sendMessage(SendMessageParams(message: message));
    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (_) => loadMessages(message.receiverId),
    );
  }
}
```

### Screens (ConsumerWidget)

Usam `ref.watch()` para escutar estado e `ref.read()` para disparar acoes.

```dart
// lib/features/chat/presentation/screens/mobile_chat_screen.dart
class MobileChatScreen extends ConsumerStatefulWidget {
  static const routeName = '/mobile-chat';
  final String name;
  final String uid;

  const MobileChatScreen({required this.name, required this.uid, super.key});

  @override
  ConsumerState<MobileChatScreen> createState() => _MobileChatScreenState();
}

class _MobileChatScreenState extends ConsumerState<MobileChatScreen> {
  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatNotifierProvider(widget.uid));
    final appTheme = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(widget.name)),
      body: chatState.when(
        loading: () => const Loader(),
        error: (e, _) => ErrorScreen(error: e.toString()),
        data: (messages) => Column(
          children: [
            Expanded(child: ChatList(messages: messages, appTheme: appTheme)),
            BottomChatField(
              onSend: (text) => ref.read(chatNotifierProvider(widget.uid).notifier)
                  .send(/* message entity */),
              appTheme: appTheme,
            ),
          ],
        ),
      ),
    );
  }
}
```

### Widgets (sem logica de negocio)

Widgets "burros" que recebem dados via parametro e emitem callbacks.
Identicos ao MVP — nao mudam.

```dart
class ChatList extends StatefulWidget {
  final List<MessageEntity> messages;
  final AppThemeModel appTheme;
  final ValueChanged<MessageReply>? onSwipeReply;

  const ChatList({required this.messages, required this.appTheme, this.onSwipeReply});
  // ...
}
```

---

## Core Layer

Codigo compartilhado entre todas as features.

### Error Handling

```dart
// lib/core/error/failures.dart
abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure([String message = 'Erro no servidor']) : super(message);
}

class CacheFailure extends Failure {
  const CacheFailure([String message = 'Erro no cache local']) : super(message);
}

class AuthFailure extends Failure {
  const AuthFailure([String message = 'Erro de autenticacao']) : super(message);
}

// lib/core/error/exceptions.dart
class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Erro no servidor']);
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Erro no cache']);
}
```

### Base Use Case

```dart
// lib/core/usecases/usecase.dart
import 'package:fpdart/fpdart.dart';
import 'package:zapzap/core/error/failures.dart';

abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class NoParams {
  const NoParams();
}
```

---

## Dependency Injection (Riverpod)

Riverpod serve como **state management** e **dependency injection** simultaneamente.

### Hierarquia de Providers

```dart
// lib/features/chat/presentation/providers/chat_providers.dart

// --- Data Sources ---
final chatLocalDataSourceProvider = Provider<ChatLocalDataSource>((ref) {
  return ChatLocalDataSourceImpl();
});

// --- Repository (tipo e a interface abstrata!) ---
final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(
    localDataSource: ref.watch(chatLocalDataSourceProvider),
  );
});

// --- Use Cases ---
final getContactsUseCaseProvider = Provider<GetContacts>((ref) {
  return GetContacts(ref.watch(chatRepositoryProvider));
});

final getMessagesUseCaseProvider = Provider<GetMessages>((ref) {
  return GetMessages(ref.watch(chatRepositoryProvider));
});

final sendMessageUseCaseProvider = Provider<SendMessage>((ref) {
  return SendMessage(ref.watch(chatRepositoryProvider));
});

// --- Notifiers ---
final contactsNotifierProvider = StateNotifierProvider<ContactsNotifier,
    AsyncValue<List<ChatContactEntity>>>((ref) {
  return ContactsNotifier(
    getContacts: ref.watch(getContactsUseCaseProvider),
  )..loadContacts();
});

final chatNotifierProvider = StateNotifierProvider
    .family<ChatNotifier, AsyncValue<List<MessageEntity>>, String>(
  (ref, contactId) {
    return ChatNotifier(
      getMessages: ref.watch(getMessagesUseCaseProvider),
      sendMessage: ref.watch(sendMessageUseCaseProvider),
      markSeen: ref.watch(markMessagesSeenUseCaseProvider),
    )..loadMessages(contactId);
  },
);
```

### Core Providers

```dart
// lib/core/providers/core_providers.dart
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Override no ProviderScope do main.dart');
});

final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});
```

### Main.dart

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPrefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPrefs),
      ],
      child: const ZapZapApp(),
    ),
  );
}

class ZapZapApp extends ConsumerWidget {
  const ZapZapApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTheme = ref.watch(themeProvider);

    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: appTheme.backgroundColor,
        appBarTheme: AppBarTheme(backgroundColor: appTheme.appBarColor),
        // ...
      ),
      onGenerateRoute: generateRoute,
      home: const MobileLayoutScreen(),
    );
  }
}
```

---

## Navegacao e Rotas

Mesma estrutura do MVP — rotas nomeadas centralizadas em `router.dart`.
Apenas os imports mudam para apontar para os novos caminhos das features.

```dart
Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case MobileChatScreen.routeName:
      final args = settings.arguments as Map<String, dynamic>;
      return MaterialPageRoute(
        builder: (_) => MobileChatScreen(name: args['name'], uid: args['uid']),
      );
    // ...
  }
}
```

### Rotas disponiveis

| Rota | Tela | Feature |
|------|------|---------|
| `/` | MobileLayoutScreen | chat |
| `/mobile-chat` | MobileChatScreen | chat |
| `/select-contact` | SelectContactsScreen | contacts |
| `/create-group` | CreateGroupScreen | groups |
| `/status` | StatusScreen | status |
| `/design-settings` | DesignSettingsScreen | settings |
| `/login` | LoginScreen | auth |
| `/otp` | OTPScreen | auth |
| `/user-info` | UserInformationScreen | auth |

---

## Sistema de Tema

O tema e gerenciado por um **Riverpod Provider** em `core/theme/`.

```dart
// lib/core/theme/theme_provider.dart
final themeProvider = StateNotifierProvider<ThemeNotifier, AppThemeModel>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return ThemeNotifier(prefs);
});

class ThemeNotifier extends StateNotifier<AppThemeModel> {
  final SharedPreferences _prefs;
  static const _key = 'app_theme';

  ThemeNotifier(this._prefs) : super(const AppThemeModel()) {
    _loadTheme();
  }

  void setPrimaryColor(Color color) {
    state = state.copyWith(primaryColor: color);
    _saveTheme();
  }

  void applyPreset(AppThemeModel preset) {
    state = preset;
    _saveTheme();
  }

  void resetToDefault() {
    state = const AppThemeModel();
    _saveTheme();
  }

  void _loadTheme() { /* carrega do SharedPreferences */ }
  void _saveTheme() { /* persiste no SharedPreferences */ }
}
```

### Fluxo do tema

```
Usuario muda cor na DesignSettingsScreen
  └── ref.read(themeProvider.notifier).setPrimaryColor(cor)
        ├── state = state.copyWith(primaryColor: cor)
        │     └── Riverpod notifica todos os ConsumerWidgets
        │           ├── ZapZapApp rebuida MaterialApp (tema global)
        │           └── DesignSettingsScreen rebuida preview
        └── _saveTheme() → persiste no SharedPreferences

App reinicia
  └── ThemeNotifier construtor
        └── _loadTheme() → carrega do SharedPreferences
              └── state = AppThemeModel.fromMap(json)
                    └── Riverpod notifica → UI usa tema salvo
```

---

## Error Handling

O padrao de error handling segue a regra:
- **Data Sources** lancam `Exception`
- **Repository Impls** capturam e retornam `Either<Failure, T>`
- **Notifiers** fazem `fold()` no Either para atualizar o estado
- **Screens** exibem loading/error/data via `AsyncValue.when()`

```
DataSource: throw CacheException('nao encontrado')
     │
     ▼
RepositoryImpl: catch CacheException → return Left(CacheFailure())
     │
     ▼
UseCase: repassa Either (transparente)
     │
     ▼
Notifier: result.fold(
            (failure) => state = AsyncValue.error(failure),
            (data) => state = AsyncValue.data(data),
          )
     │
     ▼
Screen: chatState.when(
          loading: () => Loader(),
          error: (e, _) => ErrorScreen(error: e.toString()),
          data: (messages) => ChatList(messages: messages),
        )
```

---

## Exemplo Completo: Enviar Mensagem

```
1. Usuario digita no BottomChatField (widget burro)
   └── TextField com setState() local

2. Usuario aperta botao Enviar
   └── BottomChatField chama widget.onSend(text) — callback pro pai

3. MobileChatScreen recebe o callback:
   └── ref.read(chatNotifierProvider(uid).notifier).send(
         MessageEntity(text: text, senderId: currentUserId, ...)
       )

4. ChatNotifier.send() executa:

   a) Chama Use Case:
      final result = await _sendMessage(SendMessageParams(message: message))

5. SendMessage UseCase executa:
      return repository.sendMessage(message)

6. ChatRepositoryImpl.sendMessage() executa:
      final model = MessageModel.fromEntity(message)
      await localDataSource.sendMessage(model)
      return Right(null)

7. De volta no ChatNotifier:
      result.fold(
        (failure) => state = AsyncValue.error(failure),
        (_) => loadMessages(contactId),  // recarrega lista
      )

8. loadMessages() busca novamente:
      final result = await _getMessages(params)
      state = AsyncValue.data(messages)

9. Riverpod notifica o ConsumerWidget:
      MobileChatScreen rebuida automaticamente
      └── chatState.when(data: (messages) => ChatList(messages: messages))
      └── Nova mensagem aparece na lista
```

---

## Referencias

- [Clean Architecture - Uncle Bob (2012)](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Clean Architecture with Riverpod](https://codewithandrea.com/articles/flutter-app-architecture-riverpod-introduction/)
- [fpdart - Functional Programming for Dart](https://pub.dev/packages/fpdart)
- [flutter_riverpod](https://pub.dev/packages/flutter_riverpod)
- [Projeto de referencia original](https://github.com/Kakomo/flutter-whatsapp-clone)
