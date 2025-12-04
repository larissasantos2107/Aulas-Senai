import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Petshop do Petico 🐾"),
        backgroundColor: Colors.deepPurple,
      ),
      body: const Center(
        child: Text(
          "Bem-vindo ao Petshop do Petico!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
