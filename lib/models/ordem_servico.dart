class OrdemServico {
  int _id = 0;

  int get id => _id;

  set id(int value) {
    if (value < 0) {
      throw ArgumentError('O id não pode ser negativo.');
    }
    _id = value;
  }

  final String nomeCliente;
  final double totalGasto;

  OrdemServico({required this.nomeCliente, required this.totalGasto});

  @override
  String toString() {
    return '{'
        '"id": $id, '
        '"nome-cliente": "$nomeCliente", '
        '"total-gasto": $totalGasto, '
        '}';
  }
}
