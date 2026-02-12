class ContactEntity {
  final String name;
  final String phoneNumber;
  final String id;
  final String description;

  const ContactEntity({
    required this.name,
    required this.phoneNumber,
    required this.id,
    this.description = '',
  });
}
