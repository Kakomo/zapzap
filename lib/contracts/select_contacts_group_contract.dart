import 'package:zapzap/models/repositories/contact_repository.dart';

abstract class SelectContactsGroupViewContract {
  void showContacts(List<ContactInfo> contacts);
  void updateSelection(List<String> selectedIds);
}
