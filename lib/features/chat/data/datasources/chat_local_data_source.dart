import 'package:uuid/uuid.dart';
import 'package:zapzap/core/enums/message_enum.dart';
import 'package:zapzap/core/utils/mock_profile_pics.dart';
import 'package:zapzap/features/chat/data/models/chat_contact_model.dart';
import 'package:zapzap/features/chat/data/models/message_model.dart';

abstract class ChatLocalDataSource {
  String get currentUserId;
  Future<List<ChatContactModel>> getContacts();
  Future<List<MessageModel>> getMessages(String contactId);
  Future<void> sendMessage({
    required String contactId,
    required String contactName,
    required String text,
    required MessageEnum type,
    String repliedMessage,
    String repliedTo,
    MessageEnum repliedMessageType,
  });
  Future<void> markMessagesSeen(String contactId);
}

class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  static const _currentUserId = 'me';
  static const _uuid = Uuid();

  final List<ChatContactModel> _contacts;
  final Map<String, List<MessageModel>> _messages;

  ChatLocalDataSourceImpl()
      : _contacts = List.from(_mockContacts),
        _messages = _buildMockMessages();

  @override
  String get currentUserId => _currentUserId;

  @override
  Future<List<ChatContactModel>> getContacts() async {
    _contacts.sort((a, b) => b.timeSent.compareTo(a.timeSent));
    return List.unmodifiable(_contacts);
  }

  @override
  Future<List<MessageModel>> getMessages(String contactId) async {
    return List.unmodifiable(_messages[contactId] ?? []);
  }

  @override
  Future<void> sendMessage({
    required String contactId,
    required String contactName,
    required String text,
    required MessageEnum type,
    String repliedMessage = '',
    String repliedTo = '',
    MessageEnum repliedMessageType = MessageEnum.text,
  }) async {
    final message = MessageModel(
      senderId: _currentUserId,
      receiverId: contactId,
      text: text,
      type: type,
      timeSent: DateTime.now(),
      messageId: _uuid.v4(),
      isSeen: false,
      repliedMessage: repliedMessage,
      repliedTo: repliedTo,
      repliedMessageType: repliedMessageType,
    );

    _messages.putIfAbsent(contactId, () => []);
    _messages[contactId]!.add(message);

    final contactIndex = _contacts.indexWhere((c) => c.contactId == contactId);
    if (contactIndex != -1) {
      _contacts[contactIndex] = ChatContactModel(
        name: _contacts[contactIndex].name,
        profilePic: _contacts[contactIndex].profilePic,
        contactId: contactId,
        timeSent: message.timeSent,
        lastMessage: type == MessageEnum.text ? text : 'Midia',
      );
    } else {
      _contacts.add(ChatContactModel(
        name: contactName,
        profilePic: '',
        contactId: contactId,
        timeSent: message.timeSent,
        lastMessage: type == MessageEnum.text ? text : 'Midia',
      ));
    }
  }

  @override
  Future<void> markMessagesSeen(String contactId) async {
    final messages = _messages[contactId];
    if (messages == null) return;

    for (var i = 0; i < messages.length; i++) {
      if (!messages[i].isSeen && messages[i].senderId != _currentUserId) {
        _messages[contactId]![i] = MessageModel(
          senderId: messages[i].senderId,
          receiverId: messages[i].receiverId,
          text: messages[i].text,
          type: messages[i].type,
          timeSent: messages[i].timeSent,
          messageId: messages[i].messageId,
          isSeen: true,
          repliedMessage: messages[i].repliedMessage,
          repliedTo: messages[i].repliedTo,
          repliedMessageType: messages[i].repliedMessageType,
        );
      }
    }
  }
}

// ---------------------------------------------------------------------------
// Mock data
// ---------------------------------------------------------------------------

MessageModel _msg(String senderId, String receiverId, String text, Duration ago) {
  return MessageModel(
    senderId: senderId,
    receiverId: receiverId,
    text: text,
    type: MessageEnum.text,
    timeSent: DateTime.now().subtract(ago),
    messageId: const Uuid().v4(),
    isSeen: true,
    repliedMessage: '',
    repliedTo: '',
    repliedMessageType: MessageEnum.text,
  );
}

final _mockContacts = [
  ChatContactModel(
    name: 'Karl Marx',
    profilePic: mockProfilePics['marx'] ?? '',
    contactId: 'marx',
    timeSent: DateTime.now().subtract(const Duration(minutes: 3)),
    lastMessage: 'A historia de toda sociedade ate hoje e a historia da luta de classes.',
  ),
  ChatContactModel(
    name: 'Paulo Freire',
    profilePic: mockProfilePics['freire'] ?? '',
    contactId: 'freire',
    timeSent: DateTime.now().subtract(const Duration(minutes: 20)),
    lastMessage: 'Ninguem educa ninguem, ninguem educa a si mesmo, os homens se educam entre si.',
  ),
  ChatContactModel(
    name: 'Angela Davis',
    profilePic: mockProfilePics['davis'] ?? '',
    contactId: 'davis',
    timeSent: DateTime.now().subtract(const Duration(hours: 1)),
    lastMessage: 'Numa sociedade racista nao basta nao ser racista, e preciso ser antirracista.',
  ),
  ChatContactModel(
    name: 'Bell Hooks',
    profilePic: mockProfilePics['hooks'] ?? '',
    contactId: 'hooks',
    timeSent: DateTime.now().subtract(const Duration(hours: 2)),
    lastMessage: 'O amor e um ato de coragem, nao de medo.',
  ),
  ChatContactModel(
    name: 'Nego Bispo',
    profilePic: mockProfilePics['bispo'] ?? '',
    contactId: 'bispo',
    timeSent: DateTime.now().subtract(const Duration(hours: 4)),
    lastMessage: 'Quilombo e confluencia, nao e contrafluxo.',
  ),
  ChatContactModel(
    name: 'Vladimir Lenin',
    profilePic: mockProfilePics['lenin'] ?? '',
    contactId: 'lenin',
    timeSent: DateTime.now().subtract(const Duration(hours: 6)),
    lastMessage: 'Sem teoria revolucionaria nao ha movimento revolucionario.',
  ),
  ChatContactModel(
    name: 'Lelia Gonzalez',
    profilePic: mockProfilePics['lelia'] ?? '',
    contactId: 'lelia',
    timeSent: DateTime.now().subtract(const Duration(hours: 12)),
    lastMessage: 'A gente nao nasce negro, a gente se torna negro.',
  ),
];

Map<String, List<MessageModel>> _buildMockMessages() {
  const uid = ChatLocalDataSourceImpl._currentUserId;
  return {
    'marx': [
      _msg('marx', uid, 'Camarada! Voce ja leu O Capital?', const Duration(hours: 2)),
      _msg(uid, 'marx', 'Estou no capitulo sobre mais-valia!', const Duration(hours: 1, minutes: 50)),
      _msg('marx', uid, 'Excelente. A mais-valia e o segredo da exploracao capitalista.', const Duration(hours: 1, minutes: 40)),
      _msg(uid, 'marx', 'Como assim os meios de producao geram alienacao?', const Duration(hours: 1, minutes: 30)),
      _msg('marx', uid, 'O trabalhador nao se reconhece no produto do seu trabalho. Ele se torna uma mercadoria.', const Duration(hours: 1, minutes: 20)),
      _msg(uid, 'marx', 'Materialismo historico explica isso?', const Duration(minutes: 10)),
      _msg('marx', uid, 'A historia de toda sociedade ate hoje e a historia da luta de classes.', const Duration(minutes: 3)),
    ],
    'freire': [
      _msg('freire', uid, 'Boa noite, companheiro! Como vai a pratica educativa?', const Duration(hours: 3)),
      _msg(uid, 'freire', 'Tentando aplicar o dialogo na sala de aula, professor!', const Duration(hours: 2, minutes: 50)),
      _msg('freire', uid, 'Otimo! Educacao bancaria so deposita conhecimento. O dialogo liberta.', const Duration(hours: 2, minutes: 40)),
      _msg(uid, 'freire', 'O que e a praxis pra voce?', const Duration(hours: 2, minutes: 30)),
      _msg('freire', uid, 'Praxis e reflexao e acao sobre o mundo para transforma-lo. Nao existe uma sem a outra.', const Duration(minutes: 30)),
      _msg('freire', uid, 'Ninguem educa ninguem, ninguem educa a si mesmo, os homens se educam entre si.', const Duration(minutes: 20)),
    ],
    'davis': [
      _msg(uid, 'davis', 'Angela, o que voce pensa sobre o sistema prisional?', const Duration(hours: 5)),
      _msg('davis', uid, 'As prisoes nao desaparecem os problemas sociais, elas desaparecem seres humanos.', const Duration(hours: 4, minutes: 50)),
      _msg(uid, 'davis', 'E sobre interseccionalidade?', const Duration(hours: 4, minutes: 40)),
      _msg('davis', uid, 'Raca, genero e classe estao entrelocados. Nao da pra lutar contra um sem os outros.', const Duration(hours: 2)),
      _msg('davis', uid, 'Numa sociedade racista nao basta nao ser racista, e preciso ser antirracista.', const Duration(hours: 1)),
    ],
    'hooks': [
      _msg('hooks', uid, 'Oi! Voce leu Ensinando a Transgredir?', const Duration(hours: 6)),
      _msg(uid, 'hooks', 'Sim! Amei a parte sobre pedagogia engajada!', const Duration(hours: 5, minutes: 50)),
      _msg('hooks', uid, 'A sala de aula deve ser um lugar de entusiasmo, nunca de tedio.', const Duration(hours: 5, minutes: 40)),
      _msg(uid, 'hooks', 'E sobre o amor como pratica politica?', const Duration(hours: 3)),
      _msg('hooks', uid, 'O amor e um ato de coragem, nao de medo.', const Duration(hours: 2)),
    ],
    'bispo': [
      _msg('bispo', uid, 'Salve! Voce conhece a ideia de confluencia?', const Duration(hours: 8)),
      _msg(uid, 'bispo', 'Me explica melhor, Bispo!', const Duration(hours: 7, minutes: 50)),
      _msg('bispo', uid, 'Confluencia e quando os rios se encontram e formam algo novo, sem que um engula o outro.', const Duration(hours: 7, minutes: 40)),
      _msg('bispo', uid, 'Ja o colonialismo e contrafluxo. Ele quer dominar, nao confluir.', const Duration(hours: 7)),
      _msg(uid, 'bispo', 'E o quilombo?', const Duration(hours: 5)),
      _msg('bispo', uid, 'Quilombo e confluencia, nao e contrafluxo.', const Duration(hours: 4)),
    ],
    'lenin': [
      _msg(uid, 'lenin', 'Lenin, como organizar a revolucao?', const Duration(hours: 10)),
      _msg('lenin', uid, 'E preciso um partido de vanguarda, disciplinado e organizado.', const Duration(hours: 9, minutes: 50)),
      _msg(uid, 'lenin', 'E o imperialismo?', const Duration(hours: 9)),
      _msg('lenin', uid, 'Imperialismo e a fase superior do capitalismo. Os monopolios dominam o mundo.', const Duration(hours: 8)),
      _msg('lenin', uid, 'Sem teoria revolucionaria nao ha movimento revolucionario.', const Duration(hours: 6)),
    ],
    'lelia': [
      _msg('lelia', uid, 'Oi querida! Ja ouviu falar em Amefricanidade?', const Duration(days: 1)),
      _msg(uid, 'lelia', 'Conte-me mais, Lelia!', const Duration(hours: 23)),
      _msg('lelia', uid, 'Amefricanidade e reconhecer a experiencia historica comum dos povos africanos nas Americas.', const Duration(hours: 22)),
      _msg('lelia', uid, 'A favela e o quilombo urbano. Resistencia negra continua viva.', const Duration(hours: 20)),
      _msg(uid, 'lelia', 'Muito forte!', const Duration(hours: 13)),
      _msg('lelia', uid, 'A gente nao nasce negro, a gente se torna negro.', const Duration(hours: 12)),
    ],
  };
}
