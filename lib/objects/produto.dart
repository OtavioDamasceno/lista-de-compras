class Produto {
  // final int id;
  final String nome;
  final double preco;
  bool comprado;

  Produto({
    // required this.id,
    required this.nome,
    this.comprado = false,
    required this.preco,
  });
}
