import 'package:flutter/material.dart';

void main() {
  runApp(const DemoRebuild());
}

class DemoRebuild extends StatelessWidget {
  const DemoRebuild({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rebuild Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CompteurPage(),
    );
  }
}

class CompteurPage extends StatefulWidget {
  const CompteurPage({super.key});

  @override
  State<CompteurPage> createState() => _CompteurPageState();
}

class _CompteurPageState extends State<CompteurPage> {
  int compteur = 0;

  @override
  Widget build(BuildContext context) {
    print("🔁 Rebuild de toute la page (build appelé)");

    return Scaffold(
      appBar: AppBar(title: const Text("Démo setState & rebuild")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const ZoneFixe(),
          const SizedBox(height: 30),
          Text(
            "Valeur du compteur : $compteur",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                compteur++;
              });
            },
            child: const Text("Incrémenter"),
          ),
        ],
      ),
    );
  }
}

// Widget statique qui ne change jamais
class ZoneFixe extends StatelessWidget {
  const ZoneFixe({super.key});

  @override
  Widget build(BuildContext context) {
    print("✅ ZoneFixe buildée UNE FOIS SEULEMENT");
    return Container(
      color: Colors.amber,
      padding: const EdgeInsets.all(16),
      child: const Text(
        "Je ne change JAMAIS !",
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}
