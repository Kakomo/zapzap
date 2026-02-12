# ZapZap - Plano de Migracao MVP → Clean Architecture

> **Branch origem:** `mvp` (Layer-First MVP)
> **Branch destino:** `clean-architecture`
> **Atualizado em:** 2026-02-12
> **Status Geral:** PASSO 10 - Limpeza Final (proximo)

---

## Resumo da Migracao

| De (MVP) | Para (Clean Architecture) |
|----------|---------------------------|
| `contracts/` (11 interfaces) | **ELIMINADOS** (Riverpod substitui) |
| `presenters/` (11 classes) | **Use Cases** (domain) + **Notifiers** (presentation) |
| `models/` (7 modelos com toMap/fromMap) | **Entities** (domain, puras) + **Models** (data, com serialization) |
| `models/repositories/` (6 singletons concretos) | **Abstract repos** (domain) + **Repo impls** (data) + **Data Sources** (data) |
| `services/theme_service.dart` (singleton ValueNotifier) | **core/theme/** com Riverpod Provider |
| `views/` (Layer-First) | **features/xxx/presentation/** (Feature-First) |
| setState() puro | **flutter_riverpod** (ConsumerWidget + StateNotifier) |
| Sem error handling | **fpdart Either** + Failure classes |

---

## Passos da Migracao

### PASSO 0: Preparacao [STATUS: CONCLUIDO]

- [x] 0.1 Criar branch `clean-architecture` a partir de `mvp`
- [x] 0.2 Adicionar dependencias no pubspec.yaml:
  - `flutter_riverpod: ^2.6.1`
  - `fpdart: ^1.1.0`
- [x] 0.3 Rodar `flutter pub get`
- [x] 0.4 Commit: "chore: criar branch clean-architecture e adicionar dependencias"

### PASSO 1: Core Foundation [STATUS: CONCLUIDO]

Criar a camada `core/` com classes base compartilhadas por todas as features.

- [x] 1.1 Criar `lib/core/error/failures.dart` — classes 
  Failure (ServerFailure, CacheFailure)
- [x] 1.2 Criar `lib/core/error/exceptions.dart` — 
  classes Exception
- [x] 1.3 Criar `lib/core/usecases/usecase.dart` — 
  classe abstrata UseCase<Type, Params>
- [x] 1.4 Criar `lib/core/providers/core_providers.dart` 
  — providers de Firebase, SharedPreferences
- [x] 1.5 Mover `utils/colors.dart` → 
  `core/utils/colors.dart`
- [x] 1.6 Mover `utils/utils.dart` → `core/utils/utils.dart`
- [x] 1.7 Mover `utils/mock_profile_pics.dart` → 
  `core/utils/mock_profile_pics.dart`
- [x] 1.8 Mover `utils/enums/message_enum.dart` → 
  `core/enums/message_enum.dart`
- [x] 1.9 Mover `utils/message_reply.dart` → 
  `core/utils/message_reply.dart`
- [x] 1.10 Mover widgets comuns → `core/widgets/` 
  (custom_button, error, loader, profile_avatar)
- [x] 1.11 Mover `models/app_theme_model.dart` → 
  `core/theme/app_theme_model.dart`
- [x] 1.12 Criar `core/theme/theme_provider.dart` — 
  substituir ThemeService por Riverpod
- [x] 1.13 Atualizar `main.dart` — ProviderScope + 
  ConsumerWidget para tema
- [x] 1.14 Atualizar todos os imports quebrados
- [x] 1.15 Rodar `flutter analyze` — zero erros
- [x] 1.16 Commit: "refactor: criar core/ com error handling, base usecase e theme provider"

### PASSO 2: Feature Chat — Domain Layer [STATUS: CONCLUIDO]

Criar a camada de dominio da feature mais complexa (chat individual).

- [x] 2.1 Criar `features/chat/domain/entities/message_entity.dart` — entidade pura (sem toMap/fromMap)
- [x] 2.2 Criar `features/chat/domain/entities/chat_contact_entity.dart` — entidade pura
- [x] 2.3 Criar `features/chat/domain/repositories/chat_repository.dart` — interface abstrata com Either
- [x] 2.4 Criar `features/chat/domain/usecases/get_contacts.dart`
- [x] 2.5 Criar `features/chat/domain/usecases/get_messages.dart`
- [x] 2.6 Criar `features/chat/domain/usecases/send_message.dart`
- [x] 2.7 Criar `features/chat/domain/usecases/mark_messages_seen.dart`
- [x] 2.8 Commit: "feat: chat domain layer — entities, abstract repo e use cases"

### PASSO 3: Feature Chat — Data Layer [STATUS: CONCLUIDO]

Criar a camada de dados com models, data sources e repository impl.

- [x] 3.1 Criar `features/chat/data/models/message_model.dart` — extends entity, com fromMap/toMap
- [x] 3.2 Criar `features/chat/data/models/chat_contact_model.dart` — extends entity, com fromMap/toMap
- [x] 3.3 Criar `features/chat/data/datasources/chat_local_data_source.dart` — mock data (migrado do antigo ChatRepository)
- [x] 3.4 Criar `features/chat/data/datasources/chat_remote_data_source.dart` — stub Firebase (interface apenas)
- [x] 3.5 Criar `features/chat/data/repositories/chat_repository_impl.dart` — implements abstract, usa data sources
- [x] 3.6 Commit: "feat: chat data layer — models, datasources e repository impl"

### PASSO 4: Feature Chat — Presentation Layer [STATUS: CONCLUIDO]

Criar providers, notifiers e migrar screens/widgets.

- [x] 4.1 Criar `features/chat/presentation/providers/chat_providers.dart` — wiring Riverpod
- [x] 4.2 Criar `features/chat/presentation/notifiers/contacts_notifier.dart` — substitui ContactsListPresenter
- [x] 4.3 Criar `features/chat/presentation/notifiers/chat_notifier.dart` — substitui MobileChatPresenter
- [x] 4.4 Migrar `mobile_chat_screen.dart` → `features/chat/presentation/screens/` (ConsumerStatefulWidget)
- [x] 4.5 Migrar `mobile_layout_screen.dart` → `features/chat/presentation/screens/`
- [x] 4.6 Migrar widgets de chat → `features/chat/presentation/widgets/` (contacts_list, chat_list, bottom_chat_field, message cards, etc.)
- [x] 4.7 Atualizar router.dart, main.dart, select_contacts_screen, groups_list com novos imports
- [x] 4.8 Deletar `contracts/contacts_list_contract.dart` e `contracts/mobile_chat_contract.dart`
- [x] 4.9 Deletar `presenters/contacts_list_presenter.dart` e `presenters/mobile_chat_presenter.dart`
- [x] 4.10 Rodar `flutter analyze` — zero erros (apenas warning pre-existente)
- [x] 4.11 Commit: "feat: chat presentation layer — providers, notifiers e screens migrados"

### PASSO 5: Feature Auth [STATUS: CONCLUIDO]

Migrar autenticacao para Clean Architecture.

- [x] 5.1 Criar `features/auth/domain/entities/user_entity.dart`
- [x] 5.2 Criar `features/auth/domain/repositories/auth_repository.dart` (abstract com Either)
- [x] 5.3 Criar `features/auth/domain/usecases/` — sign_in_with_phone, verify_otp, save_user_data
- [x] 5.4 Criar `features/auth/data/models/user_model.dart` — extends entity
- [x] 5.5 Criar `features/auth/data/datasources/auth_remote_data_source.dart` — stub Firebase
- [x] 5.6 Criar `features/auth/data/datasources/auth_local_data_source.dart` — mock (aceita qualquer OTP)
- [x] 5.7 Criar `features/auth/data/repositories/auth_repository_impl.dart`
- [x] 5.8 Criar `features/auth/presentation/providers/auth_providers.dart`
- [x] 5.9 Criar `features/auth/presentation/notifiers/auth_notifier.dart` — AuthState com isLoading/error
- [x] 5.10 Migrar screens: landing, login, otp, user_information → ConsumerStatefulWidget
- [x] 5.11 Deletar contracts e presenters de auth (login, otp, user_info) + views antigas
- [x] 5.12 Rodar `flutter analyze` — zero erros
- [x] 5.13 Commit: "feat: auth feature completa — domain, data e presentation"

### PASSO 6: Feature Groups [STATUS: CONCLUIDO]

Migrar chat em grupo para Clean Architecture.

- [x] 6.1 Criar `features/groups/domain/entities/group_entity.dart`
- [x] 6.2 Criar `features/groups/domain/repositories/group_repository.dart` (abstract com Either)
- [x] 6.3 Criar `features/groups/domain/usecases/` — get_groups, create_group, send_group_message
- [x] 6.4 Criar `features/groups/data/models/group_model.dart` — extends entity
- [x] 6.5 Criar `features/groups/data/datasources/` — GroupLocalDataSourceImpl mock + GroupRemoteDataSource stub
- [x] 6.6 Criar `features/groups/data/repositories/group_repository_impl.dart`
- [x] 6.7 Criar `features/groups/presentation/providers/group_providers.dart`
- [x] 6.8 Criar `features/groups/presentation/notifiers/groups_notifier.dart` — AsyncValue + createGroup
- [x] 6.9 Migrar screens e widgets: create_group (ConsumerStatefulWidget), groups_list (ConsumerWidget), select_contacts_group
- [x] 6.10 Deletar contracts, presenters e views antigas de groups
- [x] 6.11 Rodar `flutter analyze` — zero erros
- [x] 6.12 Commit: "feat: groups feature completa — domain, data e presentation"

### PASSO 7: Feature Status [STATUS: CONCLUIDO]

Migrar status/stories para Clean Architecture.

- [x] 7.1 Criar `features/status/domain/entities/status_entity.dart`
- [x] 7.2 Criar `features/status/domain/repositories/status_repository.dart` (abstract com Either)
- [x] 7.3 Criar `features/status/domain/usecases/get_status_contacts.dart`
- [x] 7.4 Criar `features/status/data/models/status_model.dart` — extends entity
- [x] 7.5 Criar `features/status/data/datasources/` — StatusLocalDataSourceImpl (mock 4 contatos) + stub
- [x] 7.6 Criar `features/status/data/repositories/status_repository_impl.dart`
- [x] 7.7 Criar `features/status/presentation/providers/status_providers.dart`
- [x] 7.8 Criar `features/status/presentation/notifiers/status_notifier.dart` — AsyncValue
- [x] 7.9 Migrar screens: status_contacts (ConsumerWidget), status_screen (usa StatusEntity)
- [x] 7.10 Deletar contracts, presenters e views antigas de status
- [x] 7.11 Rodar `flutter analyze` — zero erros
- [x] 7.12 Commit: "feat: status feature completa — domain, data e presentation"

### PASSO 8: Feature Contacts [STATUS: CONCLUIDO]

Migrar selecao de contatos para Clean Architecture.

- [x] 8.1 Criar `features/contacts/domain/entities/contact_entity.dart`
- [x] 8.2 Criar `features/contacts/domain/repositories/contact_repository.dart` (abstract com Either)
- [x] 8.3 Criar `features/contacts/domain/usecases/get_contacts.dart` e `search_contacts.dart`
- [x] 8.4 Criar `features/contacts/data/datasources/contact_local_data_source.dart` — mock 9 contatos
- [x] 8.5 Criar `features/contacts/data/datasources/contact_remote_data_source.dart` — stub
- [x] 8.6 Criar `features/contacts/data/repositories/contact_repository_impl.dart`
- [x] 8.7 Criar `features/contacts/presentation/providers/contact_providers.dart`
- [x] 8.8 Criar `features/contacts/presentation/notifiers/contacts_notifier.dart` — AsyncValue + search
- [x] 8.9 Migrar screen: select_contacts_screen (ConsumerStatefulWidget)
- [x] 8.10 Atualizar select_contacts_group para usar contact providers
- [x] 8.11 Deletar contracts, presenters e views de contacts
- [x] 8.12 Rodar `flutter analyze` — zero erros

### PASSO 9: Feature Settings [STATUS: CONCLUIDO]

Migrar tela de design/tema (usa theme provider do core).

- [x] 9.1 Migrar `design_settings_screen.dart` → ConsumerWidget com ref.watch(themeProvider)
- [x] 9.2 Migrar `color_picker_tile.dart` e `font_picker_tile.dart` → `features/settings/presentation/widgets/`
- [x] 9.3 Atualizar router.dart e mobile_layout_screen.dart com novos imports
- [x] 9.4 Deletar contract, presenter e views de design_settings
- [x] 9.5 Rodar `flutter analyze` — zero erros
- [x] 9.6 Commit: "feat: contacts e settings features — Clean Architecture completa"

### PASSO 10: Limpeza Final [STATUS: PENDENTE]

Remover codigo legado e verificar integridade.

- [ ] 10.1 Deletar pasta `contracts/` inteira (deve estar vazia)
- [ ] 10.2 Deletar pasta `presenters/` inteira (deve estar vazia)
- [ ] 10.3 Deletar pasta `services/` inteira
- [ ] 10.4 Deletar pasta `models/` inteira (tudo migrado para features)
- [ ] 10.5 Deletar pasta `views/` inteira (tudo migrado para features)
- [ ] 10.6 Deletar pasta `utils/` inteira (tudo migrado para core)
- [ ] 10.7 Verificar que `router.dart` usa imports corretos
- [ ] 10.8 Verificar que `main.dart` usa ProviderScope
- [ ] 10.9 Rodar `flutter analyze` — zero erros
- [ ] 10.10 Testar manualmente todas as telas
- [ ] 10.11 Commit: "refactor: limpeza final — remover codigo legado MVP"

### PASSO 11: Documentacao [STATUS: PENDENTE]

- [ ] 11.1 Atualizar ARQUITETURA.md (ja feito no inicio)
- [ ] 11.2 Atualizar PLANO_PROJETO.md com nova arquitetura
- [ ] 11.3 Atualizar MEMORY.md com novo status
- [ ] 11.4 Commit: "docs: atualizar documentacao para Clean Architecture"

---

## Estrutura Final Esperada

```
lib/
├── main.dart                                    # ProviderScope + ConsumerWidget
├── router.dart                                  # Rotas centralizadas
├── firebase_options.dart
│
├── core/
│   ├── error/
│   │   ├── failures.dart                        # ServerFailure, CacheFailure, etc.
│   │   └── exceptions.dart                      # ServerException, CacheException
│   ├── usecases/
│   │   └── usecase.dart                         # UseCase<Type, Params> abstrato
│   ├── providers/
│   │   └── core_providers.dart                  # Firebase, SharedPrefs, Network
│   ├── theme/
│   │   ├── app_theme_model.dart                 # Modelo de tema com presets
│   │   └── theme_provider.dart                  # Riverpod provider para tema global
│   ├── utils/
│   │   ├── colors.dart
│   │   ├── utils.dart
│   │   ├── mock_profile_pics.dart
│   │   └── message_reply.dart
│   ├── enums/
│   │   └── message_enum.dart
│   └── widgets/
│       ├── custom_button.dart
│       ├── error.dart
│       ├── loader.dart
│       └── profile_avatar.dart
│
├── features/
│   ├── auth/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart         # ABSTRACT
│   │   │   └── usecases/
│   │   │       ├── sign_in_with_phone.dart
│   │   │       ├── verify_otp.dart
│   │   │       └── save_user_data.dart
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── user_model.dart
│   │   │   ├── datasources/
│   │   │   │   ├── auth_remote_data_source.dart
│   │   │   │   └── auth_local_data_source.dart
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── auth_providers.dart
│   │       ├── notifiers/
│   │       │   └── auth_notifier.dart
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
│   │   │   │   └── chat_repository.dart         # ABSTRACT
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
│   │   │   │   ├── chat_local_data_source.dart
│   │   │   │   └── chat_remote_data_source.dart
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
│   │   │   │   └── group_repository.dart        # ABSTRACT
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
│   │   │   │   └── contact_repository.dart      # ABSTRACT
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
│   │   │   │   └── status_repository.dart       # ABSTRACT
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

## Regras da Migracao

1. **Uma feature por vez** — o app deve compilar e funcionar apos cada passo
2. **Ambas arquiteturas coexistem** — telas ja migradas usam Clean, as demais ainda usam MVP
3. **Commit apos cada passo** — se der problema, temos rollback facil
4. **flutter analyze apos cada passo** — zero erros antes de seguir
5. **Domain layer NUNCA importa Flutter** — apenas Dart puro + fpdart
6. **Dependency Rule** — dependencias so apontam para dentro (Presentation → Domain ← Data)

---

## Historico de Progresso

| Data | Passo | Descricao |
|------|-------|-----------|
| 2026-02-12 | Planejamento | Plano de migracao criado |
| 2026-02-12 | Passo 0 | Branch criada, flutter_riverpod e fpdart adicionados |
| 2026-02-12 | Passo 1 | Core criado: error/, usecases/, providers/, theme/, utils/, enums/, widgets/. Imports atualizados em 32 arquivos. main.dart com ProviderScope. |
| 2026-02-12 | Passo 2 | Chat domain: MessageEntity, ChatContactEntity, abstract ChatRepository com Either, 4 use cases |
| 2026-02-12 | Passo 3 | Chat data: MessageModel, ChatContactModel, ChatLocalDataSourceImpl com mock data, ChatRemoteDataSource stub, ChatRepositoryImpl com Either |
| 2026-02-12 | Passo 4 | Chat presentation: chat_providers (DI wiring), ContactsNotifier (AsyncValue), ChatNotifier (family), 2 screens migradas (ConsumerWidget/ConsumerStatefulWidget), 8 widgets migrados, contracts/presenters deletados |
| 2026-02-12 | Passo 5 | Auth completa: UserEntity, abstract AuthRepository, 3 use cases, UserModel, AuthLocalDataSourceImpl (mock), AuthNotifier com AuthState, 4 screens migradas para ConsumerStatefulWidget, contracts/presenters deletados |
| 2026-02-12 | Passo 6 | Groups completa: GroupEntity, abstract GroupRepository, 3 use cases, GroupModel, GroupLocalDataSourceImpl, GroupsNotifier (AsyncValue + createGroup), create_group_screen (ConsumerStatefulWidget), groups_list (ConsumerWidget), select_contacts_group |
| 2026-02-12 | Passo 7 | Status completa: StatusEntity, abstract StatusRepository, GetStatusContacts use case, StatusModel, StatusLocalDataSourceImpl (mock 4 contatos), StatusNotifier (AsyncValue), status_contacts (ConsumerWidget), status_screen (usa StatusEntity) |
| 2026-02-12 | Passo 8-9 | Contacts completa: ContactEntity, abstract ContactRepository, GetContacts/SearchContacts use cases, ContactLocalDataSourceImpl (9 mock), SelectContactsNotifier (AsyncValue + search), select_contacts_screen (ConsumerStatefulWidget), select_contacts_group migrado. Settings: DesignSettingsScreen migrado para ConsumerWidget com themeProvider, ColorPickerTile/FontPickerTile movidos, DesignSettingsPresenter/ThemeService eliminados |

---

## Notas

- O projeto esta em modo **offline-first** — Firebase desativado
- Os mock data dos repositories atuais vao virar `LocalDataSource` na nova arquitetura
- Quando Firebase for reativado, basta criar `RemoteDataSource` real e atualizar o `RepositoryImpl`
- `fpdart` e usado para `Either<Failure, T>` nos retornos de repositories e use cases
- `flutter_riverpod` serve como state management E dependency injection
