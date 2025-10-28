import 'package:tcc/models/servico.dart';

List<Servico> pegarServicos() {
  return [
    Servico(
      codigo: 101,
      descricao:
          'Ração Royal Canin Indoor Para Cães Adultos De Porte Mini De Ambientes Internos 7,5kg na promoção pelo preço de R\$ 290,00.',
      preco: 290,
      promocao: true,
    ),
    Servico(
      codigo: 102,
      descricao:
          'Ração Royal Canin Sterilised para Gatos Adultos Castrados e com o valor promocional de R\$ 492,00',
      preco: 492,
      promocao: true,
    ),
    Servico(
      codigo: 103,
      descricao:
          'Bifinho Keldog para Cães Porte Pequeno Sabor Carne e Cereais por R\$ 23,92',
      preco: 23.92,
      promocao: true,
    ),
    Servico(
      codigo: 104,
      descricao:
          'Fraldas Descartáveis Super Secão para Cães Machos com 12 Unidades R\$ 38,61',
      preco: 38.61,
      promocao: true,
    ),
    Servico(
      codigo: 201,
      descricao: 'Banho e tosa',
      preco: 55.99,
      promocao: false,
    ),
    Servico(
      codigo: 202,
      descricao: 'Tosa higienica',
      preco: 12.99,
      promocao: false,
    ),
    Servico(
      codigo: 203,
      descricao: 'Hidratação dos pelos',
      preco: 20.99,
      promocao: false,
    ),
  ];
}

bool servicoExite(int codigo) {
  return pegarServicos().any((servico) => servico.codigo == codigo);
}

Servico pegarServico(int codigo) {
  return pegarServicos().firstWhere((servico) => servico.codigo == codigo);
}
