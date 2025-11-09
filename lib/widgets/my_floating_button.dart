import 'package:flutter/material.dart';
import 'package:listadeprodutos/objects/produto.dart';
import 'package:listadeprodutos/widgets/my_elevated_button.dart';
import 'package:listadeprodutos/widgets/my_text_field.dart';

class MyFloatingButton extends StatefulWidget {
  final void Function(String, double) adicionaProduto;
  const MyFloatingButton({super.key, required this.adicionaProduto});

  @override
  State<MyFloatingButton> createState() => _MyFloatingButtonState();
}

class _MyFloatingButtonState extends State<MyFloatingButton> {
  final nomeController = TextEditingController();
  final precoController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: Colors.green,
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('Insira o produto'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MyTextField(
                    textInputType: TextInputType.name,
                    labelText: 'insira o nome do produto',
                    hintText: 'insira o nome do produto',
                    controller: nomeController,
                  ),
                  SizedBox(height: 10),
                  MyTextField(
                    textInputType: TextInputType.numberWithOptions(),
                    labelText: 'insira o preço',
                    hintText: 'insira o preço',
                    controller: precoController,
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('cancelar'),
                ),
                MyElevatedButton(
                  onPressed: () {
                    if (nomeController.text.isNotEmpty &&
                        precoController.text.isNotEmpty) {
                      final nome = nomeController.text;
                      final preco = double.tryParse(precoController.text) ?? 0;
                      widget.adicionaProduto(nome, preco);
                      Navigator.pop(context);
                    }
                  },
                  titulo: 'adicionar',
                ),
              ],
            );
          },
        );
      },
      child: Icon(Icons.add),
    );
  }
}
