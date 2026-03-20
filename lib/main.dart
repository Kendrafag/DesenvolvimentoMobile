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
      home: TelaJogo(),
    );
  }
}

class TelaJogo extends StatelessWidget {
  const TelaJogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Pedra,Papel, Tesoura", style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        ),
        centerTitle: false, //deixa o texto na esquerda
      ),

      body: Column(
        children: [
          SizedBox(height: 60),
          Center(
            child: Image.asset('images/padrao.png', width: 150,),
          ),

          const Text(
            "Escolha do APP",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 140),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey[200],
                child: Image.asset('images/pedra.png', width: 100),
              ),
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey[200],
                child: Image.asset('images/papel.png', width: 100),
              ),
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey[200],
                child: Image.asset('images/tesoura.png', width: 100),
              ),
            ],
          ),
        ],
      ),
    );
  }
}