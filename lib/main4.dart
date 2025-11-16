import 'package:flutter/material.dart';

// ----------------------------------------------------
//  Classe Contact (simple structure de données)
// ----------------------------------------------------
class Contact {
  final String nom;
  final String prenom;
  final String email;
  final String telephone;
  final String photo;

  Contact(this.nom, this.prenom, this.email, this.telephone, this.photo);
}

// ----------------------------------------------------
//  Classe de gestion des contacts en mémoire
// ----------------------------------------------------
class GestionContacts {
  final List<Contact> contacts = [];

  void ajouter(Contact c) {
    contacts.add(c);
  }

  List<Contact> getTous() {
    return contacts;
  }
}

// ----------------------------------------------------
//  MAIN : point d’entrée de l’application
// ----------------------------------------------------
void main() {
  runApp(const MyApp());
}

// ----------------------------------------------------
//  APPLICATION PRINCIPALE (Stateless)
// ----------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Création du gestionnaire et des contacts de départ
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
        "Zidane",
        "Zineddine",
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
        "Ronaldo",
        "Cristiano",
        "ronaldo@gmail.com",
        "0654321890",
        "assets/images/ronaldo.png",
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
        "Messi",
        "Lionel",
        "messi@gmail.com",
        "0654321890",
        "assets/images/messi.png",
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion des Contacts',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ListeContacts(gestionnaire.getTous()),
    );
  }
}

// ----------------------------------------------------
//  PAGE PRINCIPALE : Liste des contacts (Stateful)
// ----------------------------------------------------
class ListeContacts extends StatefulWidget {
  final List<Contact> contactsInitial;

  const ListeContacts(this.contactsInitial, {super.key});

  @override
  State<ListeContacts> createState() => _ListeContactsState();
}

class _ListeContactsState extends State<ListeContacts> {
  late List<Contact> contacts;

  @override
  void initState() {
    super.initState();
    // Copie des contacts reçus
    contacts = List.from(widget.contactsInitial);
  }

  void ajouterContact(Contact c) {
    setState(() {
      contacts.add(c);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des Contacts"),
        backgroundColor: Colors.blue,
      ),

      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, i) {
          final c = contacts[i];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
            elevation: 2,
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

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final nouveau = await Navigator.push<Contact>(
            context,
            MaterialPageRoute(builder: (context) => const AjoutContactPage()),
          );

          if (nouveau != null) {
            ajouterContact(nouveau);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ----------------------------------------------------
//  PAGE D’AJOUT DE CONTACT (Stateful)
// ----------------------------------------------------
class AjoutContactPage extends StatefulWidget {
  const AjoutContactPage({super.key});

  @override
  State<AjoutContactPage> createState() => _AjoutContactPageState();
}

class _AjoutContactPageState extends State<AjoutContactPage> {
  final nomCtrl = TextEditingController();
  final prenomCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final telCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter un contact")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: prenomCtrl,
              decoration: const InputDecoration(labelText: "Prénom"),
            ),
            TextField(
              controller: nomCtrl,
              decoration: const InputDecoration(labelText: "Nom"),
            ),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: telCtrl,
              decoration: const InputDecoration(labelText: "Téléphone"),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                if (nomCtrl.text.isEmpty || prenomCtrl.text.isEmpty) return;

                final c = Contact(
                  nomCtrl.text,
                  prenomCtrl.text,
                  emailCtrl.text,
                  telCtrl.text,
                  "assets/images/default.png",
                );

                Navigator.pop(context, c); // retourne à la liste
              },
              icon: const Icon(Icons.save),
              label: const Text("Enregistrer"),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------
//  PAGE DÉTAIL D’UN CONTACT (Stateless)
// ----------------------------------------------------
class DetailContact extends StatelessWidget {
  final Contact contact;

  const DetailContact({required this.contact, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${contact.prenom} ${contact.nom}")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(contact.photo),
              radius: 60,
            ),
            const SizedBox(height: 20),
            Text(
              "${contact.prenom} ${contact.nom}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(contact.email),
            const SizedBox(height: 5),
            Text(contact.telephone),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text("Retour"),
            ),
          ],
        ),
      ),
    );
  }
}
