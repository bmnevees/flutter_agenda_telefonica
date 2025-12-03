import '../models/contact.dart';

class ContactsRepository {
  ContactsRepository._privateConstructor();
  static final ContactsRepository instance =
      ContactsRepository._privateConstructor();

  final List<Contact> _contatos = [];

  List<Contact> getAll() => List.unmodifiable(_contatos);

  void add(Contact c) => _contatos.add(c);

  void remove(Contact c) => _contatos.remove(c);

  void clear() => _contatos.clear();
}
