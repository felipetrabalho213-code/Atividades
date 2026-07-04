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
      home: ListaTarefas(),
    );
  }
}

class ListaTarefas extends StatelessWidget {
  const ListaTarefas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Minhas Tarefas",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(Icons.add),
                ],
              ),

              const SizedBox(height: 20),

              CheckboxListTile(
                value: true,
                onChanged: (value) {},
                title: const Text("Estudar Flutter"),
                controlAffinity: ListTileControlAffinity.leading,
              ),

              CheckboxListTile(
                value: false,
                onChanged: (value) {},
                title: const Text("Fazer exercícios"),
                controlAffinity: ListTileControlAffinity.leading,
              ),

              CheckboxListTile(
                value: false,
                onChanged: (value) {},
                title: const Text("Ler livro"),
                controlAffinity: ListTileControlAffinity.leading,
              ),

              CheckboxListTile(
                value: false,
                onChanged: (value) {},
                title: const Text("Praticar projeto"),
                controlAffinity: ListTileControlAffinity.leading,
              ),

              CheckboxListTile(
                value: false,
                onChanged: (value) {},
                title: const Text("Descansar"),
                controlAffinity: ListTileControlAffinity.leading,
              ),

              const SizedBox(height: 15),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "2 de 5 concluídas",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const LinearProgressIndicator(
                value: 0.4,
                minHeight: 8,
              ),
            ],
          ),
        ),
      ),
    );
  }
}