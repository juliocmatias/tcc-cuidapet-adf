import 'package:tcc/core/console.dart';

void runAppEmpoyer() {
  print('Sistema de Ordem de Serviços e Produtos - Cuidapet');

  print('O cliente comprou ração Ração Royal Canin Indor 7,5kg? (S/N)');
  var inputRacao = readConsole();
  bool racao = inputRacao.toUpperCase() == 'S';

  print('O cliente solicitou banho e tosa? (S/N)');
  var inputBanhoTosa = readConsole();
  bool banhoTosa = inputBanhoTosa.toUpperCase() == 'S';

  print('O cliente solicitou tosa higienica? (S/N)');
  var inputTosaHigienica = readConsole();
  bool tosaHigienica = inputTosaHigienica.toUpperCase() == 'S';

  print('O cliente solicitou hidratação? (S/N)');
  var inputHidratacao = readConsole();
  bool hidratacao = inputHidratacao.toUpperCase() == 'S';

  double total = 0;

  if (racao) {
    total += 280.00;
  }
  if (banhoTosa) {
    total += 54.00;
  }
  if (tosaHigienica) {
    total += 10.99;
  }
  if (tosaHigienica) {
    total += 39.99;
  }

  final double desconto = 0.20;
  if (banhoTosa && tosaHigienica && hidratacao) {
    final double totalServicos = 54.00 + 10.99 + 39.99;
    final double valorDesconto = desconto * totalServicos;
    print(
      'Aplicando desconto de 20% no banho e tosa higiênica com hidratação.',
    );
    print('Valor total: R\$ ${total.toStringAsFixed(2)}');
    print('Desconto aplicado: R\$ ${valorDesconto.toStringAsFixed(2)}');
    print(
      'Total com desconto: R\$ ${(total - valorDesconto).toStringAsFixed(2)}',
    );
  } else {
    print('Total a pagar: R\$ ${total.toStringAsFixed(2)}');
  }
}
