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
      home: MenuTela(),
    );
  }
}

class MenuTela extends StatelessWidget {
  const MenuTela({super.key});

  Widget item(IconData icone, String texto) {
    return ListTile(
      leading: Icon(icone),
      title: Text(texto),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: const Text(
                  "Menu",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),
              ),

              item(Icons.home, "Início"),
              item(Icons.search, "Explorar"),
              item(Icons.favorite_border, "Favoritos"),
              item(Icons.message_outlined, "Mensagens"),
              item(Icons.settings, "Configurações"),

              const Divider(),

              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text("Sair"),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}