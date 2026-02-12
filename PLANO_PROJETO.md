# ZapZap - Plano do Projeto (Clone WhatsApp)

> **Atualizado em:** 2026-02-11
> **Status Geral:** Fase 10 - Polimento em andamento

---

## Decisoes Arquiteturais

| Decisao | Escolha | Justificativa |
|---------|---------|---------------|
| **Arquitetura** | Feature-First (MVVM) | Cada feature tem: controller/ repository/ screens/ widgets/ |
| **Gerenciamento de Estado** | flutter_riverpod | Moderno, testavel, injecao de dependencia embutida |
| **Backend Online** | Firebase (Auth + Firestore + Storage) | Realtime, serverless, gratuito no tier free |
| **Armazenamento Local** | shared_preferences (configs) + Hive (cache offline) | Leve, rapido, sem SQL |
| **Chamadas de Video** | Agora SDK (agora_uikit) | Gratuito ate 10k min/mes, facil integracao |
| **Tema Customizavel** | ThemeProvider + SharedPreferences | Usuario muda cores/fonte via menu de design |

---

## Estrutura de Pastas Planejada

```
lib/
|-- main.dart
|-- router.dart
|-- mobile_layout_screen.dart
|
|-- common/
|   |-- enums/
|   |   |-- message_enum.dart
|   |-- providers/
|   |   |-- message_reply_provider.dart
|   |-- repositories/
|   |   |-- common_firebase_storage_repository.dart
|   |-- utils/
|   |   |-- colors.dart
|   |   |-- utils.dart
|   |-- widgets/
|       |-- custom_button.dart
|       |-- error.dart
|       |-- loader.dart
|
|-- config/
|   |-- agora_config.dart
|
|-- models/
|   |-- user_model.dart
|   |-- message.dart
|   |-- chat_contact.dart
|   |-- status_model.dart
|   |-- call.dart
|   |-- group.dart
|
|-- features/
|   |-- auth/
|   |   |-- controller/auth_controller.dart
|   |   |-- repository/auth_repository.dart
|   |   |-- screens/
|   |       |-- landing_screen.dart
|   |       |-- login_screen.dart
|   |       |-- otp_screen.dart
|   |       |-- user_information_screen.dart
|   |
|   |-- chat/
|   |   |-- controller/chat_controller.dart
|   |   |-- repositories/chat_repository.dart
|   |   |-- screens/
|   |   |   |-- mobile_chat_screen.dart
|   |   |-- widgets/
|   |       |-- contacts_list.dart
|   |       |-- chat_list.dart
|   |       |-- bottom_chat_field.dart
|   |       |-- my_message_card.dart
|   |       |-- sender_message_card.dart
|   |       |-- message_reply_preview.dart
|   |       |-- display_text_image_gif.dart
|   |       |-- video_player_item.dart
|   |
|   |-- call/
|   |   |-- controller/call_controller.dart
|   |   |-- repository/call_repository.dart
|   |   |-- screens/
|   |       |-- call_screen.dart
|   |       |-- call_pickup_screen.dart
|   |
|   |-- status/
|   |   |-- controller/status_controller.dart
|   |   |-- repository/status_repository.dart
|   |   |-- screens/
|   |       |-- confirm_status_screen.dart
|   |       |-- status_contacts_screen.dart
|   |       |-- status_screen.dart
|   |
|   |-- group/
|   |   |-- controller/group_controller.dart
|   |   |-- repository/group_repository.dart
|   |   |-- screens/
|   |   |   |-- create_group_screen.dart
|   |   |-- widgets/
|   |       |-- select_contacts_group.dart
|   |
|   |-- select_contacts/
|   |   |-- controller/select_contact_controller.dart
|   |   |-- repository/select_contact_repository.dart
|   |   |-- screens/
|   |       |-- select_contacts_screen.dart
|   |
|   |-- theme/  <-- NOVO (customizacao de design)
|       |-- controller/theme_controller.dart
|       |-- models/app_theme_model.dart
|       |-- screens/design_settings_screen.dart
|       |-- widgets/color_picker_tile.dart
|       |-- widgets/font_picker_tile.dart
```

---

## Modelos de Dados

### UserModel
- name, uid, profilePic, isOnline, phoneNumber, groupId[]

### Message
- senderId, receiverId, text, type (text|image|audio|video|gif), timeSent, messageId, isSeen, repliedMessage, repliedTo, repliedMessageType

### ChatContact
- name, profilePic, contactId, timeSent, lastMessage

### Status
- uid, username, phoneNumber, photoUrl[], profilePic, statusId, createdAt, whoCanSee[]

### Call
- callerId, callerName, callerPic, receiverId, receiverName, receiverPic, callId, hasDialled

### Group
- senderId, name, groupId, lastMessage, groupPic, membersUid[], timeSent

### AppThemeModel (NOVO)
- primaryColor, backgroundColor, messageColor, senderMessageColor, appBarColor, fontFamily, fontSize

---

## Etapas do Projeto

### FASE 1 - Fundacao [STATUS: CONCLUIDA]
- [x] 1.1 Configurar dependencias no pubspec.yaml
- [x] 1.2 Criar estrutura de pastas
- [x] 1.3 Criar arquivo de cores e constantes (common/utils/colors.dart)
- [x] 1.4 Criar widgets comuns (custom_button, error, loader)
- [x] 1.5 Criar enums (message_enum)
- [x] 1.6 Configurar router.dart com rotas nomeadas
- [x] 1.7 Configurar main.dart com ProviderScope e MaterialApp

### FASE 2 - Sistema de Temas Customizaveis [STATUS: CONCLUIDA]
- [x] 2.1 Criar AppThemeModel
- [x] 2.2 Criar ThemeController (Riverpod + SharedPreferences)
- [x] 2.3 Criar tela de configuracoes de design
- [x] 2.4 Integrar tema dinamico no MaterialApp
- [x] 2.5 Adicionar color picker e font picker

### FASE 3 - Autenticacao (Firebase Auth) [STATUS: CONCLUIDA]
- [x] 3.1 Configurar Firebase no projeto (firebase_options.dart)
- [x] 3.2 Criar UserModel
- [x] 3.3 Criar AuthRepository (login por telefone, verificar OTP)
- [x] 3.4 Criar AuthController
- [x] 3.5 Criar LandingScreen (tela de boas-vindas)
- [x] 3.6 Criar LoginScreen (input telefone + country picker)
- [x] 3.7 Criar OTPScreen (verificacao do codigo)
- [x] 3.8 Criar UserInformationScreen (nome + foto perfil)

### FASE 4 - Tela Principal com Tabs [STATUS: CONCLUIDA]
- [x] 4.1 Criar MobileLayoutScreen (TabBar: Conversas, Status, Chamadas)
- [x] 4.2 Implementar AppBar com acoes (busca, camera, menu popup)
- [x] 4.3 Implementar FloatingActionButton por tab
- [x] 4.4 Implementar deteccao online/offline (WidgetsBindingObserver)

### FASE 5 - Chat Individual [STATUS: CONCLUIDA - OFFLINE]
- [x] 5.1 Criar models: Message, ChatContact
- [x] 5.2 Criar ChatRepository (offline, dados mock em memoria)
- [x] 5.3 Criar ChatController (Riverpod StateNotifier)
- [x] 5.4 Criar ContactsList widget (lista de conversas na tab Chats)
- [x] 5.5 Criar MobileChatScreen (tela da conversa)
- [x] 5.6 Criar BottomChatField (campo de input)
- [x] 5.7 Criar MyMessageCard e SenderMessageCard (baloes de mensagem)
- [x] 5.8 Criar ChatList widget (lista de mensagens scrollavel)
- [x] 5.9 Implementar envio de texto
- [ ] 5.10 Implementar envio de imagem/video/audio/GIF (UI pronta, logica pendente)
- [x] 5.11 Implementar resposta a mensagens (swipe to reply)
- [x] 5.12 Implementar visto/lido (read receipts)

### FASE 6 - Selecao de Contatos [STATUS: CONCLUIDA - OFFLINE]
- [x] 6.1 Criar SelectContactRepository (mock 10 contatos)
- [x] 6.2 Criar SelectContactController
- [x] 6.3 Criar SelectContactsScreen (com busca)
- [x] 6.4 Integrar FAB -> SelectContactsScreen -> MobileChatScreen

### FASE 7 - Chat em Grupo [STATUS: CONCLUIDA - OFFLINE]
- [x] 7.1 Criar Group model
- [x] 7.2 Criar GroupRepository (offline)
- [x] 7.3 Criar GroupController
- [x] 7.4 Criar CreateGroupScreen
- [x] 7.5 Criar SelectContactsGroup widget
- [x] 7.6 GroupRepository separado com envio de mensagens em grupo

### FASE 8 - Status (Stories) [STATUS: CONCLUIDA - OFFLINE]
- [x] 8.1 Criar Status model
- [x] 8.2 Criar StatusRepository (mock 3 contatos com stories)
- [x] 8.3 Criar StatusController
- [ ] 8.4 Criar ConfirmStatusScreen (pendente - upload de imagem)
- [x] 8.5 Criar StatusContactsScreen (lista de status dos contatos)
- [x] 8.6 Criar StatusScreen (visualizador fullscreen com progress bar e tap navigation)

### FASE 9 - Chamadas de Video [STATUS: PENDENTE]
- [ ] 9.1 Criar Call model
- [ ] 9.2 Criar CallRepository
- [ ] 9.3 Criar CallController
- [ ] 9.4 Criar CallScreen (tela de chamada com Agora)
- [ ] 9.5 Criar CallPickupScreen (tela de chamada recebida)
- [ ] 9.6 Configurar Agora SDK

### FASE 10 - Polimento Final [STATUS: EM ANDAMENTO]
- [x] 10.1 Fix: fonte/tamanho nao mudava nas conversas (TextStyle do tema propagado)
- [x] 10.2 Color picker RGB com paleta HSV, barra de hue, input hex e presets
- [x] 10.3 Tab CHAMADAS renomeada para GRUPOS com GroupsList widget
- [x] 10.4 FAB contextual por tab (chat, camera, grupo)
- [x] 10.5 Mocks recriados com figuras politicas/filosoficas (Marx, Freire, Davis, etc.)
- [ ] 10.6 Testes manuais end-to-end
- [ ] 10.7 Otimizacao de performance
- [ ] 10.8 Tratar erros e edge cases
- [ ] 10.9 Preparar para release (icone, splash screen)

---

## Historico de Progresso

| Data | Etapa | Descricao |
|------|-------|-----------|
| 2026-02-11 | Fase 0 | Planejamento concluido. Estrutura definida. |
| 2026-02-11 | Fase 1 | Fundacao concluida: dependencias, pastas, colors, widgets comuns, enums, router, main.dart. Nota: agora_uikit e hive_generator/build_runner removidos temporariamente por conflito de dependencias. |
| 2026-02-11 | Fase 2 | Sistema de temas concluido: AppThemeModel (3 presets), ThemeController (Riverpod+SharedPreferences), DesignSettingsScreen com color picker, font picker e preview de chat. Tema dinamico integrado no MaterialApp. |
| 2026-02-11 | Fase 3+4 | Auth + Tela principal. Firebase desativado para modo offline-first. |
| 2026-02-11 | Fase 5 | Chat individual offline completo com swipe to reply + read receipts. |
| 2026-02-11 | Fase 6 | Selecao de contatos: 10 contatos mock, busca, FAB conectado. |
| 2026-02-11 | Fase 7 | Chat em grupo: Group model, GroupRepository, CreateGroupScreen com selecao de membros. |
| 2026-02-11 | Fase 8 | Status/Stories: StatusScreen fullscreen com progress bar, tap navigation, 3 contatos mock com stories. |
| 2026-02-11 | Fase 10 | Polimento: fix fonte nas conversas, color picker HSV/RGB, tab Grupos com GroupsList, FAB contextual, mocks tematicos (Marx, Freire, Davis, Hooks, Lenin, Bispo, Lelia, Mao, Gonzalo). |

---

## Notas Tecnicas

### Firebase - Estrutura do Firestore
```
users/{uid}                        -> UserModel
users/{uid}/chats/{contactId}      -> ChatContact
users/{uid}/chats/{contactId}/messages/{messageId} -> Message
groups/{groupId}                   -> Group
groups/{groupId}/chats/{messageId} -> Message
status/{statusId}                  -> Status
```

### Sistema de Tema Customizavel
O usuario tera uma tela em Configuracoes > Design onde pode:
- Escolher cor primaria (AppBar, FAB, etc)
- Escolher cor de fundo do chat
- Escolher cor dos baloes de mensagem (enviada/recebida)
- Escolher fonte (familia e tamanho)
- Pre-sets de temas (WhatsApp Original, Dark, Light, Custom)
- As configs sao salvas em SharedPreferences e carregadas no boot

### Online/Offline
- MobileLayoutScreen usa WidgetsBindingObserver
- AppLifecycleState.resumed -> isOnline = true
- AppLifecycleState.paused/inactive -> isOnline = false
- Campo isOnline atualizado no Firestore em tempo real