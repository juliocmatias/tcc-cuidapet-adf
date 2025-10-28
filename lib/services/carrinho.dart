import 'package:tcc/models/servico.dart';

class Carrinho {
  List<Servico> carrinhoDeServicos = [];

  List<Servico> pegarCarrinho() {
    return carrinhoDeServicos;
  }

  void adicionarNoCarrinho(Servico servico) {
    carrinhoDeServicos.add(servico);
  }

  void removerDoCarrinho(Servico servico) {
    carrinhoDeServicos.removeWhere((s) => s.codigo == servico.codigo);
  }

  bool temNoCarrinho(Servico servico) {
    return carrinhoDeServicos.any((s) => s.codigo == servico.codigo);
  }
}
