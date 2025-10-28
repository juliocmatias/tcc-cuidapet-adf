import 'package:tcc/core/console.dart';
import 'package:tcc/models/ordem_servico.dart';
import 'package:tcc/services/ordem_servico.dart';
import 'package:tcc/validations/nome_validacao.dart';

void appFuncionario() {
  print('Sistema de Ordens de Serviço e Produtos - Cuidapet\n');
  bool continuar = false;

  do {
    String nomeCliente;
    do {
      nomeCliente = lerConsoleComMensagem('Qual é o nome do cliente?');
      final nomeValido = validacaoNome(nomeCliente);

      if (nomeValido != null) print(nomeValido);
    } while (validacaoNome(nomeCliente) != null);

    double valorGasto = 0;

    do {
      valorGasto = lerDoubleNoConsoleComMensagem(
        'Qual o valor gasto pelo cliente: $nomeCliente?\n'
        'Ex: 29.99',
      );

      if (valorGasto == 0) {
        print('Valor inválido. Tente novamente...');
      }
    } while (valorGasto == 0);

    bool entradaInvalida = false;

    print('Escolha a forma de pagamento:');
    print('1 - Dinheiro');
    print('2 - Cartão');

    do {
      var entradaPagamento = lerConsole();
      int formaPagamento = int.tryParse(entradaPagamento) ?? -1;

      switch (formaPagamento) {
        case 1:
          double valorComDesconto = valorGasto * 0.9;
          print(
            'Pagamento em dinheiro selecionado. O cliente: $nomeCliente recebeu 10% de desconto.',
          );
          print('Valor final: R\$ ${valorComDesconto.toStringAsFixed(2)}');
          break;
        case 2:
          print('Pagamento no cartão selecionado para o cliente: $nomeCliente');
          print('Valor final: R\$ ${valorGasto.toStringAsFixed(2)}');
          break;
        default:
          print('Entrada inválida. Tente novamente.');
          entradaInvalida = true;
      }
    } while (entradaInvalida);

    var ordem = OrdemServico(nomeCliente: nomeCliente, totalGasto: valorGasto);

    adicionarOrdemDeServico(ordem);

    print('Deseja fazer outra ordem de serviço para outro cliente?');
    print('Digite (S) para sim, ou qualquer outra tecla para sair');
    var entrada = lerConsole().toLowerCase();
    continuar = entrada == 's';
  } while (continuar);

  var ordens = pegarOrdensDeServicos();
  print('Quantidade de vendas do dia: ${ordens.length}');
}
