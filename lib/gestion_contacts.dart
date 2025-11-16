import 'contact.dart';

class GestionContacts {
  final List<Contact> contacts = [];

  void ajouter(Contact c) {
    contacts.add(c);
  }

  List<Contact> getTous() {
    return contacts;
  }
}
