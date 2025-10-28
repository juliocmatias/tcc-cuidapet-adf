import 'package:tcc/core/console.dart';
import 'package:tcc/cuidapet_app_cliente.dart';
import 'package:tcc/cuidapet_app_funcionario.dart';
import 'package:tcc/validations/nome_validacao.dart';

void runApp() {
  bool sair = true;
  while (sair) {
    String? nome;
    do {
      var entrada = lerConsoleComMensagem('Por favor, informe seu nome:');
      var validacao = validacaoNome(entrada);
      if (validacao != null) {
        limparConsole();
        print(validacao);
        nome = null;
      } else {
        nome = entrada;
      }
    } while (nome == null || nome.isEmpty);

    print('');

    if (nome.toLowerCase() == 'cuidapetrestrito') {
      appFuncionario();
      print('');
      print('-----------------------------------------');
      print('');
      String entradaParaSaida = lerConsoleComMensagem(
        'Deseja continuar com outra ordem de serviço? ("s" para sim)\n'
        'E digite novamente o usuário para validação.\n'
        'OBS: Ao digitar qualquer outra letra diferente de "s", você sairá automaticamente do aplicativo.',
      );

      sair = entradaParaSaida.toLowerCase() == 's';
      limparConsole();
    } else {
      appCliente(clienteNome: nome);
      print('');
      print('-----------------------------------------');
      print('');
      String entradaParaSaida = lerConsoleComMensagem(
        'Deseja continuar como outro cliente? ("s" para sim)\n'
        'OBS: Ao digitar qualquer outra letra diferente de "s", você sairá automaticamente do aplicativo.',
      );

      sair = entradaParaSaida.toLowerCase() == 's';
    }
  }
}
