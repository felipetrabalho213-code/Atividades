import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FeedNoticias(),
    );
  }
}

class FeedNoticias extends StatelessWidget {
  const FeedNoticias({super.key});

  Widget noticia(
      IconData icone, String titulo, String texto, String tempo) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade100,
          child: Icon(icone, color: Colors.blue),
        ),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(texto),
            const SizedBox(height: 4),
            Text(
              tempo,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notícias"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(Icons.filter_list),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [

          noticia(
            Icons.computer,
            "Tecnologia",
            "Avanços em IA transformam o mundo.",
            "2h atrás",
          ),

          noticia(
            Icons.public,
            "Ciência",
            "Nova descoberta sobre Marte.",
            "5h atrás",
          ),

          noticia(
            Icons.sports_soccer,
            "Esportes",
            "Time conquista título importante.",
            "1 dia atrás",
          ),
        ],
      ),
    );
  }
}