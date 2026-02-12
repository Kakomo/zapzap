import 'package:flutter/foundation.dart';
import 'package:zapzap/models/repositories/contact_repository.dart';

class ContactController extends ChangeNotifier {
  final SelectContactRepository _repo = SelectContactRepository();

  List<ContactInfo> get contacts => _repo.getContacts();

  List<ContactInfo> searchContacts(String query) =>
      _repo.searchContacts(query);
}
