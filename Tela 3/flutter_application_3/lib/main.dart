import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PerfilUsuario(),
    );
  }
}

class PerfilUsuario extends StatelessWidget {
  const PerfilUsuario({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 61, 200, 255),
      body: Center(
        child: Container(
          width: 300,
          decoration: BoxDecoration(
            border: Border.all(color: const Color.fromARGB(255, 25, 29, 245)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              // Cabeçalho
              Container(
                width: double.infinity,
                height: 100,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 61, 3, 221),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
              ),

              Transform.translate(
                offset: const Offset(0, -40),
                child: const CircleAvatar(
                  radius: 40,
                  backgroundColor: Color.fromARGB(255, 230, 7, 7),
                  child: CircleAvatar(
                    radius: 36,
                    child: Icon(
                      Icons.person,
                      size: 45,
                    ),
                  ),
                ),
              ),

              const Text(
                "Maria do bolo",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                "Bolosmaria@email.com",
                style: TextStyle(color: Color.fromARGB(255, 255, 0, 0)),
              ),

              const SizedBox(height: 20),

              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text("1",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Publicações")
                    ],
                  ),
                  Column(
                    children: [
                      Text("999999",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Seguidores")
                    ],
                  ),
                  Column(
                    children: [
                      Text("1",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Seguindo")
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: 220,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Editar Perfil"),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}