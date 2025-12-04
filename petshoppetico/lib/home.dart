import 'package:flutter/material.dart';
import 'package:petshoppetico/produtos.dart';
import 'package:petshoppetico/servicos.dart';
import 'package:petshoppetico/carrinho.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Petshop do Petico 🐾"),
        backgroundColor: const Color.fromARGB(255, 131, 198, 252),
        centerTitle: true,
      ),

      
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, 
              crossAxisAlignment: CrossAxisAlignment.center, 
              children: [
                const Text(
                  "Menu Principal",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF042A49),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                // -------- PRODUTOS --------
                SizedBox(
                  width: 480,
                  child: _botao(
                    context,
                    emoji: "🐶",
                    titulo: "Produtos",
                    destino: const ProdutosPage(),
                  ),
                ),

                const SizedBox(height: 20),

                // -------- SERVIÇOS --------
                SizedBox(
                  width: 480,
                  child: _botao(
                    context,
                    emoji: "✂️",
                    titulo: "Serviços",
                    destino: const ServicosPage(),
                  ),
                ),

                const SizedBox(height: 20),

                // -------- CARRINHO --------
                SizedBox(
                  width: 480,
                  child: _botao(
                    context,
                    emoji: "🛒",
                    titulo: "Carrinho",
                    destino: const CarrinhoPage(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _botao(
    BuildContext context, {
    required String emoji,
    required String titulo,
    required Widget destino,
  }) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => destino),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 0, 102, 150),
        padding: const EdgeInsets.symmetric(vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: Text(
        "$emoji $titulo",
        style: const TextStyle(
          fontSize: 20,
          color: Colors.white,
        ),
      ),
    );
  }
}
