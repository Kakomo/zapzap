import 'package:zapzap/features/contacts/domain/entities/contact_entity.dart';

abstract class ContactLocalDataSource {
  List<ContactEntity> getContacts();
  List<ContactEntity> searchContacts(String query);
}

class ContactLocalDataSourceImpl implements ContactLocalDataSource {
  static const _mockContacts = [
    ContactEntity(
      name: 'Karl Marx',
      phoneNumber: '+49 30 1818-1883',
      id: 'marx',
      description: 'Alemanha | O Capital',
    ),
    ContactEntity(
      name: 'Vladimir Lenin',
      phoneNumber: '+7 812 1870-1924',
      id: 'lenin',
      description: 'Russia | O Estado e a Revolucao',
    ),
    ContactEntity(
      name: 'Mao Tse-Tung',
      phoneNumber: '+86 10 1893-1976',
      id: 'mao',
      description: 'China | Livro Vermelho',
    ),
    ContactEntity(
      name: 'Abimael Gonzalo',
      phoneNumber: '+51 1 1934-2021',
      id: 'gonzalo',
      description: 'Peru | Pensamento Gonzalo',
    ),
    ContactEntity(
      name: 'Nego Bispo',
      phoneNumber: '+55 86 1959-2023',
      id: 'bispo',
      description: 'Brasil | Colonizacao, Quilombos',
    ),
    ContactEntity(
      name: 'Bell Hooks',
      phoneNumber: '+1 502 1952-2021',
      id: 'hooks',
      description: 'EUA | Ensinando a Transgredir',
    ),
    ContactEntity(
      name: 'Paulo Freire',
      phoneNumber: '+55 81 1921-1997',
      id: 'freire',
      description: 'Brasil | Pedagogia do Oprimido',
    ),
    ContactEntity(
      name: 'Angela Davis',
      phoneNumber: '+1 205 1944-0000',
      id: 'davis',
      description: 'EUA | Abolicionismo',
    ),
    ContactEntity(
      name: 'Lelia Gonzalez',
      phoneNumber: '+55 31 1935-1994',
      id: 'lelia',
      description: 'Brasil | Amefricanidade',
    ),
  ];

  @override
  List<ContactEntity> getContacts() {
    return _mockContacts;
  }

  @override
  List<ContactEntity> searchContacts(String query) {
    if (query.isEmpty) return _mockContacts;
    final lower = query.toLowerCase();
    return _mockContacts
        .where((c) =>
            c.name.toLowerCase().contains(lower) ||
            c.phoneNumber.contains(query))
        .toList();
  }
}
