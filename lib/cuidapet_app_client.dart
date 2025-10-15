import 'package:tcc/core/console.dart';

void runAppClient(String cliente) {
  print('Prezado(a), $cliente. Seja muito bem-vindo(a) à nossa loja.');
  print(
    'Oferecemos em nossa loja produtos e serviços para seu PET. \nPara venda de produtos, procure o colaborador Junior e, \npara serviços como banho ou tosa, procure o colaborador Neto. \nObrigado e esperamos que tenha uma ótima experiência em nossa loja.\n',
  );

  print('Escolha umas das opções do menu abaixo.\n');

  int? options;

  do {
    print('Menu de opções:');
    print('1 - Ver ofertas de Produtos');
    print('2 - Ver ofertas de Serviços.');
    print('3 - Ver ofertas de Roupas.');
    print('4 - Ver novos serviços.');
    print('5 - Promoção I 10% de desconto');
    print('6 - Promoção II 20% de desconto');
    print('Digite o número da opção desejada:');

    var input = readConsole();

    options = int.tryParse(input) ?? 0;
    switch (options) {
      case 1:
        print(
          'Ração Royal Canin Indor 7,5kg com o valor promocional de R\$ 280,00',
        );
        break;
      case 2:
        print('Banho e tosa na promoção pelo preço do banho R\$ 54,00');
        break;
      case 3:
        print('Roupas em oferta - Capa de chuva R\$ 59,99');
        break;
      case 4:
        print('Novos serviços oferecidos:');
        print('Hidratação de pelo R\$ 39,99');
        print('Tosa higiênica R\$ 10,99');
        print('Tingimento dos pelos R\$ 55,99');
        break;
      case 5:
        print(
          'Compre um saco de 15kg de ração (R\$ 345,99) e ganhe 10% de desconto no banho.',
        );
        break;
      case 6:
        print(
          'Compre 1 banho com tosa higiênica e hidratação e ganhe 20% de desconto no valor total.',
        );
        break;
      default:
        clearConsole();
        print('Opção inválida, tente novamente.');
    }
  } while (options < 1 || options > 6);
}
