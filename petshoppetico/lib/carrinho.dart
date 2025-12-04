import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CarrinhoPage extends StatefulWidget {
  const CarrinhoPage({super.key});

  @override
  State<CarrinhoPage> createState() => _CarrinhoPageState();
}

class _CarrinhoPageState extends State<CarrinhoPage> {
  List<String> carrinho = [];

  @override
  void initState() {
    super.initState();
    carregarCarrinho();
  }

  void carregarCarrinho() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      carrinho = prefs.getStringList("carrinho") ?? [];
    });
  }

  void removerItem(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    setState(() {
      carrinho.removeAt(index);
    });

    prefs.setStringList("carrinho", carrinho);
  }

  void limparCarrinho() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    setState(() {
      carrinho.clear();
    });

    prefs.setStringList("carrinho", []);
  }

  void finalizarCompra() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirmar Compra"),
        content: const Text("Deseja finalizar sua compra?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              // LIMPAR CARRINHO
              setState(() {
                carrinho.clear();
              });
              prefs.setStringList("carrinho", []);

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Compra finalizada com sucesso! 🐾"),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text("Finalizar"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Carrinho"),
        backgroundColor: const Color.fromARGB(255, 75, 184, 235),
      ),
      body: carrinho.isEmpty
          ? const Center(
              child: Text(
                "Seu carrinho está vazio 🐶",
                style: TextStyle(fontSize: 20, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: carrinho.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                    title: Text(
                      carrinho[index],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => removerItem(index),
                    ),
                  ),
                );
              },
            ),

      bottomNavigationBar: carrinho.isEmpty
          ? null
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: finalizarCompra,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.all(16),
                      ),
                      child: const Text(
                        "Finalizar Compra",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: limparCarrinho,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.all(16),
                      ),
                      child: const Text(
                        "Limpar",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
