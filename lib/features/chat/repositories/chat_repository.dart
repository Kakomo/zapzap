import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:zapzap/common/enums/message_enum.dart';
import 'package:zapzap/common/utils/mock_profile_pics.dart';
import 'package:zapzap/models/chat_contact.dart';
import 'package:zapzap/models/message.dart';

const _currentUserId = 'me';
const _uuid = Uuid();

final _mockContacts = [
  ChatContact(
    name: 'Karl Marx',
    profilePic: mockProfilePics['marx'] ?? '',
    contactId: 'marx',
    timeSent: DateTime.now().subtract(const Duration(minutes: 3)),
    lastMessage: 'A historia de toda sociedade ate hoje e a historia da luta de classes.',
  ),
  ChatContact(
    name: 'Paulo Freire',
    profilePic: mockProfilePics['freire'] ?? '',
    contactId: 'freire',
    timeSent: DateTime.now().subtract(const Duration(minutes: 20)),
    lastMessage: 'Ninguem educa ninguem, ninguem educa a si mesmo, os homens se educam entre si.',
  ),
  ChatContact(
    name: 'Angela Davis',
    profilePic: mockProfilePics['davis'] ?? '',
    contactId: 'davis',
    timeSent: DateTime.now().subtract(const Duration(hours: 1)),
    lastMessage: 'Numa sociedade racista nao basta nao ser racista, e preciso ser antirracista.',
  ),
  ChatContact(
    name: 'Bell Hooks',
    profilePic: mockProfilePics['hooks'] ?? '',
    contactId: 'hooks',
    timeSent: DateTime.now().subtract(const Duration(hours: 2)),
    lastMessage: 'O amor e um ato de coragem, nao de medo.',
  ),
  ChatContact(
    name: 'Nego Bispo',
    profilePic: mockProfilePics['bispo'] ?? '',
    contactId: 'bispo',
    timeSent: DateTime.now().subtract(const Duration(hours: 4)),
    lastMessage: 'Quilombo e confluencia, nao e contrafluxo.',
  ),
  ChatContact(
    name: 'Vladimir Lenin',
    profilePic: mockProfilePics['lenin'] ?? '',
    contactId: 'lenin',
    timeSent: DateTime.now().subtract(const Duration(hours: 6)),
    lastMessage: 'Sem teoria revolucionaria nao ha movimento revolucionario.',
  ),
  ChatContact(
    name: 'Lelia Gonzalez',
    profilePic: mockProfilePics['lelia'] ?? '',
    contactId: 'lelia',
    timeSent: DateTime.now().subtract(const Duration(hours: 12)),
    lastMessage: 'A gente nao nasce negro, a gente se torna negro.',
  ),
];

Message _msg(String senderId, String receiverId, String text, Duration ago) {
  return Message(
    senderId: senderId,
    receiverId: receiverId,
    text: text,
    type: MessageEnum.text,
    timeSent: DateTime.now().subtract(ago),
    messageId: _uuid.v4(),
    isSeen: true,
    repliedMessage: '',
    repliedTo: '',
    repliedMessageType: MessageEnum.text,
  );
}

Map<String, List<Message>> _buildMockMessages() {
  return {
    'marx': [
      _msg('marx', _currentUserId, 'Camarada! Voce ja leu O Capital?', const Duration(hours: 2)),
      _msg(_currentUserId, 'marx', 'Estou no capitulo sobre mais-valia!', const Duration(hours: 1, minutes: 50)),
      _msg('marx', _currentUserId, 'Excelente. A mais-valia e o segredo da exploracao capitalista.', const Duration(hours: 1, minutes: 40)),
      _msg(_currentUserId, 'marx', 'Como assim os meios de producao geram alienacao?', const Duration(hours: 1, minutes: 30)),
      _msg('marx', _currentUserId, 'O trabalhador nao se reconhece no produto do seu trabalho. Ele se torna uma mercadoria.', const Duration(hours: 1, minutes: 20)),
      _msg(_currentUserId, 'marx', 'Materialismo historico explica isso?', const Duration(minutes: 10)),
      _msg('marx', _currentUserId, 'A historia de toda sociedade ate hoje e a historia da luta de classes.', const Duration(minutes: 3)),
    ],
    'freire': [
      _msg('freire', _currentUserId, 'Boa noite, companheiro! Como vai a pratica educativa?', const Duration(hours: 3)),
      _msg(_currentUserId, 'freire', 'Tentando aplicar o dialogo na sala de aula, professor!', const Duration(hours: 2, minutes: 50)),
      _msg('freire', _currentUserId, 'Otimo! Educacao bancaria so deposita conhecimento. O dialogo liberta.', const Duration(hours: 2, minutes: 40)),
      _msg(_currentUserId, 'freire', 'O que e a praxis pra voce?', const Duration(hours: 2, minutes: 30)),
      _msg('freire', _currentUserId, 'Praxis e reflexao e acao sobre o mundo para transforma-lo. Nao existe uma sem a outra.', const Duration(minutes: 30)),
      _msg('freire', _currentUserId, 'Ninguem educa ninguem, ninguem educa a si mesmo, os homens se educam entre si.', const Duration(minutes: 20)),
    ],
    'davis': [
      _msg(_currentUserId, 'davis', 'Angela, o que voce pensa sobre o sistema prisional?', const Duration(hours: 5)),
      _msg('davis', _currentUserId, 'As prisoes nao desaparecem os problemas sociais, elas desaparecem seres humanos.', const Duration(hours: 4, minutes: 50)),
      _msg(_currentUserId, 'davis', 'E sobre interseccionalidade?', const Duration(hours: 4, minutes: 40)),
      _msg('davis', _currentUserId, 'Raca, genero e classe estao entrelocados. Nao da pra lutar contra um sem os outros.', const Duration(hours: 2)),
      _msg('davis', _currentUserId, 'Numa sociedade racista nao basta nao ser racista, e preciso ser antirracista.', const Duration(hours: 1)),
    ],
    'hooks': [
      _msg('hooks', _currentUserId, 'Oi! Voce leu Ensinando a Transgredir?', const Duration(hours: 6)),
      _msg(_currentUserId, 'hooks', 'Sim! Amei a parte sobre pedagogia engajada!', const Duration(hours: 5, minutes: 50)),
      _msg('hooks', _currentUserId, 'A sala de aula deve ser um lugar de entusiasmo, nunca de tedio.', const Duration(hours: 5, minutes: 40)),
      _msg(_currentUserId, 'hooks', 'E sobre o amor como pratica politica?', const Duration(hours: 3)),
      _msg('hooks', _currentUserId, 'O amor e um ato de coragem, nao de medo.', const Duration(hours: 2)),
    ],
    'bispo': [
      _msg('bispo', _currentUserId, 'Salve! Voce conhece a ideia de confluencia?', const Duration(hours: 8)),
      _msg(_currentUserId, 'bispo', 'Me explica melhor, Bispo!', const Duration(hours: 7, minutes: 50)),
      _msg('bispo', _currentUserId, 'Confluencia e quando os rios se encontram e formam algo novo, sem que um engula o outro.', const Duration(hours: 7, minutes: 40)),
      _msg('bispo', _currentUserId, 'Ja o colonialismo e contrafluxo. Ele quer dominar, nao confluir.', const Duration(hours: 7)),
      _msg(_currentUserId, 'bispo', 'E o quilombo?', const Duration(hours: 5)),
      _msg('bispo', _currentUserId, 'Quilombo e confluencia, nao e contrafluxo.', const Duration(hours: 4)),
    ],
    'lenin': [
      _msg(_currentUserId, 'lenin', 'Lenin, como organizar a revolucao?', const Duration(hours: 10)),
      _msg('lenin', _currentUserId, 'E preciso um partido de vanguarda, disciplinado e organizado.', const Duration(hours: 9, minutes: 50)),
      _msg(_currentUserId, 'lenin', 'E o imperialismo?', const Duration(hours: 9)),
      _msg('lenin', _currentUserId, 'Imperialismo e a fase superior do capitalismo. Os monopolios dominam o mundo.', const Duration(hours: 8)),
      _msg('lenin', _currentUserId, 'Sem teoria revolucionaria nao ha movimento revolucionario.', const Duration(hours: 6)),
    ],
    'lelia': [
      _msg('lelia', _currentUserId, 'Oi querida! Ja ouviu falar em Amefricanidade?', const Duration(days: 1)),
      _msg(_currentUserId, 'lelia', 'Conte-me mais, Lelia!', const Duration(hours: 23)),
      _msg('lelia', _currentUserId, 'Amefricanidade e reconhecer a experiencia historica comum dos povos africanos nas Americas.', const Duration(hours: 22)),
      _msg('lelia', _currentUserId, 'A favela e o quilombo urbano. Resistencia negra continua viva.', const Duration(hours: 20)),
      _msg(_currentUserId, 'lelia', 'Muito forte!', const Duration(hours: 13)),
      _msg('lelia', _currentUserId, 'A gente nao nasce negro, a gente se torna negro.', const Duration(hours: 12)),
    ],
  };
}

class ChatRepository {
  final List<ChatContact> _contacts;
  final Map<String, List<Message>> _messages;

  ChatRepository()
      : _contacts = List.from(_mockContacts),
        _messages = _buildMockMessages();

  String get currentUserId => _currentUserId;

  List<ChatContact> getContacts() {
    _contacts.sort((a, b) => b.timeSent.compareTo(a.timeSent));
    return List.unmodifiable(_contacts);
  }

  List<Message> getMessages(String contactId) {
    return List.unmodifiable(_messages[contactId] ?? []);
  }

  void sendMessage({
    required String contactId,
    required String contactName,
    required String text,
    required MessageEnum type,
    String repliedMessage = '',
    String repliedTo = '',
    MessageEnum repliedMessageType = MessageEnum.text,
  }) {
    final message = Message(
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
      _contacts[contactIndex] = ChatContact(
        name: _contacts[contactIndex].name,
        profilePic: _contacts[contactIndex].profilePic,
        contactId: contactId,
        timeSent: message.timeSent,
        lastMessage: type == MessageEnum.text ? text : 'Midia',
      );
    } else {
      _contacts.add(ChatContact(
        name: contactName,
        profilePic: '',
        contactId: contactId,
        timeSent: message.timeSent,
        lastMessage: type == MessageEnum.text ? text : 'Midia',
      ));
    }
  }

  void markMessagesSeen(String contactId) {
    final messages = _messages[contactId];
    if (messages == null) return;

    for (var i = 0; i < messages.length; i++) {
      if (!messages[i].isSeen && messages[i].senderId != _currentUserId) {
        _messages[contactId]![i] = Message(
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

final chatRepositoryProvider = Provider((ref) => ChatRepository());
