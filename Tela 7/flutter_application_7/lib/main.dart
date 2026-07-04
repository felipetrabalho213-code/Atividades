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
      home: ClimaAtual(),
    );
  }
}

class ClimaAtual extends StatelessWidget {
  const ClimaAtual({super.key});

  Widget dia(String nome, String icone, String temp) {
    return Column(
      children: [
        Text(
          nome,
          style: const TextStyle(color: Colors.white),
        ),
        const SizedBox(height: 5),
        Text(
          icone,
          style: const TextStyle(fontSize: 22),
        ),
        const SizedBox(height: 5),
        Text(
          temp,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          height: 560,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [
                Colors.blue,
                Colors.lightBlueAccent,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),

                const Text(
                  "São Paulo, SP",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "26°",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 70,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Text(
                  "Ensolarado",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),

                const SizedBox(height: 20),

                const Icon(
                  Icons.wb_sunny,
                  color: Colors.yellow,
                  size: 70,
                ),

                const Spacer(),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    dia("Seg", "🌦", "27°"),
                    dia("Ter", "☀", "24°"),
                    dia("Qua", "🌧", "22°"),
                  ],
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}