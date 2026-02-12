 # Migracao MVVM → MVC

> **De:** Feature-First MVVM + Riverpod (branch `mvvm`)
> **Para:** Layer-First MVC + ChangeNotifier/Provider (branch `mvc`)

---

## 1. O que e MVC?

MVC (Model-View-Controller) divide o app em 3 camadas:

```
┌──────────────────────────────────────────────────────┐
│                    VIEW (Widgets)                     │
│                                                      │
│  - Exibe dados na tela                               │
│  - Captura acoes do usuario (tap, digitar, etc)      │
│  - NAO tem logica de negocio                         │
│  - Chama metodos do Controller quando algo acontece  │
└──────────────────┬───────────────────────────────────┘
                   │ chama metodos
┌──────────────────▼───────────────────────────────────┐
│                 CONTROLLER                            │
│                                                      │
│  - Recebe acoes da View                              │
│  - Contem a logica de negocio                        │
│  - Manipula o Model (dados)                          │
│  - Notifica a View para se atualizar                 │
│  - Extends ChangeNotifier (no Flutter)               │
└──────────────────┬───────────────────────────────────┘
                   │ manipula
┌──────────────────▼───────────────────────────────────┐
│                    MODEL                              │
│                                                      │
│  - Classes de dados puras                            │
│  - Inclui acesso a dados (repositories)              │
│  - NAO conhece a View nem o Controller               │
└──────────────────────────────────────────────────────┘
```

---

## 2. Diferencas MVVM vs MVC

| Aspecto | MVVM (branch mvvm) | MVC (branch mvc) |
|---------|---------------------|-------------------|
| **Quem guarda o estado** | StateNotifier (ViewModel) | Controller (ChangeNotifier) |
| **Como a View atualiza** | `ref.watch()` - reativo | `context.watch()` + `notifyListeners()` |
| **Pacote de estado** | `flutter_riverpod` | `provider` (ChangeNotifier) |
| **DI (injecao)** | Riverpod providers | `MultiProvider` + `ChangeNotifierProvider` |
| **Widgets base** | `ConsumerWidget` | `StatelessWidget` |
| **Acesso ao estado** | `ref.watch()` / `ref.read()` | `context.watch<T>()` / `context.read<T>()` |
| **Estrutura de pastas** | Feature-First | Layer-First |
| **Reply state** | `StateProvider<MessageReply?>` global | Campo dentro do `ChatController` |

---

## 3. Reestruturacao de Pastas

### ANTES (MVVM - Feature-First)

```
lib/
├── main.dart
├── router.dart
├── mobile_layout_screen.dart
├── common/
│   ├── enums/message_enum.dart
│   ├── providers/message_reply_provider.dart
│   ├── repositories/common_firebase_storage_repository.dart
│   ├── utils/
│   │   ├── colors.dart
│   │   ├── mock_profile_pics.dart
│   │   └── utils.dart
│   └── widgets/
│       ├── custom_button.dart
│       ├── error.dart
│       ├── loader.dart
│       └── profile_avatar.dart
├── models/
│   ├── user_model.dart
│   ├── message.dart
│   ├── chat_contact.dart
│   ├── status_model.dart
│   ├── call.dart
│   └── group.dart
└── features/
    ├── auth/
    │   ├── controller/auth_controller.dart
    │   ├── repository/auth_repository.dart
    │   └── screens/ (landing, login, otp, user_information)
    ├── chat/
    │   ├── controller/chat_controller.dart
    │   ├── repositories/chat_repository.dart
    │   ├── screens/mobile_chat_screen.dart
    │   └── widgets/ (contacts_list, chat_list, bottom_chat_field, cards, etc)
    ├── group/
    │   ├── controller/group_controller.dart
    │   ├── repository/group_repository.dart
    │   ├── screens/create_group_screen.dart
    │   └── widgets/ (groups_list, select_contacts_group)
    ├── status/
    │   ├── controller/status_controller.dart
    │   ├── repository/status_repository.dart
    │   └── screens/ (status_screen, status_contacts_screen, confirm_status_screen)
    ├── select_contacts/
    │   ├── controller/select_contact_controller.dart
    │   ├── repository/select_contact_repository.dart
    │   └── screens/select_contacts_screen.dart
    └── theme/
        ├── controller/theme_controller.dart
        ├── models/app_theme_model.dart
        ├── screens/design_settings_screen.dart
        └── widgets/ (color_picker_tile, font_picker_tile)
```

### DEPOIS (MVC - Layer-First)

```
lib/
├── main.dart                              (reescrito: MultiProvider)
├── router.dart                            (imports atualizados)
│
├── models/                                ← M (dados + acesso)
│   ├── user_model.dart
│   ├── message.dart
│   ├── chat_contact.dart
│   ├── status_model.dart
│   ├── call.dart
│   ├── group.dart
│   ├── app_theme_model.dart               (veio de features/theme/models/)
│   └── repositories/
│       ├── chat_repository.dart           (veio de features/chat/repositories/)
│       ├── group_repository.dart          (veio de features/group/repository/)
│       ├── status_repository.dart         (veio de features/status/repository/)
│       ├── contact_repository.dart        (veio de features/select_contacts/repository/)
│       ├── auth_repository.dart           (veio de features/auth/repository/)
│       └── firebase_storage_repository.dart (veio de common/repositories/)
│
├── controllers/                           ← C (logica de negocio)
│   ├── chat_controller.dart               (reescrito: ChangeNotifier)
│   ├── group_controller.dart              (reescrito: ChangeNotifier)
│   ├── status_controller.dart             (reescrito: ChangeNotifier)
│   ├── contact_controller.dart            (reescrito: ChangeNotifier)
│   ├── theme_controller.dart              (reescrito: ChangeNotifier)
│   └── auth_controller.dart               (reescrito: ChangeNotifier)
│
├── views/                                 ← V (tudo que e UI)
│   ├── screens/
│   │   ├── mobile_layout_screen.dart
│   │   ├── mobile_chat_screen.dart
│   │   ├── select_contacts_screen.dart
│   │   ├── create_group_screen.dart
│   │   ├── status_screen.dart
│   │   ├── status_contacts_screen.dart
│   │   ├── design_settings_screen.dart
│   │   ├── landing_screen.dart
│   │   ├── login_screen.dart
│   │   ├── otp_screen.dart
│   │   └── user_information_screen.dart
│   └── widgets/
│       ├── contacts_list.dart
│       ├── chat_list.dart
│       ├── bottom_chat_field.dart
│       ├── my_message_card.dart
│       ├── sender_message_card.dart
│       ├── message_reply_preview.dart
│       ├── display_text_image_gif.dart
│       ├── video_player_item.dart
│       ├── groups_list.dart
│       ├── select_contacts_group.dart
│       ├── color_picker_tile.dart
│       ├── font_picker_tile.dart
│       ├── profile_avatar.dart
│       ├── custom_button.dart
│       ├── error.dart
│       └── loader.dart
│
└── utils/                                 ← Helpers e constantes
    ├── colors.dart
    ├── mock_profile_pics.dart
    ├── utils.dart
    └── enums/
        └── message_enum.dart
```

---

## 4. Mapa de Migracao Arquivo por Arquivo

### Arquivos que MOVEM (mesma logica, pasta nova)

| Origem | Destino |
|--------|---------|
| `lib/models/*.dart` (6 arquivos) | `lib/models/*.dart` (ficam) |
| `features/theme/models/app_theme_model.dart` | `lib/models/app_theme_model.dart` |
| `features/chat/repositories/chat_repository.dart` | `lib/models/repositories/chat_repository.dart` |
| `features/group/repository/group_repository.dart` | `lib/models/repositories/group_repository.dart` |
| `features/status/repository/status_repository.dart` | `lib/models/repositories/status_repository.dart` |
| `features/select_contacts/repository/select_contact_repository.dart` | `lib/models/repositories/contact_repository.dart` |
| `features/auth/repository/auth_repository.dart` | `lib/models/repositories/auth_repository.dart` |
| `common/repositories/common_firebase_storage_repository.dart` | `lib/models/repositories/firebase_storage_repository.dart` |
| `features/chat/screens/mobile_chat_screen.dart` | `lib/views/screens/mobile_chat_screen.dart` |
| `features/chat/widgets/*.dart` (7 arquivos) | `lib/views/widgets/*.dart` |
| `features/group/screens/create_group_screen.dart` | `lib/views/screens/create_group_screen.dart` |
| `features/group/widgets/*.dart` (2 arquivos) | `lib/views/widgets/*.dart` |
| `features/status/screens/*.dart` (3 arquivos) | `lib/views/screens/*.dart` |
| `features/select_contacts/screens/select_contacts_screen.dart` | `lib/views/screens/select_contacts_screen.dart` |
| `features/theme/screens/design_settings_screen.dart` | `lib/views/screens/design_settings_screen.dart` |
| `features/theme/widgets/*.dart` (2 arquivos) | `lib/views/widgets/*.dart` |
| `features/auth/screens/*.dart` (3 arquivos) | `lib/views/screens/*.dart` |
| `features/landing/screens/landing_screen.dart` | `lib/views/screens/landing_screen.dart` |
| `lib/mobile_layout_screen.dart` | `lib/views/screens/mobile_layout_screen.dart` |
| `common/widgets/*.dart` (4 arquivos) | `lib/views/widgets/*.dart` |
| `common/utils/*.dart` (3 arquivos) | `lib/utils/*.dart` |
| `common/enums/message_enum.dart` | `lib/utils/enums/message_enum.dart` |

### Arquivos que sao REESCRITOS

| Arquivo | Mudanca |
|---------|---------|
| `controllers/chat_controller.dart` | StateNotifier → ChangeNotifier, absorve reply state |
| `controllers/group_controller.dart` | StateNotifier → ChangeNotifier |
| `controllers/status_controller.dart` | StateNotifier → ChangeNotifier |
| `controllers/contact_controller.dart` | Provider simples → ChangeNotifier |
| `controllers/theme_controller.dart` | StateNotifier → ChangeNotifier |
| `controllers/auth_controller.dart` | Reescrito com ChangeNotifier |
| `main.dart` | ProviderScope → MultiProvider |
| `router.dart` | Imports atualizados |
| Todas as Views | ConsumerWidget → StatelessWidget, ref → context |

### Arquivos que SOMEM

| Arquivo | Motivo |
|---------|--------|
| `common/providers/message_reply_provider.dart` | Reply vira campo no ChatController |
| Pasta `features/` inteira | Desmontada em models/controllers/views |
| Pasta `common/` inteira | Desmontada em utils/ e views/widgets/ |

---

## 5. Passo a Passo da Implementacao

### Passo 0: Criar branch mvc
```bash
git checkout -b mvc
```

### Passo 1: Trocar dependencias no pubspec.yaml
- Remover: `flutter_riverpod`
- Adicionar: `provider`

### Passo 2: Criar pastas novas
```
lib/controllers/
lib/views/screens/
lib/views/widgets/
lib/models/repositories/
lib/utils/enums/
```

### Passo 3: Mover Models
- Mover `app_theme_model.dart` para `lib/models/`
- Models existentes ja estao em `lib/models/`

### Passo 4: Mover Repositories para models/repositories/
- `chat_repository.dart` → remover import de Riverpod, remover Provider
- `group_repository.dart` → idem
- `status_repository.dart` → idem
- `select_contact_repository.dart` → renomear para `contact_repository.dart`
- `auth_repository.dart` → idem
- `common_firebase_storage_repository.dart` → renomear

### Passo 5: Reescrever Controllers (ChangeNotifier)

Cada controller:
1. Extends `ChangeNotifier` (em vez de `StateNotifier<T>`)
2. Instancia o Repository internamente
3. Expoe getters para dados
4. Chama `notifyListeners()` apos modificacoes

Exemplo ChatController:
```dart
class ChatController extends ChangeNotifier {
  final ChatRepository _repo = ChatRepository();

  // Reply state (antes era um StateProvider separado)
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
    notifyListeners();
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

### Passo 6: Mover Views (screens + widgets)
- Mover todas as screens para `lib/views/screens/`
- Mover todos os widgets para `lib/views/widgets/`
- Mover `mobile_layout_screen.dart` para `lib/views/screens/`

### Passo 7: Mover Utils
- `colors.dart`, `mock_profile_pics.dart`, `utils.dart` → `lib/utils/`
- `message_enum.dart` → `lib/utils/enums/`

### Passo 8: Reescrever main.dart
```dart
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatController()),
        ChangeNotifierProvider(create: (_) => GroupController()),
        ChangeNotifierProvider(create: (_) => StatusController()),
        ChangeNotifierProvider(create: (_) => ContactController()),
        ChangeNotifierProvider(create: (_) => ThemeController()),
      ],
      child: const ZapZapApp(),
    ),
  );
}
```

### Passo 9: Atualizar todas as Views
Para cada screen/widget:
1. Trocar `ConsumerWidget` → `StatelessWidget`
2. Trocar `ConsumerStatefulWidget` → `StatefulWidget`
3. Trocar `ref.watch(provider)` → `context.watch<Controller>()`
4. Trocar `ref.read(provider.notifier)` → `context.read<Controller>()`
5. Atualizar todos os imports

Exemplo ContactsList:
```dart
// ANTES
class ContactsList extends ConsumerWidget {
  Widget build(BuildContext context, WidgetRef ref) {
    final contacts = ref.watch(contactsProvider);
  }
}

// DEPOIS
class ContactsList extends StatelessWidget {
  Widget build(BuildContext context) {
    final controller = context.watch<ChatController>();
    final contacts = controller.contacts;
  }
}
```

### Passo 10: Atualizar router.dart
- Atualizar todos os imports para os novos caminhos

### Passo 11: Remover pastas antigas
- Deletar `lib/features/`
- Deletar `lib/common/`

### Passo 12: Atualizar ARQUITETURA.md
- Documentar nova arquitetura MVC

### Passo 13: Testar
```bash
flutter analyze
```

### Passo 14: Commitar
```bash
git add -A
git commit -m "refactor: migrar arquitetura MVVM para MVC com ChangeNotifier"
git push -u origin mvc
```

---

## 6. Exemplo Completo: Fluxo de Enviar Mensagem no MVC

```
1. Usuario digita texto no BottomChatField
   └── setState() local atualiza o TextField

2. Usuario aperta botao Enviar
   └── chama context.read<ChatController>().sendMessage(...)

3. ChatController.sendMessage() executa:
   a) _repo.sendMessage(...)        → salva no repository
   b) _currentReply = null           → limpa reply
   c) notifyListeners()              → avisa todas as Views

4. Views que usam context.watch<ChatController>() sao rebuidas:
   - ChatList → nova mensagem aparece
   - ContactsList → lastMessage e horario atualizam
   - BottomChatField → reply preview some
```

---

## 7. O que NAO muda

- **Models** (Message, ChatContact, Group, etc.) - ficam identicos
- **Repositories** - mesma logica interna, so mudam de pasta
- **Widgets visuais** (cards de mensagem, avatars) - so muda como acessam dados
- **Rotas** - mesma estrutura de named routes
- **Funcionalidades** - tudo continua funcionando igual
- **pubspec.yaml** - so troca riverpod por provider
