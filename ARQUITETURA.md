# ZapZap - Documentacao de Arquitetura

> **Branch:** `mvc` - Layer-First MVC com Provider/ChangeNotifier
> **Atualizado em:** 2026-02-12

---

## Indice

1. [Visao Geral](#visao-geral)
2. [Diagrama de Camadas](#diagrama-de-camadas)
3. [Estrutura de Pastas](#estrutura-de-pastas)
4. [Fluxo de Dados](#fluxo-de-dados)
5. [Camada de Dados (Model)](#camada-de-dados-model)
6. [Camada de Acesso a Dados (Repository)](#camada-de-acesso-a-dados-repository)
7. [Camada de Logica (Controller)](#camada-de-logica-controller)
8. [Camada de UI (View)](#camada-de-ui-view)
9. [Injecao de Dependencia](#injecao-de-dependencia)
10. [Navegacao e Rotas](#navegacao-e-rotas)
11. [Sistema de Tema](#sistema-de-tema)
12. [Exemplo Completo: Enviar Mensagem](#exemplo-completo-enviar-mensagem)
13. [Vantagens e Desvantagens](#vantagens-e-desvantagens)
14. [Branches de Arquitetura](#branches-de-arquitetura)

---

## Visao Geral

O ZapZap usa a arquitetura **MVC (Model-View-Controller)** com o pacote **provider** e **ChangeNotifier** como gerenciador de estado. A estrutura de pastas e **Layer-First** (organizada por camada, nao por feature).

**O que significa cada parte:**

| Sigla | Significado | No ZapZap |
|-------|-------------|-----------|
| **Model** | Objetos de dominio, dados e repositorios | `Message`, `ChatContact`, `Group`, `Status`, `AppThemeModel`, `ChatRepository` |
| **View** | Interface do usuario | Screens e Widgets (`ChatList`, `ContactsList`, `MobileChatScreen`) |
| **Controller** | Logica de negocio e gerenciamento de estado | ChangeNotifier classes (`ChatController`, `GroupController`, `ThemeController`) |

**O que significa "Layer-First":**
O codigo e organizado por camada (`models/`, `controllers/`, `views/`), nao por feature. Todas as telas ficam em `views/screens/`, todos os controllers em `controllers/`, etc.

---

## Diagrama de Camadas

```
┌─────────────────────────────────────────────────────────┐
│                     VIEW (UI)                           │
│                                                         │
│   StatelessWidget / StatefulWidget                      │
│   context.watch<Controller>() → reage a mudancas        │
│   context.read<Controller>() → dispara acoes            │
│                                                         │
│   Exemplos: ChatList, ContactsList, MobileChatScreen    │
└───────────────────────┬─────────────────────────────────┘
                        │ observa / chama
┌───────────────────────▼─────────────────────────────────┐
│                  CONTROLLER                              │
│                                                         │
│   ChangeNotifier → guarda e gerencia o estado           │
│   Exposto via ChangeNotifierProvider (MultiProvider)     │
│   Chama metodos do Repository                           │
│   Chama notifyListeners() apos operacoes                │
│                                                         │
│   Exemplos: ChatController, GroupController,             │
│             ThemeController, StatusController            │
└───────────────────────┬─────────────────────────────────┘
                        │ usa
┌───────────────────────▼─────────────────────────────────┐
│                  REPOSITORY (Data Access)                │
│                                                         │
│   Classe pura que abstrai a fonte de dados              │
│   Instanciada diretamente pelo Controller               │
│   Hoje: dados mock em memoria                           │
│   Amanha: Firebase Firestore / Storage                  │
│                                                         │
│   Exemplos: ChatRepository, GroupRepository,            │
│             StatusRepository, ContactRepository         │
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
├── main.dart                              # Entry point, MultiProvider, MaterialApp
├── router.dart                            # Rotas nomeadas centralizadas
│
├── controllers/                           # C — Logica de negocio (ChangeNotifier)
│   ├── chat_controller.dart               #   Contatos, mensagens, reply
│   ├── group_controller.dart              #   Grupos
│   ├── status_controller.dart             #   Status/Stories
│   ├── contact_controller.dart            #   Busca de contatos
│   ├── theme_controller.dart              #   Tema customizavel
│   └── auth_controller.dart               #   Autenticacao
│
├── models/                                # M — Dados e acesso a dados
│   ├── user_model.dart
│   ├── message.dart
│   ├── chat_contact.dart
│   ├── status_model.dart
│   ├── group.dart
│   ├── app_theme_model.dart               #   Modelo de tema com presets
│   └── repositories/                      #   Acesso a dados (mock/Firebase)
│       ├── chat_repository.dart
│       ├── group_repository.dart
│       ├── status_repository.dart
│       ├── contact_repository.dart
│       ├── auth_repository.dart
│       └── firebase_storage_repository.dart
│
├── views/                                 # V — Tudo que e UI
│   ├── screens/
│   │   ├── mobile_layout_screen.dart      #   Tela principal com TabBar
│   │   ├── mobile_chat_screen.dart        #   Tela de conversa
│   │   ├── select_contacts_screen.dart    #   Selecionar contato
│   │   ├── create_group_screen.dart       #   Criar grupo
│   │   ├── status_contacts_screen.dart    #   Lista de status
│   │   ├── status_screen.dart             #   Visualizar status
│   │   ├── design_settings_screen.dart    #   Config de tema
│   │   ├── landing_screen.dart            #   Tela inicial
│   │   ├── login_screen.dart              #   Login por telefone
│   │   ├── otp_screen.dart                #   Verificacao OTP
│   │   └── user_information_screen.dart   #   Dados do usuario
│   └── widgets/
│       ├── contacts_list.dart             #   Lista de conversas
│       ├── chat_list.dart                 #   Lista de mensagens
│       ├── bottom_chat_field.dart         #   Campo de input + enviar
│       ├── my_message_card.dart           #   Balao do usuario
│       ├── sender_message_card.dart       #   Balao do contato
│       ├── message_reply_preview.dart     #   Preview de reply
│       ├── display_text_image_gif.dart    #   Renderiza tipo de midia
│       ├── video_player_item.dart         #   Player de video
│       ├── groups_list.dart               #   Lista de grupos
│       ├── select_contacts_group.dart     #   Selecao de membros
│       ├── color_picker_tile.dart         #   Seletor de cor
│       ├── font_picker_tile.dart          #   Seletor de fonte
│       ├── profile_avatar.dart            #   Avatar com foto ou letra
│       ├── custom_button.dart             #   Botao padrao
│       ├── error.dart                     #   Tela de erro
│       └── loader.dart                    #   Indicador de loading
│
└── utils/                                 # Helpers e constantes
    ├── colors.dart                        #   Cores constantes
    ├── mock_profile_pics.dart             #   URLs de fotos mock
    ├── utils.dart                         #   Utilitarios
    └── enums/
        └── message_enum.dart              #   Tipos de mensagem
```

---

## Fluxo de Dados

### Leitura (UI pega dados)

```
Widget                     Provider/Context              Controller              Repository
  │                            │                            │                      │
  │  context.watch<Ctrl>()     │                            │                      │
  │ ──────────────────────────►│                            │                      │
  │                            │  acessa getter              │                      │
  │                            │ ──────────────────────────►│                      │
  │                            │                            │  _repo.getData()     │
  │                            │                            │ ────────────────────►│
  │                            │                            │  ◄──── List<T>       │
  │  ◄─── List<T> (getter)    │                            │                      │
  │                            │                            │                      │
```

### Escrita (UI envia dados)

```
Widget                     Controller                   Repository
  │                          │                            │
  │  context.read<Ctrl>()    │                            │
  │  .sendMessage(...)       │                            │
  │ ────────────────────────►│                            │
  │                          │  _repo.sendMessage(...)    │
  │                          │ ──────────────────────────►│
  │                          │                            │ (salva no mock/firebase)
  │                          │  notifyListeners()         │
  │                          │ ◄────                      │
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

## Camada de Logica (Controller)

Controllers estendem `ChangeNotifier` e sao o "cerebro" de cada funcionalidade.
Guardam o estado, expoem metodos para a UI, e delegam operacoes para o Repository.

### Exemplo: ChatController

```dart
class ChatController extends ChangeNotifier {
  final ChatRepository _repo = ChatRepository();

  // Reply state (estado de resposta)
  MessageReply? _currentReply;
  MessageReply? get currentReply => _currentReply;

  String get currentUserId => _repo.currentUserId;
  List<ChatContact> get contacts => _repo.getContacts();

  List<Message> getMessages(String contactId) =>
      _repo.getMessages(contactId);

  void sendMessage({
    required String contactId,
    required String contactName,
    required String text,
    required MessageEnum type,
  }) {
    _repo.sendMessage(
      contactId: contactId,
      contactName: contactName,
      text: text,
      type: type,
      repliedMessage: _currentReply?.message ?? '',
      repliedTo: _currentReply == null
          ? ''
          : _currentReply!.isMe ? 'Eu' : contactName,
      repliedMessageType: _currentReply?.messageEnum ?? MessageEnum.text,
    );
    _currentReply = null;
    notifyListeners();  // Avisa todas as Views que o estado mudou
  }

  void setReply(MessageReply? reply) {
    _currentReply = reply;
    notifyListeners();
  }

  void clearReply() {
    _currentReply = null;
    notifyListeners();
  }

  void markSeen(String contactId) {
    _repo.markMessagesSeen(contactId);
    notifyListeners();
  }
}
```

### Como os Controllers sao registrados

No `main.dart`, todos os Controllers sao registrados via `MultiProvider`:

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => ChatController()),
    ChangeNotifierProvider(create: (_) => GroupController()),
    ChangeNotifierProvider(create: (_) => StatusController()),
    ChangeNotifierProvider(create: (_) => ContactController()),
    ChangeNotifierProvider(create: (_) => ThemeController()),
  ],
  child: const ZapZapApp(),
);
```

---

## Camada de UI (View)

Widgets usam `StatelessWidget` ou `StatefulWidget` e acessam os Controllers
via `context.watch<T>()` (reativo) e `context.read<T>()` (acao unica).

### Padroes de acesso

```dart
// LEITURA REATIVA - widget rebuida quando o Controller chama notifyListeners()
final contacts = context.watch<ChatController>().contacts;

// ACAO - chama metodo no Controller (sem assinar mudancas)
context.read<ChatController>().sendMessage(
  contactId: uid,
  text: 'Ola!',
  type: MessageEnum.text,
);

// TEMA - qualquer widget pode acessar o tema
final appTheme = context.watch<ThemeController>().theme;
```

### Exemplo: ContactsList Widget

```dart
class ContactsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chatCtrl = context.watch<ChatController>();
    final contacts = chatCtrl.contacts;
    final appTheme = context.watch<ThemeController>().theme;

    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return InkWell(
          onTap: () => Navigator.pushNamed(
            context,
            MobileChatScreen.routeName,
            arguments: {'name': contact.name, 'uid': contact.contactId},
          ),
          child: ListTile(
            leading: ProfileAvatar(
              imageUrl: contact.profilePic,
              name: contact.name,
            ),
            title: Text(contact.name),
            subtitle: Text(contact.lastMessage),
            trailing: Text(DateFormat.Hm().format(contact.timeSent)),
          ),
        );
      },
    );
  }
}
```

---

## Injecao de Dependencia

O pacote `provider` faz DI automaticamente atraves do `MultiProvider` no `main.dart`.
Qualquer widget na arvore pode acessar qualquer Controller.

### Cadeia de dependencias completa

```
main.dart (MultiProvider)
  ├── ChatController → ChatRepository
  │     ├── ContactsList (context.watch)
  │     ├── ChatList (context.watch)
  │     ├── BottomChatField (context.watch + context.read)
  │     └── MessageReplyPreview (context.watch)
  │
  ├── GroupController → GroupRepository
  │     ├── GroupsList (context.watch)
  │     └── CreateGroupScreen (context.read)
  │
  ├── ContactController → ContactRepository
  │     ├── SelectContactsScreen (context.watch)
  │     └── SelectContactsGroup (context.watch)
  │
  ├── StatusController → StatusRepository
  │     └── StatusContactsScreen (context.watch)
  │
  └── ThemeController → SharedPreferences
        ├── main.dart / MaterialApp (context.watch)
        ├── ChatList (context.watch, cores dos baloes)
        ├── BottomChatField (context.watch, cor da barra)
        └── DesignSettingsScreen (context.watch + context.read)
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

O tema e customizavel pelo usuario e persiste entre sessoes via SharedPreferences.

```
Usuario muda cor
  └── context.read<ThemeController>().setPrimaryColor(cor)
        ├── _theme = _theme.copyWith(primaryColor: cor)
        ├── notifyListeners()    → UI rebuida
        └── _saveTheme()         → salva SharedPreferences

App reinicia
  └── ThemeController() construtor
        └── _loadTheme()         → carrega SharedPreferences
              └── _theme = AppThemeModel.fromMap(json)
              └── notifyListeners()  → UI usa tema salvo
```

### Pre-sets disponiveis

| Pre-set | Descricao |
|---------|-----------|
| WhatsApp Original | Verde escuro, fundo preto, baloes verdes |
| Dark | Tons escuros, azul accent |
| Light | Fundo claro, cores suaves |
| Custom | Usuario escolhe cada cor individualmente |

---

## Exemplo Completo: Enviar Mensagem

Passo a passo de quando o usuario digita e envia uma mensagem:

```
1. Usuario digita no TextField (BottomChatField)
   └── setState() local atualiza _showSendButton

2. Usuario aperta botao Enviar
   └── _sendTextMessage() e chamado

3. _sendTextMessage() executa:

   a) Chama o Controller para enviar:
      context.read<ChatController>().sendMessage(
        contactId: uid,
        contactName: name,
        text: 'Ola!',
        type: MessageEnum.text,
      );

   b) Dentro de ChatController.sendMessage():
      _repo.sendMessage(...)           // salva no repository
      _currentReply = null             // limpa reply
      notifyListeners()                // avisa todas as Views

   c) Limpa o campo de texto:
      _messageController.clear();
      setState(() => _showSendButton = false);

4. Views que usam context.watch<ChatController>() sao rebuidas:
   - ChatList → nova mensagem aparece
   - ContactsList → lastMessage e horario atualizam
   - BottomChatField → reply preview some (se havia reply)
```

---

## Vantagens e Desvantagens

### Vantagens do MVC + Provider

| Vantagem | Explicacao |
|----------|-----------|
| **Simplicidade** | Padrao bem conhecido, facil de entender |
| **Pouco boilerplate** | Cada feature precisa so de Controller + Repository |
| **Provider e idiomatico** | Pacote recomendado pela comunidade Flutter |
| **Reatividade** | context.watch() rebuida a UI automaticamente |
| **Facil de debugar** | Fluxo de dados linear e previsivel |
| **Troca facil de dados** | Mudar mock → Firebase so altera o Repository |

### Desvantagens

| Desvantagem | Explicacao |
|-------------|-----------|
| **Controller pode crescer** | "Massive Controller" se nao disciplinar |
| **Acoplamento View-Controller** | View conhece o Controller diretamente |
| **Testabilidade media** | Precisa de Provider setup nos testes |
| **Estado compartilhado** | Varias Views compartilham o mesmo Controller |
| **Menos granular** | Mudanca no Controller rebuida TODAS as Views que o observam |

---

## Branches de Arquitetura

Este projeto e refatorado em diferentes arquiteturas para comparacao:

| Branch | Arquitetura | Status |
|--------|-------------|--------|
| `mvvm` | MVVM (Model-View-ViewModel) + Riverpod | Concluida |
| `mvc` | MVC (Model-View-Controller) + Provider | Atual |
| `mvp` | MVP (Model-View-Presenter) | Pendente |
| `clean-architecture` | Clean Architecture | Pendente |

Cada branch mantem a mesma funcionalidade, mudando apenas a organizacao
e o padrao arquitetural.

---

## Referencias

- [Provider Package](https://pub.dev/packages/provider)
- [MVC Pattern](https://en.wikipedia.org/wiki/Model%E2%80%93view%E2%80%93controller)
- [Arquitetura MVC em Flutter (Medium)](https://medium.com/@natanlimap/arquitetura-mvc-em-aplicativos-flutter-32917cceb3b8)
- [Projeto de referencia original](https://github.com/Kakomo/zapzap)
