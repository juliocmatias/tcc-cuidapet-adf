import 'package:tcc/core/console.dart';
import 'package:tcc/core/menu_pricipal_cliente.dart';
import 'package:tcc/models/servico.dart';
import 'package:tcc/services/carrinho.dart';
import 'package:tcc/services/servicos.dart';

Carrinho carrinho = Carrinho();

void appCliente({required String clienteNome}) {
  print('Prezado(a), $clienteNome. Seja muito bem-vindo(a) à nossa loja.');
  print('');
  print(
    'Oferecemos em nossa loja produtos e serviços para seu PET. \nPara venda de produtos, procure o colaborador Junior e, \npara serviços como banho ou tosa, procure o colaborador Neto. \nObrigado e esperamos que tenha uma ótima experiência em nossa loja.\n',
  );
  print('');
  print('Escolha uma das opções do menu abaixo.\n');

  int? opcao;

  var menu = menuPrincipalCliente();

  do {
    print('Menu de opções:');
    for (var item in menu) {
      print(item);
    }

    var entrada = lerConsole();

    opcao = int.tryParse(entrada) ?? -1;
    switch (opcao) {
      case 0:
        print('Até logo e volte sempre!');
        break;
      case 1:
        opcao = menuPromocaoServicos(opcao);
        break;
      case 2:
        opcao = menuServicos(opcao);
        break;
      case 3:
        opcao = menuListarCarrinho(opcao);
        break;
      case 4:
        opcao = menuFinalizarCarrinhoDeCompra(opcao);
        break;
      default:
        limparConsole();
        print('Opção inválida, tente novamente.');
    }
  } while (opcao < 0 || opcao > menu.length);
}

int menuPromocaoServicos(int opcao) {
  limparConsole();

  bool entradaInvalida = false;
  var servicos = pegarServicos();
  do {
    for (Servico servico in servicos) {
      if (servico.promocao) {
        print('Código ${servico.codigo} - ${servico.descricao}');
      }
    }
    print('8 – Adicionar ao carrinho de compras.');
    print('0 - Voltar');
    var entrada = lerConsole();
    int entradaOpcao = int.tryParse(entrada) ?? -1;

    switch (entradaOpcao) {
      case 0:
        limparConsole();
        return -1;
      case 8:
        adicionarServicoNoCarrinho();
        break;
      default:
        limparConsole();
        print('Opção inválida!!');
        print('');
        entradaInvalida = true;
    }
  } while (entradaInvalida);

  return -1;
}

int menuServicos(int opcao) {
  limparConsole();
  bool entradaInvalida = false;
  var servicos = pegarServicos();
  do {
    for (Servico servico in servicos) {
      if (!servico.promocao) {
        print(
          'Código ${servico.codigo} - ${servico.descricao} - R\$ ${servico.preco.toStringAsFixed(2)}',
        );
      }
    }
    print('8 – Adicionar ao carrinho de compras.');
    print('0 - Voltar');
    var entrada = lerConsole();
    int entradaOpcao = int.tryParse(entrada) ?? -1;

    switch (entradaOpcao) {
      case 0:
        limparConsole();
        return -1;
      case 8:
        adicionarServicoNoCarrinho();
        break;
      default:
        limparConsole();
        print('Opção inválida!!');
        print('');
        entradaInvalida = true;
    }
  } while (entradaInvalida);

  return -1;
}

int menuListarCarrinho(int opcao) {
  limparConsole();
  bool entradaInvalida = false;

  do {
    print('1 – Listar Serviços no Carrinho.');
    print('2 – Adicionar Serviço ao carrinho de compras.');
    print('3 – Remover Serviço do Carrinho.');
    print('0 – Voltar');
    var entrada = lerConsole();
    int entradaOpcao = int.tryParse(entrada) ?? -1;

    switch (entradaOpcao) {
      case 0:
        limparConsole();
        return -1;
      case 1:
        listaCarrinho();
        break;
      case 2:
        adicionarServicoNoCarrinho();
        break;
      case 3:
        removerServicoDoCarrinho();
        break;
      default:
        limparConsole();
        print('Opção inválida!!');
        print('');
        entradaInvalida = true;
    }
  } while (entradaInvalida);

  return -1;
}

int menuFinalizarCarrinhoDeCompra(int opcao) {
  if (carrinho.carrinhoDeServicos.isEmpty) {
    print(
      'O carrinho está vazio. Adicione serviços antes de finalizar a compra.',
    );
  } else {
    bool entradaInvalida = false;

    print('Escolha a forma de pagamento:');
    print('1 - Dinheiro');
    print('2 - Cartão');

    do {
      var entradaPagamento = lerConsole();
      int formaPagamento = int.tryParse(entradaPagamento) ?? -1;

      double valorTotal = carrinho.carrinhoDeServicos.fold(
        0,
        (total, servico) => total + servico.preco,
      );

      switch (formaPagamento) {
        case 1:
          double valorComDesconto = valorTotal * 0.9;
          print(
            'Pagamento em dinheiro selecionado. Você recebeu 10% de desconto.',
          );
          print('Valor final: R\$ ${valorComDesconto.toStringAsFixed(2)}');
          break;
        case 2:
          print('Pagamento no cartão selecionado.');
          print('Valor final: R\$ ${valorTotal.toStringAsFixed(2)}');
          break;
        default:
          print('Entrada inválida, tente novamente.');
          entradaInvalida = true;
      }
    } while (entradaInvalida);
  }
  return -1;
}

void adicionarServicoNoCarrinho() {
  print('');

  bool entradaInvalida = false;
  do {
    var entrada = lerConsoleComMensagem(
      'Digite o código do serviço desejado: \n'
      'Ou digite: \n'
      '0 - Voltar.\n',
    );
    int codigoDoServico = int.tryParse(entrada) ?? -1;

    switch (codigoDoServico) {
      case -1:
        limparConsole();
        print('Opção inválida!!');
        print('');
        entradaInvalida = true;
        break;
      case 0:
        limparConsole();
        entradaInvalida = false;
        break;
      default:
        if (!servicoExite(codigoDoServico)) {
          print('');
          print('Serviço não encontrado.');
          print('Tente novamente...');
          entradaInvalida = true;
          break;
        }

        var servico = pegarServico(codigoDoServico);

        if (carrinho.temNoCarrinho(servico)) {
          limparConsole();
          print('Serviço já adicionado');
          print('');
          entradaInvalida = false;
          break;
        }

        if (carrinho.carrinhoDeServicos.length == 3) {
          limparConsole();
          print(
            'Carrinho cheio, remova um serviço para adicionar esse serviço',
          );
          print('');
          entradaInvalida = false;
          break;
        }

        carrinho.adicionarNoCarrinho(servico);
        print(
          'Código ${servico.codigo} - ${servico.descricao} - R\$ ${servico.preco.toStringAsFixed(2)}',
        );
        print('Serviço adicionado.');
        print('');
    }
  } while (entradaInvalida);
}

void removerServicoDoCarrinho() {
  print('');

  bool entradaInvalida = false;

  do {
    var entrada = lerConsoleComMensagem(
      'Digite o código do serviço desejado: \n'
      'Ou digite: \n'
      '0 - Voltar.\n',
    );
    int codigoDoServico = int.tryParse(entrada) ?? -1;

    switch (codigoDoServico) {
      case -1:
        limparConsole();
        print('Opção inválida!!');
        print('');
        entradaInvalida = true;
        break;
      case 0:
        limparConsole();
        entradaInvalida = false;
        break;
      default:
        if (!servicoExite(codigoDoServico)) {
          print('');
          print('Serviço não encontrado.');
          print('Tente novamente...');
          entradaInvalida = true;
          break;
        }

        var servico = pegarServico(codigoDoServico);

        if (!carrinho.temNoCarrinho(servico)) {
          limparConsole();
          print('Serviço não adicionado no carrinho');
          print('');
          entradaInvalida = false;
          break;
        }
        print(
          'Código ${servico.codigo} - ${servico.descricao} - R\$ ${servico.preco.toStringAsFixed(2)}',
        );
        print('Serviço removido!');
        carrinho.removerDoCarrinho(servico);
    }
  } while (entradaInvalida);
}

void listaCarrinho() {
  if (carrinho.carrinhoDeServicos.isEmpty) {
    print('O carrinho está vazio.');
  } else {
    print('Serviços no carrinho:');
    print('-----------------');
    for (var servico in carrinho.carrinhoDeServicos) {
      print('');
      print(
        'Código: ${servico.codigo} \nNome: ${servico.descricao} \nPreço: R\$ ${servico.preco.toStringAsFixed(2)}',
      );
      print('');
    }
    print('-----------------');
  }
}
