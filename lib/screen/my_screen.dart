import 'package:flutter/material.dart';
import 'package:listadeprodutos/objects/produto.dart';
import 'package:listadeprodutos/widgets/my_floating_button.dart';

class MyScreen extends StatefulWidget {
  const MyScreen({super.key});

  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  final List<Produto> produtos = [];

  void alteraComprado(int index) {
    setState(() {
      produtos[index].comprado = !produtos[index].comprado;
    });
  }

  void adicionaProduto(String nome, double preco) {
    setState(() {
      produtos.add(Produto(nome: nome, preco: preco));
    });
  }

  void deletaCompra(int index) {
    setState(() {
      produtos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de compras'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: produtos.isEmpty
            ? const Center(child: Text('Nenhum produto foi adicionado'))
            : Expanded(
                child: ListView.builder(
                  itemCount: produtos.length,
                  itemBuilder: (context, index) {
                    final produto = produtos[index];
                    return ListTile(
                      title: Text(
                        produto.nome,
                        style: TextStyle(
                          decoration: produto.comprado
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Text('R\$ ${produto.preco}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(
                              produto.comprado
                                  ? Icons.check_box
                                  : Icons.check_box_outline_blank,
                              color: produto.comprado ? Colors.green : null,
                            ),
                            onPressed: () => alteraComprado(index),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deletaCompra(index),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
      ),
      floatingActionButton: MyFloatingButton(adicionaProduto: adicionaProduto),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
