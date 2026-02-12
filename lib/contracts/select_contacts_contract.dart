import 'package:zapzap/models/repositories/contact_repository.dart';

abstract class SelectContactsViewContract {
  void showContacts(List<ContactInfo> contacts);
  void navigateToChat(String name, String uid);
}
