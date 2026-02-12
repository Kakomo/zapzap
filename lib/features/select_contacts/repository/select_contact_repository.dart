import 'package:flutter_riverpod/flutter_riverpod.dart';

class ContactInfo {
  final String name;
  final String phoneNumber;
  final String id;
  final String description;

  const ContactInfo({
    required this.name,
    required this.phoneNumber,
    required this.id,
    this.description = '',
  });
}

const _mockPhoneContacts = [
  ContactInfo(
    name: 'Karl Marx',
    phoneNumber: '+49 30 1818-1883',
    id: 'marx',
    description: 'Alemanha | O Capital',
  ),
  ContactInfo(
    name: 'Vladimir Lenin',
    phoneNumber: '+7 812 1870-1924',
    id: 'lenin',
    description: 'Russia | O Estado e a Revolucao',
  ),
  ContactInfo(
    name: 'Mao Tse-Tung',
    phoneNumber: '+86 10 1893-1976',
    id: 'mao',
    description: 'China | Livro Vermelho',
  ),
  ContactInfo(
    name: 'Abimael Gonzalo',
    phoneNumber: '+51 1 1934-2021',
    id: 'gonzalo',
    description: 'Peru | Pensamento Gonzalo',
  ),
  ContactInfo(
    name: 'Nego Bispo',
    phoneNumber: '+55 86 1959-2023',
    id: 'bispo',
    description: 'Brasil | Colonizacao, Quilombos',
  ),
  ContactInfo(
    name: 'Bell Hooks',
    phoneNumber: '+1 502 1952-2021',
    id: 'hooks',
    description: 'EUA | Ensinando a Transgredir',
  ),
  ContactInfo(
    name: 'Paulo Freire',
    phoneNumber: '+55 81 1921-1997',
    id: 'freire',
    description: 'Brasil | Pedagogia do Oprimido',
  ),
  ContactInfo(
    name: 'Angela Davis',
    phoneNumber: '+1 205 1944-0000',
    id: 'davis',
    description: 'EUA | Abolicionismo',
  ),
  ContactInfo(
    name: 'Lelia Gonzalez',
    phoneNumber: '+55 31 1935-1994',
    id: 'lelia',
    description: 'Brasil | Amefricanidade',
  ),
];

class SelectContactRepository {
  List<ContactInfo> getContacts() {
    return _mockPhoneContacts;
  }

  List<ContactInfo> searchContacts(String query) {
    if (query.isEmpty) return _mockPhoneContacts;
    final lower = query.toLowerCase();
    return _mockPhoneContacts
        .where((c) =>
            c.name.toLowerCase().contains(lower) ||
            c.phoneNumber.contains(query))
        .toList();
  }
}

final selectContactRepositoryProvider =
    Provider((ref) => SelectContactRepository());
