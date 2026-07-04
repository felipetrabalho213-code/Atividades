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
      home: CartaoCredito(),
    );
  }
}

class CartaoCredito extends StatelessWidget {
  const CartaoCredito({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              // Cartão
              Container(
                width: double.infinity,
                height: 180,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [
                      Colors.deepPurple,
                      Colors.purple,
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Banco",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(
                          Icons.credit_card,
                          color: Colors.white,
                        )
                      ],
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      "1234  5678  9012  3456",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        letterSpacing: 2,
                      ),
                    ),

                    const Spacer(),

                    const Text(
                      "Felipe A.buquerque",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Limite disponível",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 5),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "R\$ 2.450,00",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  Column(
                    children: const [
                      CircleAvatar(
                        backgroundColor: Colors.deepPurple,
                        child: Icon(Icons.payment,color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      Text("Pagar"),
                    ],
                  ),

                  Column(
                    children: const [
                      CircleAvatar(
                        backgroundColor: Colors.deepPurple,
                        child: Icon(Icons.receipt,color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      Text("Faturas"),
                    ],
                  ),

                  Column(
                    children: const [
                      CircleAvatar(
                        backgroundColor: Colors.deepPurple,
                        child: Icon(Icons.settings,color: Colors.white),
                      ),
                      SizedBox(height: 8),
                      Text("Config."),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}