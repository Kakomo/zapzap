# ZapZap - Documentacao de Arquitetura

> **Branch:** `main` - Feature-First MVVM com Riverpod
> **Atualizado em:** 2026-02-12

---

## Indice

1. [Visao Geral](#visao-geral)
2. [Diagrama de Camadas](#diagrama-de-camadas)
3. [Estrutura de Pastas](#estrutura-de-pastas)
4. [Fluxo de Dados](#fluxo-de-dados)
5. [Camada de Dados (Model)](#camada-de-dados-model)
6. [Camada de Acesso a Dados (Repository)](#camada-de-acesso-a-dados-repository)
7. [Camada de Logica (ViewModel / Controller)](#camada-de-logica-viewmodel--controller)
8. [Camada de UI (View)](#camada-de-ui-view)
9. [Injecao de Dependencia](#injecao-de-dependencia)
10. [Navegacao e Rotas](#navegacao-e-rotas)
11. [Sistema de Tema](#sistema-de-tema)
12. [Tipos de Provider Usados](#tipos-de-provider-usados)
13. [Exemplo Completo: Enviar Mensagem](#exemplo-completo-enviar-mensagem)
14. [Vantagens e Desvantagens](#vantagens-e-desvantagens)
15. [Branches de Arquitetura](#branches-de-arquitetura)

---

## Visao Geral

O ZapZap usa a arquitetura **Feature-First MVVM (Model-View-ViewModel)** com **flutter_riverpod** como gerenciador de estado e injecao de dependencia.

**O que significa cada parte:**

| Sigla | Significado | No ZapZap |
|-------|-------------|-----------|
| **Model** | Objetos de dominio e dados | `Message`, `ChatContact`, `Group`, `Status`, `AppThemeModel` |
| **View** | Interface do usuario | Screens e Widgets (`ChatList`, `ContactsList`, `MobileChatScreen`) |
| **ViewModel** | Logica de negocio e estado | StateNotifier classes (`ContactsNotifier`, `MessagesNotifier`, `ThemeController`) |

**O que significa "Feature-First":**
Cada funcionalidade do app (chat, grupo, status, tema, auth) vive em sua propria pasta com suas proprias camadas (controller, repository, screens, widgets). Isso isola as features e facilita manutencao.

---

## Diagrama de Camadas

```
┌─────────────────────────────────────────────────────────┐
│                     VIEW (UI)                           │
│                                                         │
│   ConsumerWidget / ConsumerStatefulWidget               │
│   ref.watch(provider) → reage a mudancas               │
│   ref.read(provider.notifier) → dispara acoes          │
│                                                         │
│   Exemplos: ChatList, ContactsList, MobileChatScreen    │
└───────────────────────┬─────────────────────────────────┘
                        │ observa / chama
┌───────────────────────▼─────────────────────────────────┐
│                  VIEWMODEL (Controller)                  │
│                                                         │
│   StateNotifier<T> → guarda e gerencia o estado         │
│   Exposto via StateNotifierProvider                     │
│   Chama metodos do Repository                           │
│   Atualiza state apos operacoes                         │
│                                                         │
│   Exemplos: ContactsNotifier, MessagesNotifier,         │
│             ThemeController, GroupsNotifier              │
└───────────────────────┬─────────────────────────────────┘
                        │ usa
┌───────────────────────▼─────────────────────────────────┐
│                  REPOSITORY (Data Access)                │
│                                                         │
│   Classe pura que abstrai a fonte de dados              │
│   Exposta via Provider (singleton)                      │
│   Hoje: dados mock em memoria                           │
│   Amanha: Firebase Firestore / Storage                  │
│                                                         │
│   Exemplos: ChatRepository, GroupRepository,            │
│             StatusRepository, SelectContactRepository   │
└───────────────────────┬─────────────────────────────────┘
                        │ manipula
┌───────────────────────▼─────────────────────────────────┐
│                     MODEL (Dominio)                     │
│                                                         │
│   Classes imutaveis com dados do dominio                │
│   toMap() / fromMap() para serializacao                 │
│   Sem logica de negocio                                 │
│                                                         │
│   Exemplos: Message, ChatContact, Group, Status,        │
│             UserModel, AppThemeModel                    │
└─────────────────────────────────────────────────────────┘
```

---

## Estrutura de Pastas

```
lib/
├── main.dart                          # Entry point, ProviderScope, MaterialApp
├── router.dart                        # Rotas nomeadas centralizadas
├── mobile_layout_screen.dart          # Tela principal com TabBar
│
├── common/                            # Codigo compartilhado entre features
│   ├── enums/
│   │   └── message_enum.dart          # Tipos de mensagem (text, image, video...)
│   ├── providers/
│   │   └── message_reply_provider.dart # Estado global de reply
│   ├── repositories/
│   │   └── common_firebase_storage_repository.dart
│   ├── utils/
│   │   ├── colors.dart                # Cores constantes
│   │   ├── mock_profile_pics.dart     # URLs de fotos de perfil mock
│   │   └── utils.dart                 # Utilitarios
│   └── widgets/
│       ├── custom_button.dart
│       ├── error.dart
│       ├── loader.dart
│       └── profile_avatar.dart        # Avatar com foto ou letra fallback
│
├── models/                            # Modelos de dominio (compartilhados)
│   ├── user_model.dart
│   ├── message.dart
│   ├── chat_contact.dart
│   ├── status_model.dart
│   ├── call.dart
│   └── group.dart
│
└── features/                          # FEATURE-FIRST: cada feature isolada
    ├── auth/
    │   ├── controller/auth_controller.dart
    │   ├── repository/auth_repository.dart
    │   └── screens/
    │       ├── landing_screen.dart
    │       ├── login_screen.dart
    │       ├── otp_screen.dart
    │       └── user_information_screen.dart
    │
    ├── chat/
    │   ├── controller/chat_controller.dart      # ContactsNotifier + MessagesNotifier
    │   ├── repositories/chat_repository.dart    # Mock data + CRUD
    │   ├── screens/
    │   │   └── mobile_chat_screen.dart
    │   └── widgets/
    │       ├── contacts_list.dart               # Lista de conversas
    │       ├── chat_list.dart                   # Lista de mensagens
    │       ├── bottom_chat_field.dart           # Campo de input
    │       ├── my_message_card.dart             # Balao do usuario
    │       ├── sender_message_card.dart         # Balao do contato
    │       ├── message_reply_preview.dart       # Preview de reply
    │       ├── display_text_image_gif.dart      # Renderiza tipo de midia
    │       └── video_player_item.dart           # Player de video
    │
    ├── group/
    │   ├── controller/group_controller.dart
    │   ├── repository/group_repository.dart
    │   ├── screens/
    │   │   └── create_group_screen.dart
    │   └── widgets/
    │       ├── groups_list.dart
    │       └── select_contacts_group.dart
    │
    ├── status/
    │   ├── controller/status_controller.dart
    │   ├── repository/status_repository.dart
    │   └── screens/
    │       ├── confirm_status_screen.dart
    │       ├── status_contacts_screen.dart
    │       └── status_screen.dart
    │
    ├── select_contacts/
    │   ├── controller/select_contact_controller.dart
    │   ├── repository/select_contact_repository.dart
    │   └── screens/
    │       └── select_contacts_screen.dart
    │
    └── theme/
        ├── controller/theme_controller.dart
        ├── models/app_theme_model.dart
        ├── screens/design_settings_screen.dart
        └── widgets/
            ├── color_picker_tile.dart
            └── font_picker_tile.dart
```

---

## Fluxo de Dados

### Leitura (UI pega dados)

```
Widget                     Provider                    StateNotifier               Repository
  │                          │                            │                          │
  │  ref.watch(provider)     │                            │                          │
  │ ───────────────────────► │                            │                          │
  │                          │  cria Notifier(repo)       │                          │
  │                          │ ──────────────────────────► │                          │
  │                          │                            │  super(repo.getData())   │
  │                          │                            │ ────────────────────────► │
  │                          │                            │  ◄──── List<T>           │
  │  ◄─── List<T> (state)   │                            │                          │
  │                          │                            │                          │
```

### Escrita (UI envia dados)

```
Widget                     Notifier                    Repository
  │                          │                            │
  │  ref.read(notifier)      │                            │
  │  .sendMessage(...)       │                            │
  │ ────────────────────────►│                            │
  │                          │  _repo.sendMessage(...)    │
  │                          │ ──────────────────────────►│
  │                          │                            │ (salva no mock/firebase)
  │                          │  state = _repo.getData()   │
  │                          │ ──────────────────────────►│
  │                          │  ◄──── novo List<T>        │
  │                          │                            │
  │  ◄─── rebuild (watch)   │                            │
  │                          │                            │
```

---

## Camada de Dados (Model)

Models sao classes imutaveis que representam os objetos do dominio.
Nao tem logica de negocio, apenas dados.

### Exemplo: Message

```dart
class Message {
  final String senderId;
  final String receiverId;
  final String text;
  final MessageEnum type;          // text, image, audio, video, gif
  final DateTime timeSent;
  final String messageId;
  final bool isSeen;               // read receipt
  final String repliedMessage;     // texto da msg respondida
  final String repliedTo;          // quem escreveu a msg respondida
  final MessageEnum repliedMessageType;

  // Construtor, toMap(), fromMap()
}
```

### Exemplo: ChatContact

```dart
class ChatContact {
  final String name;
  final String profilePic;        // URL da foto
  final String contactId;
  final DateTime timeSent;
  final String lastMessage;
}
```

### Lista completa de Models

| Model | Campos principais | Uso |
|-------|-------------------|-----|
| `Message` | senderId, text, type, isSeen | Mensagens individuais e de grupo |
| `ChatContact` | name, profilePic, lastMessage | Item na lista de conversas |
| `Group` | name, groupId, membersUid[], groupPic | Chat em grupo |
| `Status` | username, photoUrl[], profilePic, createdAt | Stories 24h |
| `UserModel` | name, uid, profilePic, isOnline | Perfil do usuario |
| `AppThemeModel` | primaryColor, fontFamily, fontSize | Configuracao de tema |

---

## Camada de Acesso a Dados (Repository)

Repositories abstraem a fonte de dados. Hoje usam dados mock em memoria,
mas podem ser trocados por Firebase sem mudar nada na UI.

### Exemplo: ChatRepository

```dart
final chatRepositoryProvider = Provider((ref) => ChatRepository());

class ChatRepository {
  final List<ChatContact> _contacts;          // dados em memoria
  final Map<String, List<Message>> _messages;

  ChatRepository()
      : _contacts = List.from(_mockContacts),
        _messages = _buildMockMessages();

  // LEITURA - retorna copias imutaveis
  List<ChatContact> getContacts() {
    _contacts.sort((a, b) => b.timeSent.compareTo(a.timeSent));
    return List.unmodifiable(_contacts);
  }

  List<Message> getMessages(String contactId) {
    return List.unmodifiable(_messages[contactId] ?? []);
  }

  // ESCRITA - modifica dados internos
  void sendMessage({
    required String contactId,
    required String text,
    required MessageEnum type,
    // ...
  }) {
    final message = Message(...);
    _messages[contactId]!.add(message);
    // Atualiza lastMessage do contato
  }

  void markMessagesSeen(String contactId) { ... }
}
```

### Padrao importante: List.unmodifiable()

O repository retorna listas **imutaveis**. Isso evita que a UI modifique
os dados acidentalmente. Toda modificacao passa pelo repository.

---

## Camada de Logica (ViewModel / Controller)

StateNotifiers sao o "cerebro" de cada feature. Guardam o estado,
expoe metodos para a UI, e delegam operacoes para o Repository.

### Exemplo: MessagesNotifier

```dart
class MessagesNotifier extends StateNotifier<List<Message>> {
  final ChatRepository _repo;
  final String contactId;

  // Estado inicial vem do repository
  MessagesNotifier(this._repo, this.contactId)
      : super(_repo.getMessages(contactId));

  void sendMessage({
    required String contactName,
    required String text,
    required MessageEnum type,
    // ...
  }) {
    _repo.sendMessage(...);                    // 1. altera dados no repo
    state = _repo.getMessages(contactId);      // 2. atualiza estado → UI rebuida
  }

  void markSeen() {
    _repo.markMessagesSeen(contactId);
    state = _repo.getMessages(contactId);
  }
}
```

### Como os Providers expoe os Notifiers

```dart
// Provider simples (uma instancia)
final contactsProvider =
    StateNotifierProvider<ContactsNotifier, List<ChatContact>>((ref) {
  final repo = ref.watch(chatRepositoryProvider);    // injeta dependencia
  return ContactsNotifier(repo);
});

// Provider.family (uma instancia POR contactId)
final messagesProvider =
    StateNotifierProvider.family<MessagesNotifier, List<Message>, String>(
  (ref, contactId) {
    final repo = ref.watch(chatRepositoryProvider);
    return MessagesNotifier(repo, contactId);
  },
);
```

---

## Camada de UI (View)

Widgets usam `ConsumerWidget` ou `ConsumerStatefulWidget` para acessar
os providers via `ref`.

### Padroes de acesso

```dart
// LEITURA REATIVA - widget rebuida quando o estado muda
final messages = ref.watch(messagesProvider(contactId));

// LEITURA UNICA - pega o valor sem assinar mudancas
final repo = ref.read(chatRepositoryProvider);

// ACAO - chama metodo no notifier
ref.read(messagesProvider(contactId).notifier).sendMessage(...);

// ESTADO SIMPLES - leitura e escrita de StateProvider
final reply = ref.watch(messageReplyProvider);               // ler
ref.read(messageReplyProvider.notifier).state = null;        // escrever
```

### Exemplo: ContactsList Widget

```dart
class ContactsList extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contacts = ref.watch(contactsProvider);      // reativo

    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return ListTile(
          leading: ProfileAvatar(
            imageUrl: contact.profilePic,
            name: contact.name,
          ),
          title: Text(contact.name),
          subtitle: Text(contact.lastMessage),
          onTap: () => Navigator.pushNamed(
            context,
            MobileChatScreen.routeName,
            arguments: {'name': contact.name, 'uid': contact.contactId},
          ),
        );
      },
    );
  }
}
```

---

## Injecao de Dependencia

Riverpod faz DI automaticamente atraves da cadeia de providers:

```
Widget
  └── ref.watch(contactsProvider)
        └── ref.watch(chatRepositoryProvider)   ← injetado automaticamente
              └── ChatRepository()               ← singleton
```

### Cadeia de dependencias completa

```
chatRepositoryProvider (Provider)
  └── contactsProvider (StateNotifierProvider)
        └── ContactsList (ConsumerWidget)

  └── messagesProvider.family (StateNotifierProvider.family)
        └── ChatList (ConsumerStatefulWidget)
        └── BottomChatField (ConsumerStatefulWidget)

themeControllerProvider (StateNotifierProvider)
  └── main.dart (MaterialApp theme)
  └── ChatList (cores dos baloes)
  └── DesignSettingsScreen (tela de config)

messageReplyProvider (StateProvider)
  └── BottomChatField (ler/limpar reply)
  └── ChatList (setar reply no swipe)
  └── MessageReplyPreview (exibir preview)
```

---

## Navegacao e Rotas

Rotas nomeadas centralizadas em `router.dart`:

```dart
Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case MobileChatScreen.routeName:         // '/mobile-chat'
      final args = settings.arguments as Map<String, dynamic>;
      return MaterialPageRoute(
        builder: (_) => MobileChatScreen(name: args['name'], uid: args['uid']),
      );

    case StatusScreen.routeName:             // '/status'
      final status = settings.arguments as Status;
      return MaterialPageRoute(
        builder: (_) => StatusScreen(status: status),
      );
    // ...
  }
}
```

### Rotas disponiveis

| Rota | Tela | Argumentos |
|------|------|------------|
| `/` | MobileLayoutScreen | nenhum |
| `/mobile-chat` | MobileChatScreen | `{name, uid}` |
| `/select-contact` | SelectContactsScreen | nenhum |
| `/create-group` | CreateGroupScreen | nenhum |
| `/status` | StatusScreen | `Status` |
| `/design-settings` | DesignSettingsScreen | nenhum |
| `/login` | LoginScreen | nenhum |
| `/otp` | OTPScreen | `verificationId` |

---

## Sistema de Tema

O tema e customizavel pelo usuario e persiste entre sessoes.

```
Usuario muda cor
  └── ThemeController.setPrimaryColor(cor)
        ├── state = state.copyWith(primaryColor: cor)    → UI rebuida
        └── _saveTheme()                                  → salva SharedPreferences

App reinicia
  └── ThemeController() construtor
        └── _loadTheme()                                  → carrega SharedPreferences
              └── state = AppThemeModel.fromMap(json)     → UI usa tema salvo
```

### Pre-sets disponiveis

| Pre-set | Descricao |
|---------|-----------|
| WhatsApp Original | Verde escuro, fundo preto, baloes verdes |
| Dark | Tons escuros, azul accent |
| Light | Fundo claro, cores suaves |
| Custom | Usuario escolhe cada cor individualmente |

---

## Tipos de Provider Usados

| Tipo | Quando usar | Exemplo no projeto |
|------|-------------|-------------------|
| `Provider` | Singletons imutaveis (services) | `chatRepositoryProvider` |
| `StateNotifierProvider` | Estado mutavel com logica complexa | `contactsProvider`, `themeControllerProvider` |
| `StateNotifierProvider.family` | Estado mutavel parametrizado | `messagesProvider(contactId)` |
| `StateProvider` | Estado simples (toggle, valor unico) | `messageReplyProvider` |
| `FutureProvider` | Dados assincronos | `userDataAuthProvider` |

---

## Exemplo Completo: Enviar Mensagem

Passo a passo de quando o usuario digita e envia uma mensagem:

```
1. Usuario digita no TextField (BottomChatField)
   └── setState() local atualiza _showSendButton

2. Usuario aperta botao Enviar
   └── _sendTextMessage() e chamado

3. _sendTextMessage() executa:

   a) Pega contexto de reply (se houver):
      final reply = ref.read(messageReplyProvider);

   b) Chama o notifier para enviar:
      ref.read(messagesProvider(contactId).notifier).sendMessage(
        text: 'Ola!',
        type: MessageEnum.text,
      );

   c) Dentro de MessagesNotifier.sendMessage():
      _repo.sendMessage(...)           // salva no repository
      state = _repo.getMessages(id)    // atualiza estado

   d) Atualiza lista de contatos:
      ref.read(contactsProvider.notifier).refresh();

   e) Limpa campo e reply:
      _messageController.clear();
      ref.read(messageReplyProvider.notifier).state = null;

4. Widgets que fazem ref.watch() sao rebuidos automaticamente:
   - ChatList → nova mensagem aparece
   - ContactsList → lastMessage e horario atualizam
```

---

## Vantagens e Desvantagens

### Vantagens do MVVM + Riverpod

| Vantagem | Explicacao |
|----------|-----------|
| **Separacao clara** | UI nao acessa dados diretamente, sempre via Provider |
| **Testabilidade** | Cada camada pode ser testada isoladamente |
| **Reatividade** | ref.watch() rebuida a UI automaticamente |
| **DI embutida** | Riverpod faz injecao de dependencia sem setup extra |
| **Troca facil de dados** | Mudar mock → Firebase so altera o Repository |
| **Feature-First** | Cada feature e auto-contida e isolada |

### Desvantagens

| Desvantagem | Explicacao |
|-------------|-----------|
| **Boilerplate** | Cada feature precisa de Repository + Notifier + Provider |
| **Curva de aprendizado** | Riverpod tem conceitos que levam tempo para dominar |
| **Rigidez** | Adicionar uma feature simples exige criar varias classes |
| **Over-engineering** | Para apps pequenos, essa estrutura pode ser excessiva |

---

## Branches de Arquitetura

Este projeto sera refatorado em diferentes arquiteturas para comparacao:

| Branch | Arquitetura                   | Status |
|--------|-------------------------------|--------|
| `main` | MVVM (Model-View-ViewModel)   | ✅ Atual |
| `mvc` | MVC (Model-View-Controller)   | ⬜ Pendente |
| `mvp` | MVP (Model-View-Presenter)    | ⬜ Pendente |
| `clean-architecture` | Clean Architecture| ⬜ Pendente |

Cada branch mantem a mesma funcionalidade, mudando apenas a organizacao
e o padrao arquitetural. Isso permite comparar diretamente as diferencas.

---

## Referencias

- [Flutter Riverpod Docs](https://riverpod.dev/)
- [MVVM Pattern](https://en.wikipedia.org/wiki/Model%E2%80%93view%E2%80%93viewmodel)
- [Feature-First vs Layer-First](https://codewithandrea.com/articles/flutter-project-structure/)
- [Projeto de referencia original](https://github.com/Kakomo/flutter-whatsapp-clone)
