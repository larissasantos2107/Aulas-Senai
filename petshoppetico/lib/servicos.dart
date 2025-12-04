import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ServicosPage extends StatefulWidget {
  const ServicosPage({super.key});

  @override
  State<ServicosPage> createState() => _ServicosPageState();
}

class _ServicosPageState extends State<ServicosPage> {
  Map<String, TextEditingController> controladores = {};
  List<DocumentSnapshot>? values;

  final TextEditingController nomeNovo = TextEditingController();

  @override
  void initState() {
    super.initState();
    getValues();
  }

  void getValues() {
    FirebaseFirestore.instance.collection("servicos").snapshots().listen(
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

  Future<void> cadastrarServico() async {
    if (nomeNovo.text.trim().isEmpty) return;

    await FirebaseFirestore.instance.collection("servicos").add({
      "nome": nomeNovo.text,
    });

    nomeNovo.clear();
  }

  Future<void> atualizarServico(String id) async {
    await FirebaseFirestore.instance.collection("servicos").doc(id).update({
      "nome": controladores[id]!.text,
    });
  }

  Future<void> deletarServico(String id) async {
    await FirebaseFirestore.instance.collection("servicos").doc(id).delete();
  }

  Future<void> adicionarAoCarrinho(String nome) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> carrinho = prefs.getStringList("carrinho") ?? [];

    carrinho.add(nome);
    await prefs.setStringList("carrinho", carrinho);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Serviço '$nome' adicionado ao carrinho "),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color.fromARGB(255, 104, 173, 238),
      ),
    );
  }

  @override
  void dispose() {
    for (var c in controladores.values) {
      c.dispose();
    }
    nomeNovo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Serviços"),
        backgroundColor: const Color(0xFF90C6F1),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: 400,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextField(
                      controller: nomeNovo,
                      decoration: const InputDecoration(
                        labelText: "Nome do novo serviço",
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: cadastrarServico,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 71, 189, 236),
                      ),
                      child: const Text("Cadastrar Serviço"),
                    ),
                  ],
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
                            width: 400,
                            child: Card(
                              elevation: 4,
                              margin: const EdgeInsets.only(bottom: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  children: [
                                    Text(
                                      "Serviço: $nomeAtual",
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    TextField(
                                      controller: controladores[item.id],
                                      decoration: const InputDecoration(
                                        labelText: "Editar nome do serviço",
                                      ),
                                      textAlign: TextAlign.center,
                                    ),

                                    const SizedBox(height: 12),

                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton.icon(
                                        onPressed: () =>
                                            adicionarAoCarrinho(nomeAtual),
                                        label:
                                            const Text("Adicionar ao Carrinho"),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color.fromARGB(255, 90, 161, 241),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 12),

                                    Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton(
                                            onPressed: () =>
                                                atualizarServico(item.id),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.blue,
                                            ),
                                            child: const Text("Salvar"),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: ElevatedButton(
                                            onPressed: () =>
                                                deletarServico(item.id),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.red,
                                            ),
                                            child:
                                                const Text("Excluir"),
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
