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
      home: GaleriaFotos(),
    );
  }
}

class GaleriaFotos extends StatelessWidget {
  const GaleriaFotos({super.key});

  Widget foto(IconData icone, Color cor) {
    return Container(
      decoration: BoxDecoration(
        color: cor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Icon(
          icone,
          color: Colors.white,
          size: 50,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Minhas Fotos"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            foto(Icons.landscape, Colors.green),
            foto(Icons.beach_access, Colors.blue),
            foto(Icons.nightlight, Colors.indigo),
            foto(Icons.park, Colors.teal),
          ],
        ),
      ),
    );
  }
}