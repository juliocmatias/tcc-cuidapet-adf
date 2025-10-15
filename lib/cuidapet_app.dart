import 'package:tcc/core/console.dart';
import 'package:tcc/cuidapet_app_client.dart';
import 'package:tcc/cuidapet_app_empoyer.dart';
import 'package:tcc/validations/name_validator.dart';

void runApp() {
  bool toGoOut = true;
  while (toGoOut) {
    print('Sejam bem-vindos a loja Cuidapet!');

    String? name;
    do {
      var input = readConsoleWithMessage('Por favor, informe seu nome:');
      var validation = validateName(input);
      if (validation != null) {
        clearConsole();
        print(validation);
        name = null;
      } else {
        name = input;
      }
    } while (name == null || name.isEmpty);

    print('');

    if (name.toLowerCase() == 'cuidapetrestrito') {
      runAppEmpoyer();
      print('');
      print('-----------------------------------------');
      print('');
      String inputExit = readConsoleWithMessage(
        'Deseja continar com outra ordem de serviço? (s/n)',
      );
      toGoOut = inputExit.toLowerCase() == 's';
      clearConsole();
    } else {
      runAppClient(name);
      print('');
      print('-----------------------------------------');
      print('');
      String inputExit = readConsoleWithMessage(
        'Deseja continar como outro cliente? (s/n)',
      );
      toGoOut = inputExit.toLowerCase() == 's';
    }
  }
}
