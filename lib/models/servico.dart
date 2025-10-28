class Servico {
  final int codigo;
  final String descricao;
  final double preco;
  final bool promocao;

  Servico({
    required this.codigo,
    required this.descricao,
    required this.preco,
    required this.promocao,
  });

  @override
  String toString() {
    return '{'
        '"codigo": $codigo, '
        '"descricao": "$descricao", '
        '"preco": $preco, '
        '"promocao": $promocao'
        '}';
  }
}
