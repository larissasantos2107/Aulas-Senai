import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProdutosPage extends StatefulWidget {
  const ProdutosPage({super.key});

  @override
  State<ProdutosPage> createState() => _ProdutosPageState();
}

class _ProdutosPageState extends State<ProdutosPage> {
  Map<String, TextEditingController> controladores = {};
  List<DocumentSnapshot>? values;
  List<String> carrinho = [];

  final TextEditingController nomeNovo = TextEditingController();

  @override
  void initState() {
    super.initState();
    carregarCarrinho();
    getValues();
  }

  void carregarCarrinho() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      carrinho = prefs.getStringList("carrinho") ?? [];
    });
  }

  void adicionarCarrinho(String produto) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      carrinho.add(produto);
    });
    prefs.setStringList("carrinho", carrinho);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("$produto adicionado ao carrinho!"),
        backgroundColor: const Color(0xFF4BB4DE),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void getValues() {
    FirebaseFirestore.instance.collection("produtos").snapshots().listen(
      (snapshot) {
        final data = snapshot.docs;
        setState(() {
          values = data;
          for (var doc in data) {
            controladores[doc.id] =
                TextEditingController(text: doc["nome"] ?? "");
          }
        });
      },
    );
  }

  Future<void> cadastrarProduto() async {
    if (nomeNovo.text.trim().isEmpty) return;
    await FirebaseFirestore.instance.collection("produtos").add({
      "nome": nomeNovo.text,
    });
    nomeNovo.clear();
  }

  Future<void> atualizarProduto(String id) async {
    await FirebaseFirestore.instance.collection("produtos").doc(id).update({
      "nome": controladores[id]!.text,
    });
  }

  Future<void> deletarProduto(String id) async {
    await FirebaseFirestore.instance.collection("produtos").doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Produtos"),
        backgroundColor: const Color(0xFF90C6F1),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: SizedBox(
                  width: 500,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      TextField(
                        controller: nomeNovo,
                        decoration: InputDecoration(
                          labelText: "Nome do novo produto",
                          labelStyle:
                              const TextStyle(color: Color(0xFF042A49)),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xFF9FE2FF)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xFF4BB4DE)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: cadastrarProduto,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4BB4DE),
                          
                        ),
                        
                        child: const Text("Cadastrar Produto"),
                        
                      ),
                       const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),

            Expanded(
              child: values == null
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: values!.length,
                      itemBuilder: (context, index) {
                        final item = values![index];
                        String nomeAtual = item["nome"] ?? "";

                        return Center(
                          child: SizedBox(
                            width: 500,
                            child: Card(
                              elevation: 4,
                              margin: const EdgeInsets.only(bottom: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Produto: $nomeAtual",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF042A49),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 10),

                                    SizedBox(
                                      width: 300,
                                      child: TextField(
                                        controller:
                                            controladores[item.id],
                                        decoration: InputDecoration(
                                          labelText:
                                              "Editar nome do produto",
                                          labelStyle: const TextStyle(
                                              color: Color.fromARGB(255, 113, 176, 228)),
                                          focusedBorder:
                                              OutlineInputBorder(
                                            borderSide: const BorderSide(
                                                color: Color(0xFF9FE2FF)),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          enabledBorder:
                                              OutlineInputBorder(
                                            borderSide: const BorderSide(
                                                color: Color(0xFF4BB4DE)),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 10),

                                    ElevatedButton(
                                      onPressed: () => adicionarCarrinho(
                                          controladores[item.id]!.text),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color.fromARGB(255, 53, 144, 219),
                                      ),
                                      child: const Text(
                                          "Adicionar ao Carrinho"),
                                    ),

                                    const SizedBox(height: 20),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          width: 140,
                                          child: ElevatedButton(
                                            onPressed: () =>
                                                atualizarProduto(item.id),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  const Color(0xFF4BB4DE),
                                            ),
                                            child: const Text("Salvar"),
                                          ),
                                        ),
                                        const SizedBox(width: 20),
                                        SizedBox(
                                          width: 140,
                                          child: ElevatedButton(
                                            onPressed: () =>
                                                deletarProduto(item.id),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: const Color.fromARGB(255, 255, 74, 61),
                                            ),
                                            child: const Text("Excluir"),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
