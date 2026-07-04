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
      home: Catalogo(),
    );
  }
}

class Catalogo extends StatelessWidget {
  const Catalogo({super.key});

  Widget produto(
      IconData icone, String nome, String preco) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [

            Expanded(
              child: Icon(
                icone,
                size: 60,
              ),
            ),

            Text(
              nome,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(preco),

          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(Icons.shopping_cart),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,

          children: [

            produto(Icons.hiking, "Tênis", "R\$ 199,90"),

            produto(Icons.backpack, "Mochila", "R\$ 129,90"),

            produto(Icons.watch, "Relógio", "R\$ 259,90"),

            produto(Icons.sunny, "Óculos", "R\$ 89,90"),

          ],
        ),
      ),
    );
  }
}