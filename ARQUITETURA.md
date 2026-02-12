# ZapZap - Documentacao de Arquitetura

> **Branch:** `mvp` - Layer-First MVP (Model-View-Presenter)
> **Atualizado em:** 2026-02-12

---

## Indice

1. [Visao Geral](#visao-geral)
2. [Diagrama de Camadas](#diagrama-de-camadas)
3. [Estrutura de Pastas](#estrutura-de-pastas)
4. [Fluxo de Dados](#fluxo-de-dados)
5. [Camada de Dados (Model)](#camada-de-dados-model)
6. [Camada de Acesso a Dados (Repository)](#camada-de-acesso-a-dados-repository)
7. [Camada de Contratos (Contract)](#camada-de-contratos-contract)
8. [Camada de Logica (Presenter)](#camada-de-logica-presenter)
9. [Camada de Servicos (Service)](#camada-de-servicos-service)
10. [Camada de UI (View)](#camada-de-ui-view)
11. [Navegacao e Rotas](#navegacao-e-rotas)
12. [Sistema de Tema](#sistema-de-tema)
13. [Exemplo Completo: Enviar Mensagem](#exemplo-completo-enviar-mensagem)

---

## Visao Geral

O ZapZap usa a arquitetura **MVP (Model-View-Presenter)** com **Contracts** (interfaces abstratas) para desacoplar a View do Presenter. Nao usa nenhum pacote de gerenciamento de estado — o estado e gerenciado manualmente com `setState()` nas Views e `ValueNotifier` nos Services.

A estrutura de pastas e **Layer-First** (organizada por camada, nao por feature).

**O que significa cada parte:**

| Camada | Significado | No ZapZap |
|--------|-------------|-----------|
| **Model** | Objetos de dominio e dados | `Message`, `ChatContact`, `Group`, `Status`, `AppThemeModel` |
| **View** | Interface do usuario (implements Contract) | Screens e Widgets (`MobileChatScreen`, `ContactsList`) |
| **Presenter** | Logica de negocio, ponte entre View e dados | `MobileChatPresenter`, `ContactsListPresenter` |
| **Contract** | Interface abstrata que define comunicacao View ↔ Presenter | `MobileChatViewContract`, `ContactsListViewContract` |
| **Repository** | Acesso a dados (mock ou Firebase) | `ChatRepository`, `GroupRepository` |
| **Service** | Servicos transversais (singleton) | `ThemeService` |

---

## Diagrama de Camadas

```
┌─────────────────────────────────────────────────────────┐
│                      VIEW (UI)                           │
│                                                         │
│   StatefulWidget implements ViewContract                │
│   Chama metodos do Presenter para acoes                 │
│   Recebe dados via callbacks do Contract (setState)     │
│                                                         │
│   Exemplos: MobileChatScreen, ContactsList,             │
│             DesignSettingsScreen                        │
└────────────────┬──────────────────────┬─────────────────┘
                 │ chama metodos        ▲ callbacks via Contract
                 │                      │
┌────────────────▼──────────────────────┴─────────────────┐
│                    PRESENTER                             │
│                                                         │
│   Contem logica de negocio                              │
│   Recebe ViewContract no construtor                     │
│   Chama _view.showXxx() para atualizar a UI             │
│   Usa Repository/Service para dados                     │
│                                                         │
│   Exemplos: MobileChatPresenter, ContactsListPresenter  │
└────────────────┬────────────────────────────────────────┘
                 │ usa
       ┌─────────┴─────────┐
       ▼                   ▼
┌──────────────┐   ┌──────────────────┐
│  REPOSITORY  │   │     SERVICE      │
│              │   │                  │
│  Singleton   │   │  Singleton       │
│  Dados mock  │   │  ValueNotifier   │
│              │   │                  │
│  ChatRepo    │   │  ThemeService    │
│  GroupRepo   │   │                  │
└──────┬───────┘   └──────────────────┘
       ▼
┌─────────────────────────────────────────────────────────┐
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
├── main.dart                              # Entry point, ValueListenableBuilder + ThemeService
├── router.dart                            # Rotas nomeadas centralizadas
│
├── contracts/                             # Interfaces View ↔ Presenter
│   ├── contacts_list_contract.dart
│   ├── groups_list_contract.dart
│   ├── mobile_chat_contract.dart
│   ├── create_group_contract.dart
│   ├── select_contacts_contract.dart
│   ├── select_contacts_group_contract.dart
│   ├── status_contacts_contract.dart
│   ├── design_settings_contract.dart
│   ├── login_contract.dart
│   ├── otp_contract.dart
│   └── user_info_contract.dart
│
├── presenters/                            # P — Logica de negocio
│   ├── contacts_list_presenter.dart
│   ├── groups_list_presenter.dart
│   ├── mobile_chat_presenter.dart
│   ├── create_group_presenter.dart
│   ├── select_contacts_presenter.dart
│   ├── select_contacts_group_presenter.dart
│   ├── status_contacts_presenter.dart
│   ├── design_settings_presenter.dart
│   ├── login_presenter.dart
│   ├── otp_presenter.dart
│   └── user_info_presenter.dart
│
├── services/                              # Servicos singleton transversais
│   └── theme_service.dart                 #   ThemeService (ValueNotifier<AppThemeModel>)
│
├── models/                                # M — Dados e acesso a dados
│   ├── user_model.dart
│   ├── message.dart
│   ├── chat_contact.dart
│   ├── status_model.dart
│   ├── group.dart
│   ├── app_theme_model.dart               #   Modelo de tema com presets
│   └── repositories/                      #   Acesso a dados (mock/Firebase)
│       ├── chat_repository.dart           #     Singleton (.instance)
│       ├── group_repository.dart
│       ├── status_repository.dart
│       ├── contact_repository.dart
│       ├── auth_repository.dart
│       └── firebase_storage_repository.dart
│
├── views/                                 # V — Tudo que e UI
│   ├── screens/
│   │   ├── mobile_layout_screen.dart      #   Tela principal com TabBar (puro UI)
│   │   ├── mobile_chat_screen.dart        #   Tela de conversa (implements Contract)
│   │   ├── select_contacts_screen.dart    #   Selecionar contato (implements Contract)
│   │   ├── create_group_screen.dart       #   Criar grupo (implements Contract)
│   │   ├── status_contacts_screen.dart    #   Lista de status (implements Contract)
│   │   ├── status_screen.dart             #   Visualizar status (puro UI)
│   │   ├── design_settings_screen.dart    #   Config de tema (implements Contract)
│   │   ├── landing_screen.dart            #   Tela inicial (puro UI)
│   │   ├── login_screen.dart              #   Login por telefone (implements Contract)
│   │   ├── otp_screen.dart                #   Verificacao OTP (implements Contract)
│   │   └── user_information_screen.dart   #   Dados do usuario (implements Contract)
│   └── widgets/
│       ├── contacts_list.dart             #   Lista de conversas (implements Contract)
│       ├── groups_list.dart               #   Lista de grupos (implements Contract)
│       ├── select_contacts_group.dart     #   Selecao de membros (implements Contract)
│       ├── chat_list.dart                 #   Lista de mensagens (puro UI)
│       ├── bottom_chat_field.dart         #   Campo de input + enviar (puro UI)
│       ├── message_reply_preview.dart     #   Preview de reply (puro UI)
│       ├── my_message_card.dart           #   Balao do usuario
│       ├── sender_message_card.dart       #   Balao do contato
│       ├── display_text_image_gif.dart    #   Renderiza tipo de midia
│       ├── video_player_item.dart         #   Player de video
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
    ├── message_reply.dart                 #   Model de reply
    └── enums/
        └── message_enum.dart              #   Tipos de mensagem
```

---

## Fluxo de Dados

### Leitura (Presenter envia dados para a View)

```
View                     Presenter                   Repository
  │                          │                            │
  │  _presenter.loadXxx()    │                            │
  │ ────────────────────────►│                            │
  │                          │  _repo.getData()           │
  │                          │ ──────────────────────────►│
  │                          │  ◄──── List<T>             │
  │                          │                            │
  │  _view.showXxx(data)     │                            │
  │ ◄────────────────────────│  (callback via Contract)   │
  │                          │                            │
  │  setState(() => ...)     │                            │
  │  (UI rebuida)            │                            │
```

### Escrita (View dispara acao no Presenter)

```
View                     Presenter                   Repository
  │                          │                            │
  │  _presenter.doAction()   │                            │
  │ ────────────────────────►│                            │
  │                          │  _repo.saveData(...)       │
  │                          │ ──────────────────────────►│
  │                          │                            │ (salva no mock/firebase)
  │                          │                            │
  │  _view.showUpdated(...)  │                            │
  │ ◄────────────────────────│  (callback via Contract)   │
  │                          │                            │
  │  setState(() => ...)     │                            │
  │  (UI rebuida)            │                            │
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
| `MessageReply` | message, isMe, messageEnum | Estado de resposta a mensagem |

---

## Camada de Acesso a Dados (Repository)

Repositories abstraem a fonte de dados. Usam o padrao **singleton** (`static final instance`).
Hoje usam dados mock em memoria, mas podem ser trocados por Firebase sem mudar o Presenter.

### Exemplo: ChatRepository

```dart
class ChatRepository {
  static final ChatRepository instance = ChatRepository._();

  final List<ChatContact> _contacts;
  final Map<String, List<Message>> _messages;

  ChatRepository._()
      : _contacts = List.from(_mockContacts),
        _messages = _buildMockMessages();

  String get currentUserId => _currentUserId;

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
    required String contactName,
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

### Padrao singleton

Cada repository expoe uma unica instancia via `static final instance`.
Os Presenters acessam via `ChatRepository.instance`:

```dart
class MobileChatPresenter {
  final ChatRepository _repo = ChatRepository.instance;
  // ...
}
```

### Padrao List.unmodifiable()

O repository retorna listas **imutaveis**. Isso evita que a UI modifique
os dados acidentalmente. Toda modificacao passa pelo repository.

---

## Camada de Contratos (Contract)

Contracts sao **interfaces abstratas** que definem os metodos de callback
entre o Presenter e a View. A View implementa o contract, e o Presenter
chama seus metodos para atualizar a UI.

Isso desacopla o Presenter da View — o Presenter nao conhece Flutter,
nao conhece `setState()`, nao conhece widgets. Ele so conhece o contract.

### Exemplo: MobileChatViewContract

```dart
abstract class MobileChatViewContract {
  void showMessages(List<Message> messages);
  void showReplyPreview(MessageReply reply);
  void clearReplyPreview();
  void clearTextField();
}
```

### Exemplo: ContactsListViewContract

```dart
abstract class ContactsListViewContract {
  void showContacts(List<ChatContact> contacts);
  void navigateToChat(String name, String uid);
}
```

### Convencoes

- Nome: `<Feature>ViewContract` (ex: `MobileChatViewContract`)
- Arquivo: `lib/contracts/<feature>_contract.dart`
- Metodos: verbos que descrevem o que a View deve fazer (`showXxx`, `clearXxx`, `navigateToXxx`)

---

## Camada de Logica (Presenter)

Presenters contem a logica de negocio. Recebem o `ViewContract` no construtor
e usam Repositories/Services para buscar e manipular dados.

### Exemplo: MobileChatPresenter

```dart
class MobileChatPresenter {
  final MobileChatViewContract _view;
  final ChatRepository _repo = ChatRepository.instance;

  MessageReply? _currentReply;

  String get currentUserId => _repo.currentUserId;

  MobileChatPresenter(this._view);

  void loadMessages(String contactId) {
    _view.showMessages(_repo.getMessages(contactId));
  }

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
          ? '' : _currentReply!.isMe ? 'Eu' : contactName,
      repliedMessageType: _currentReply?.messageEnum ?? MessageEnum.text,
    );
    _currentReply = null;
    _view.clearReplyPreview();
    _view.clearTextField();
    loadMessages(contactId);
  }

  void setReply(MessageReply reply) {
    _currentReply = reply;
    _view.showReplyPreview(reply);
  }

  void clearReply() {
    _currentReply = null;
    _view.clearReplyPreview();
  }

  void markSeen(String contactId) {
    _repo.markMessagesSeen(contactId);
  }
}
```

### Exemplo: ContactsListPresenter (simples)

```dart
class ContactsListPresenter {
  final ContactsListViewContract _view;
  final ChatRepository _repo = ChatRepository.instance;

  ContactsListPresenter(this._view);

  void loadContacts() {
    _view.showContacts(_repo.getContacts());
  }
}
```

### Convencoes

- Nome: `<Feature>Presenter` (ex: `MobileChatPresenter`)
- Arquivo: `lib/presenters/<feature>_presenter.dart`
- Recebe `ViewContract` como primeiro parametro do construtor
- Guarda estado interno quando necessario (ex: `_currentReply`)
- Chama `_view.xxxMethod()` para atualizar a UI

---

## Camada de Servicos (Service)

Services sao **singletons** para funcionalidades transversais que nao pertencem
a um unico Presenter. Usam `ValueNotifier` para notificar mudancas.

### ThemeService

O unico service do app. Gerencia o tema customizavel e persiste no SharedPreferences.

```dart
class ThemeService {
  static final ThemeService instance = ThemeService._();
  static const _key = 'app_theme';

  final ValueNotifier<AppThemeModel> theme = ValueNotifier(const AppThemeModel());

  ThemeService._() {
    _loadTheme();   // carrega do SharedPreferences no boot
  }

  void setPrimaryColor(Color color) {
    theme.value = theme.value.copyWith(primaryColor: color);
    _saveTheme();   // persiste no SharedPreferences
  }

  void applyPreset(AppThemeModel preset) {
    theme.value = preset;
    _saveTheme();
  }

  void resetToDefault() {
    theme.value = const AppThemeModel();
    _saveTheme();
  }
  // ... setCores, setFontFamily, setFontSize
}
```

### Como o ThemeService e usado

**No `main.dart`** — rebuida todo o MaterialApp quando o tema muda:

```dart
ValueListenableBuilder<AppThemeModel>(
  valueListenable: ThemeService.instance.theme,
  builder: (context, appTheme, _) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: appTheme.backgroundColor,
        appBarTheme: AppBarTheme(backgroundColor: appTheme.appBarColor),
        // ...
      ),
    );
  },
)
```

**No DesignSettingsPresenter** — escuta mudancas via listener:

```dart
class DesignSettingsPresenter {
  final ThemeService _service = ThemeService.instance;

  DesignSettingsPresenter(this._view) {
    _service.theme.addListener(_onThemeChanged);
  }

  void _onThemeChanged() {
    _view.showTheme(_service.theme.value);
  }

  void dispose() {
    _service.theme.removeListener(_onThemeChanged);
  }
}
```

---

## Camada de UI (View)

A camada de UI tem dois tipos de componentes:

### Smart Components (com Presenter)

Telas e widgets que **buscam dados** e **contem interacoes de negocio**.
Implementam um Contract e instanciam um Presenter no `initState`.

```dart
class _MobileChatScreenState extends State<MobileChatScreen>
    implements MobileChatViewContract {
  late final MobileChatPresenter _presenter;
  List<Message> _messages = [];
  MessageReply? _currentReply;
  final _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _presenter = MobileChatPresenter(this);   // passa 'this' como Contract
    _presenter.loadMessages(widget.uid);
  }

  // --- Callbacks do Contract (chamados pelo Presenter) ---

  @override
  void showMessages(List<Message> messages) {
    setState(() => _messages = messages);
  }

  @override
  void showReplyPreview(MessageReply reply) {
    setState(() => _currentReply = reply);
  }

  @override
  void clearReplyPreview() {
    setState(() => _currentReply = null);
  }

  @override
  void clearTextField() {
    _messageController.clear();
  }

  // --- Build (UI pura) ---

  @override
  Widget build(BuildContext context) {
    // Usa _messages, _currentReply, _messageController
    // Chama _presenter.sendMessage(...) nos botoes
  }
}
```

### Dumb Components (sem Presenter)

Widgets puramente visuais que **recebem dados via parametros** e notificam
o pai via **callbacks**. Nao tem logica de negocio, nao acessam repositories.

```dart
class ChatList extends StatefulWidget {
  final List<Message> messages;           // dados vem do pai
  final String currentUserId;
  final AppThemeModel appTheme;
  final ValueChanged<MessageReply> onSwipeReply;   // callback pro pai
  final VoidCallback onMessagesDisplayed;

  // Apenas gerencia ScrollController internamente
}
```

```dart
class BottomChatField extends StatefulWidget {
  final MessageReply? messageReply;       // dados vem do pai
  final AppThemeModel appTheme;
  final TextEditingController messageController;
  final ValueChanged<String> onSend;      // callback pro pai
  final VoidCallback onCancelReply;

  // Apenas gerencia _showSendButton internamente
}
```

### Quais componentes sao Smart vs Dumb?

| Componente | Tipo | Motivo |
|-----------|------|--------|
| `MobileChatScreen` | Smart | Busca mensagens, envia mensagem, gerencia reply |
| `ContactsList` | Smart | Busca lista de contatos do repository |
| `GroupsList` | Smart | Busca lista de grupos do repository |
| `SelectContactsScreen` | Smart | Busca contatos, pesquisa, navega |
| `SelectContactsGroup` | Smart | Busca contatos, gerencia selecao |
| `CreateGroupScreen` | Smart | Cria grupo no repository |
| `StatusContactsScreen` | Smart | Busca status dos contatos |
| `DesignSettingsScreen` | Smart | Altera tema via ThemeService |
| `LoginScreen` | Smart | Envia telefone para auth |
| `OtpScreen` | Smart | Verifica OTP |
| `UserInformationScreen` | Smart | Salva dados do usuario |
| `ChatList` | Dumb | Apenas exibe lista de mensagens recebida via param |
| `BottomChatField` | Dumb | Apenas campo de texto com callback |
| `MessageReplyPreview` | Dumb | Apenas exibe preview de reply |
| `MobileLayoutScreen` | Dumb | Apenas TabBar e navegacao |
| `StatusScreen` | Dumb | Apenas PageView para visualizar fotos |
| `LandingScreen` | Dumb | Apenas botao de navegacao |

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
| `/user-info` | UserInformationScreen | nenhum |

---

## Sistema de Tema

O tema e customizavel pelo usuario e persiste entre sessoes via SharedPreferences.

```
Usuario muda cor na DesignSettingsScreen
  └── _presenter.setPrimaryColor(cor)
        └── ThemeService.instance.setPrimaryColor(cor)
              ├── theme.value = theme.value.copyWith(primaryColor: cor)
              │     └── ValueNotifier notifica listeners
              │           ├── main.dart rebuida MaterialApp (tema global)
              │           └── DesignSettingsPresenter._onThemeChanged()
              │                 └── _view.showTheme(theme) → setState → preview atualiza
              └── _saveTheme() → persiste no SharedPreferences

App reinicia
  └── ThemeService._() construtor
        └── _loadTheme() → carrega do SharedPreferences
              └── theme.value = AppThemeModel.fromMap(json)
                    └── ValueNotifier notifica → UI usa tema salvo
```

### Pre-sets disponiveis

| Pre-set | Descricao |
|---------|-----------|
| WhatsApp Original | Verde escuro, fundo preto, baloes verdes |
| Dark | Tons escuros, azul accent |
| Light | Fundo claro, cores suaves |
| Custom | Usuario escolhe cada cor/fonte individualmente |

---

## Exemplo Completo: Enviar Mensagem

Passo a passo de quando o usuario digita e envia uma mensagem:

```
1. Usuario digita no TextField (BottomChatField - dumb widget)
   └── setState() local atualiza _showSendButton

2. Usuario aperta botao Enviar
   └── BottomChatField chama widget.onSend(text) — callback pro pai

3. MobileChatScreen recebe o callback:
   └── _presenter.sendMessage(
         contactId: uid,
         contactName: name,
         text: text,
         type: MessageEnum.text,
       )

4. MobileChatPresenter.sendMessage() executa:

   a) Salva no repository:
      _repo.sendMessage(contactId, text, ...)

   b) Limpa o estado de reply:
      _currentReply = null

   c) Chama callbacks do Contract na View:
      _view.clearReplyPreview()  → setState(() => _currentReply = null)
      _view.clearTextField()     → _messageController.clear()

   d) Recarrega mensagens:
      loadMessages(contactId)
      └── _view.showMessages(messages)  → setState(() => _messages = messages)

5. A View rebuida com os novos dados:
   - ChatList (dumb) → nova mensagem aparece (recebeu via param)
   - BottomChatField (dumb) → reply preview some, campo limpo
```

---

## Referencias

- [MVP Pattern](https://en.wikipedia.org/wiki/Model%E2%80%93view%E2%80%93presenter)
- [Projeto de referencia original](https://github.com/Kakomo/flutter-whatsapp-clone)
