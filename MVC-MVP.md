# Migracao MVC → MVP

> **De:** Layer-First MVC + Provider/ChangeNotifier (branch `mvc`)
> **Para:** Layer-First MVP + Contratos/Presenter/setState (branch `mvp`)

---

## 1. O que e MVP?

MVP (Model-View-Presenter) divide o app em 3 camadas, onde a **View e completamente passiva** e toda comunicacao passa pelo **Presenter** via **contratos** (interfaces):

```
┌──────────────────────────────────────────────────────┐
│                    VIEW (Widgets)                     │
│                                                      │
│  - Exibe dados na tela                               │
│  - Captura acoes do usuario (tap, digitar, etc)      │
│  - Implementa um CONTRATO (abstract class)           │
│  - NAO tem logica de negocio NENHUMA                 │
│  - Usa setState() quando o Presenter pede            │
└──────────────────┬─────────────────┬─────────────────┘
                   │ notifica         │ chama metodos
                   │ (via contrato)   │ do Presenter
┌──────────────────▼─────────────────▼─────────────────┐
│                  PRESENTER                            │
│                                                      │
│  - Recebe a View via interface (contrato)            │
│  - Contem TODA a logica de apresentacao              │
│  - Busca dados no Model/Repository                   │
│  - Decide o que a View deve exibir                   │
│  - Classe Dart PURA (sem Flutter, sem setState)      │
│  - Relacao 1:1 com a View                            │
└──────────────────┬───────────────────────────────────┘
                   │ usa
┌──────────────────▼───────────────────────────────────┐
│                    MODEL                              │
│                                                      │
│  - Classes de dados puras                            │
│  - Inclui acesso a dados (repositories)              │
│  - NAO conhece a View nem o Presenter                │
└──────────────────────────────────────────────────────┘
```

### A diferenca fundamental:

No MVC, a **View observa o Controller** diretamente (`context.watch<>()`).
No MVP, a **View nao observa nada**. O Presenter **chama metodos do contrato** para dizer a View o que exibir.

---

## 2. Diferencas MVC vs MVP

| Aspecto | MVC (branch mvc) | MVP (branch mvp) |
|---------|-------------------|-------------------|
| **View** | Ativa — observa Controller | **Passiva** — so recebe comandos do Presenter |
| **Comunicacao** | View → Controller direto | View ↔ Presenter via **contrato (abstract class)** |
| **Estado** | `ChangeNotifier` + `Provider` + `context.watch` | **`setState()`** chamado pela View quando Presenter pede |
| **Pacote de estado** | `provider` | **Nenhum** (setState puro) |
| **Logica fica em** | Controller (ChangeNotifier) | **Presenter** (Dart puro, sem Flutter) |
| **Relacao** | 1 Controller : N Views | **1 Presenter : 1 View** |
| **Testabilidade** | Media (precisa de Provider) | **Alta** (mock da View via interface) |
| **Dependencia Flutter** | Controller usa ChangeNotifier | **Presenter e Dart puro** |
| **DI (injecao)** | MultiProvider | Presenter instancia no initState |
| **Tema global** | context.watch<ThemeController>() | **ThemeService singleton + ValueNotifier** |

---

## 3. Reestruturacao de Pastas

### ANTES (MVC - Layer-First)

```
lib/
├── main.dart                      (MultiProvider wrapping)
├── router.dart
│
├── controllers/                   ← C (ChangeNotifier)
│   ├── chat_controller.dart
│   ├── group_controller.dart
│   ├── status_controller.dart
│   ├── contact_controller.dart
│   ├── theme_controller.dart
│   └── auth_controller.dart
│
├── models/
│   ├── repositories/
│   │   ├── chat_repository.dart
│   │   ├── group_repository.dart
│   │   ├── status_repository.dart
│   │   ├── contact_repository.dart
│   │   ├── auth_repository.dart
│   │   └── firebase_storage_repository.dart
│   ├── app_theme_model.dart
│   ├── chat_contact.dart
│   ├── group.dart
│   ├── message.dart
│   ├── status_model.dart
│   └── user_model.dart
│
├── views/
│   ├── screens/ (11 telas)
│   └── widgets/ (17 widgets)
│
└── utils/
    ├── colors.dart
    ├── mock_profile_pics.dart
    ├── utils.dart
    └── enums/message_enum.dart
```

### DEPOIS (MVP - Layer-First)

```
lib/
├── main.dart                      (SEM MultiProvider, usa ValueListenableBuilder)
├── router.dart
│
├── contracts/                     ← NOVO (interfaces das Views)
│   ├── contacts_list_contract.dart
│   ├── mobile_chat_contract.dart
│   ├── groups_list_contract.dart
│   ├── create_group_contract.dart
│   ├── select_contacts_contract.dart
│   ├── select_contacts_group_contract.dart
│   ├── status_contacts_contract.dart
│   ├── design_settings_contract.dart
│   ├── login_contract.dart
│   ├── otp_contract.dart
│   └── user_info_contract.dart
│
├── presenters/                    ← NOVO (substitui controllers/)
│   ├── contacts_list_presenter.dart
│   ├── mobile_chat_presenter.dart
│   ├── groups_list_presenter.dart
│   ├── create_group_presenter.dart
│   ├── select_contacts_presenter.dart
│   ├── select_contacts_group_presenter.dart
│   ├── status_contacts_presenter.dart
│   ├── design_settings_presenter.dart
│   ├── login_presenter.dart
│   ├── otp_presenter.dart
│   └── user_info_presenter.dart
│
├── models/                        ← MANTEM (igual MVC)
│   ├── repositories/              ← MANTEM (igual MVC)
│   ├── app_theme_model.dart
│   ├── chat_contact.dart
│   ├── group.dart
│   ├── message.dart
│   ├── status_model.dart
│   └── user_model.dart
│
├── services/                      ← NOVO (singletons compartilhados)
│   └── theme_service.dart         (gerencia tema global via ValueNotifier)
│
├── views/                         ← REESCREVE (implements contracts)
│   ├── screens/ (11 telas)
│   └── widgets/ (17 widgets)
│
└── utils/                         ← MANTEM (igual MVC)
    ├── colors.dart
    ├── mock_profile_pics.dart
    ├── utils.dart
    └── enums/message_enum.dart
```

---

## 4. Como funciona o Contrato + Presenter (exemplo)

### 4.1 Contrato — define o que a View sabe fazer

```dart
// lib/contracts/contacts_list_contract.dart
abstract class ContactsListViewContract {
  void showContacts(List<ChatContact> contacts);
  void navigateToChat(String name, String uid);
}
```

### 4.2 Presenter — contem toda a logica

```dart
// lib/presenters/contacts_list_presenter.dart
class ContactsListPresenter {
  final ContactsListViewContract _view;
  final ChatRepository _repo = ChatRepository();

  ContactsListPresenter(this._view);

  void loadContacts() {
    final contacts = _repo.getContacts();
    _view.showContacts(contacts);
  }

  void onContactTap(ChatContact contact) {
    _view.navigateToChat(contact.name, contact.contactId);
  }
}
```

### 4.3 View — implementa o contrato, e completamente passiva

```dart
// lib/views/widgets/contacts_list.dart
class ContactsList extends StatefulWidget { ... }

class _ContactsListState extends State<ContactsList>
    implements ContactsListViewContract {
  late ContactsListPresenter _presenter;
  List<ChatContact> _contacts = [];

  @override
  void initState() {
    super.initState();
    _presenter = ContactsListPresenter(this);
    _presenter.loadContacts();
  }

  @override
  void showContacts(List<ChatContact> contacts) {
    setState(() => _contacts = contacts);
  }

  @override
  void navigateToChat(String name, String uid) {
    Navigator.pushNamed(context, '/mobile-chat', arguments: {'name': name, 'uid': uid});
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _contacts.length,
      itemBuilder: (context, index) {
        final contact = _contacts[index];
        return ListTile(
          title: Text(contact.name),
          onTap: () => _presenter.onContactTap(contact),
        );
      },
    );
  }
}
```

### Comparacao direta MVC vs MVP:

```dart
// ══════ MVC (atual) ══════
class ContactsList extends StatelessWidget {
  Widget build(BuildContext context) {
    // View OBSERVA o Controller diretamente
    final contacts = context.watch<ChatController>().contacts;
    return ListView.builder(
      itemBuilder: (_, i) => ListTile(
        onTap: () => Navigator.pushNamed(context, '/mobile-chat', ...),
      ),
    );
  }
}

// ══════ MVP (novo) ══════
class _ContactsListState extends State<ContactsList>
    implements ContactsListViewContract {
  late ContactsListPresenter _presenter;
  List<ChatContact> _contacts = [];

  void initState() {
    _presenter = ContactsListPresenter(this);  // Presenter recebe a View
    _presenter.loadContacts();                  // Presenter busca dados
  }

  void showContacts(List<ChatContact> contacts) {
    setState(() => _contacts = contacts);       // View so faz setState
  }

  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (_, i) => ListTile(
        onTap: () => _presenter.onContactTap(_contacts[i]),  // Delega ao Presenter
      ),
    );
  }
}
```

---

## 5. Tema Global — ThemeService

No MVC, o tema e compartilhado via `context.watch<ThemeController>()`.
No MVP, sem Provider, usamos um **singleton com ValueNotifier**:

```dart
// lib/services/theme_service.dart
class ThemeService {
  static final ThemeService instance = ThemeService._();
  ThemeService._() { _loadTheme(); }

  final ValueNotifier<AppThemeModel> theme = ValueNotifier(AppThemeModel());

  void setPrimaryColor(Color color) {
    theme.value = theme.value.copyWith(primaryColor: color);
    _saveTheme();
  }

  void applyPreset(AppThemeModel preset) {
    theme.value = preset;
    _saveTheme();
  }

  void resetToDefault() {
    theme.value = AppThemeModel();
    _saveTheme();
  }

  // ... demais setters, _loadTheme(), _saveTheme() com SharedPreferences
}
```

No main.dart:

```dart
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ZapZapApp());
}

class ZapZapApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppThemeModel>(
      valueListenable: ThemeService.instance.theme,
      builder: (context, appTheme, _) {
        return MaterialApp(
          theme: ThemeData(
            scaffoldBackgroundColor: appTheme.backgroundColor,
            appBarTheme: AppBarTheme(backgroundColor: appTheme.appBarColor),
            // ...
          ),
          home: const MobileLayoutScreen(),
        );
      },
    );
  }
}
```

---

## 6. Mapa de Presenters e Contratos

### Views que GANHAM Presenter + Contrato (tem logica de negocio):

| View | Contrato | Presenter | Repository usado |
|------|----------|-----------|------------------|
| `contacts_list` | ContactsListViewContract | ContactsListPresenter | ChatRepository |
| `mobile_chat_screen` | MobileChatViewContract | MobileChatPresenter | ChatRepository |
| `groups_list` | GroupsListViewContract | GroupsListPresenter | GroupRepository |
| `create_group_screen` | CreateGroupViewContract | CreateGroupPresenter | GroupRepository |
| `select_contacts_screen` | SelectContactsViewContract | SelectContactsPresenter | ContactRepository |
| `select_contacts_group` | SelectContactsGroupViewContract | SelectContactsGroupPresenter | ContactRepository |
| `status_contacts_screen` | StatusContactsViewContract | StatusContactsPresenter | StatusRepository |
| `design_settings_screen` | DesignSettingsViewContract | DesignSettingsPresenter | ThemeService |
| `login_screen` | LoginViewContract | LoginPresenter | AuthRepository |
| `otp_screen` | OtpViewContract | OtpPresenter | AuthRepository |
| `user_information_screen` | UserInfoViewContract | UserInfoPresenter | AuthRepository |

### Views que NAO precisam de Presenter (so renderizam dados recebidos):

| View | Motivo |
|------|--------|
| `mobile_layout_screen` | So tem tabs e navegacao |
| `landing_screen` | So tem botao de navegacao |
| `status_screen` | So exibe imagens recebidas |
| `my_message_card` | Recebe dados como parametro |
| `sender_message_card` | Recebe dados como parametro |
| `message_reply_preview` | Recebe dados do pai (MobileChatScreen) |
| `bottom_chat_field` | Gerenciado pelo MobileChatPresenter |
| `chat_list` | Gerenciado pelo MobileChatPresenter |
| `display_text_image_gif` | Renderiza tipo de midia |
| `video_player_item` | Player de video puro |
| `profile_avatar` | Avatar puro |
| `custom_button` | Botao puro |
| `color_picker_tile` | Recebe callbacks |
| `font_picker_tile` | Recebe callbacks |
| `error` / `loader` | Widgets simples |

### Nota sobre MobileChatScreen

No MVC, `ChatList` e `BottomChatField` observam o `ChatController` independentemente.
No MVP, o `MobileChatPresenter` gerencia ambos. A tela `MobileChatScreen`:
- Implementa `MobileChatViewContract`
- Passa dados (mensagens, reply) como parametros para ChatList e BottomChatField
- ChatList e BottomChatField viram widgets "burros" que recebem dados e emitem callbacks

---

## 7. Passo a Passo da Implementacao

### Passo 0: Criar branch mvp
```bash
git checkout -b mvp
```

### Passo 1: Trocar dependencias no pubspec.yaml
- Remover: `provider: ^6.1.2`
- Nenhuma lib de estado nova (setState puro)

### Passo 2: Criar pasta contracts/ com abstract classes
- 11 contratos (um por View com logica)
- Cada contrato define os metodos que a View deve implementar

### Passo 3: Criar pasta presenters/ com Presenters
- 11 presenters (um por contrato)
- Cada Presenter recebe a View via contrato no construtor
- Busca dados do Repository e chama metodos da View

### Passo 4: Criar services/theme_service.dart
- Singleton com ValueNotifier<AppThemeModel>
- Substituir ThemeController
- Persistencia com SharedPreferences

### Passo 5: Reescrever main.dart
- Remover MultiProvider
- Usar ValueListenableBuilder para tema global
- App fica mais simples

### Passo 6: Reescrever Views (screens + widgets)
Para cada tela com logica:
1. Trocar `StatelessWidget` → `StatefulWidget implements XxxViewContract`
2. Criar Presenter no `initState()`
3. Remover `context.watch/read`
4. Implementar metodos do contrato com `setState()`
5. Delegar acoes do usuario ao Presenter

Para widgets que viram "burros":
1. Remover `context.watch/read`
2. Receber dados como parametros do construtor
3. Emitir acoes via callbacks (onTap, onSend, etc.)

### Passo 7: Deletar controllers/
- Pasta inteira removida

### Passo 8: Rodar flutter analyze e testar
```bash
flutter analyze
```

### Passo 9: Commitar
```bash
git add lib/ test/ pubspec.yaml pubspec.lock
git commit -m "refactor: migrar arquitetura MVC para MVP com Presenter/Contract"
git push -u origin mvp
```

---

## 8. Exemplo Completo: Fluxo de Enviar Mensagem no MVP

```
1. Usuario digita texto no BottomChatField (widget burro)
   └── TextField com setState() local

2. Usuario aperta botao Enviar
   └── BottomChatField chama callback: widget.onSend(texto)

3. MobileChatScreen recebe o callback
   └── chama _presenter.sendMessage(texto)

4. MobileChatPresenter.sendMessage() executa:
   a) _repo.sendMessage(...)           → salva no repository
   b) messages = _repo.getMessages()   → pega lista atualizada
   c) _view.showMessages(messages)     → chama contrato da View
   d) _view.clearReply()               → limpa reply

5. MobileChatScreen (implementando o contrato):
   a) showMessages() → setState(() => _messages = messages)
   b) clearReply() → setState(() => _reply = null)
   c) Widget rebuild → passa _messages para ChatList e _reply para BottomChatField

6. UI atualizada: nova mensagem aparece, reply some
```

---

## 9. O que NAO muda

- **Models** (Message, ChatContact, Group, etc.) — ficam identicos
- **Repositories** — mesma logica interna, mesma pasta
- **Widgets visuais puros** (cards, avatars, pickers) — so muda como recebem dados
- **Rotas** — mesma estrutura de named routes
- **Funcionalidades** — tudo continua funcionando igual
- **Utils** — colors, enums, helpers ficam iguais

---

## 10. Vantagens e Desvantagens

### Vantagens do MVP sobre MVC

| Vantagem | Detalhe |
|----------|---------|
| **Testabilidade** | Presenter testavel com mock da View (sem Flutter) |
| **View 100% passiva** | Zero logica na UI, toda decisao e do Presenter |
| **Desacoplamento total** | View e Model nunca se falam |
| **Sem lib externa** | Sem provider, sem riverpod — so setState() |
| **Presenter Dart puro** | Nao depende de Flutter, facil de testar |

### Desvantagens do MVP

| Desvantagem | Detalhe |
|-------------|---------|
| **Mais boilerplate** | Contrato + Presenter por cada View com logica |
| **Mais arquivos** | ~22 arquivos novos (11 contratos + 11 presenters) |
| **Relacao 1:1 rigida** | Um Presenter por View pode gerar duplicacao |
| **Menos idiomatico** | Flutter e reativo; MVP vem do Android imperativo |
| **Estado compartilhado** | Precisa de mecanismos extras (singleton, callbacks) |
