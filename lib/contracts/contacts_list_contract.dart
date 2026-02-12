import 'package:zapzap/models/chat_contact.dart';

abstract class ContactsListViewContract {
  void showContacts(List<ChatContact> contacts);
  void navigateToChat(String name, String uid);
}
