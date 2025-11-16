import 'package:flutter/material.dart';
import 'contact.dart';
import 'gestion_contacts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // --- Création des contacts de test ---
    GestionContacts gestionnaire = GestionContacts();

    gestionnaire.ajouter(
      Contact(
        "Mbappé",
        "Kylian",
        "kylian.mbappe@gmail.com",
        "0654321890",
        "assets/images/mbappe.png",
      ),
    );
    gestionnaire.ajouter(
      Contact(
        "Zineddine",
        "Zidane",
        "z.zidane@gmail.com",
        "0654321890",
        "assets/images/zidane.png",
      ),
    );
    gestionnaire.ajouter(
      Contact(
        "Beckham",
        "David",
        "beckham@gmail.com",
        "0654321890",
        "assets/images/beckham.png",
      ),
    );
    gestionnaire.ajouter(
      Contact(
        "Cristiano",
        "Ronaldo",
        "ronaldo.lebsir@gmail.com",
        "0654321890",
        "assets/images/ronaldo.png",
      ),
    );
    gestionnaire.ajouter(
      Contact(
        "Ronaldo",
        "Nazario",
        "ronaldo@gmail.com",
        "0654321890",
        "assets/images/ronaldo1.png",
      ),
    );

    gestionnaire.ajouter(
      Contact(
        "Benzema",
        "Karim",
        "karim.benzema@gmail.com",
        "0654321890",
        "assets/images/benzema.png",
      ),
    );

    gestionnaire.ajouter(
      Contact(
        "messi",
        "lionel",
        "messi@gmail.com",
        "0654321890",
        "assets/images/messi.png",
      ),
    );

    // --- Lancement de l'application ---
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion des Contacts',
      home: ListeContacts(gestionnaire.getTous()),
    );
  }
}

// ----------------------------------------------------
//  Écran principal : Liste des contacts
// ----------------------------------------------------
class ListeContacts extends StatelessWidget {
  final List<Contact> gestionnaire;

  const ListeContacts(this.gestionnaire, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des Contacts"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: gestionnaire.length,
        itemBuilder: (context, index) {
          final c = gestionnaire[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            elevation: 3,
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(c.photo),
                radius: 25,
              ),
              title: Text(
                "${c.prenom} ${c.nom}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("${c.email}\n${c.telephone}"),
              isThreeLine: true,

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailContact(contact: c),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ----------------------------------------------------
//  Écran de détails d’un contact
// ----------------------------------------------------
class DetailContact extends StatelessWidget {
  final Contact contact;

  const DetailContact({required this.contact, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${contact.prenom} ${contact.nom}"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(contact.photo),
              radius: 60,
            ),
            SizedBox(height: 20),
            Text(
              "${contact.prenom} ${contact.nom}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(contact.email, style: const TextStyle(fontSize: 16)),
            SizedBox(height: 5),
            Text(contact.telephone, style: const TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
              label: Text("Retour"),
            ),
          ],
        ),
      ),
    );
  }
}
