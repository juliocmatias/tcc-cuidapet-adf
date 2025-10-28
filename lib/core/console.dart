import 'dart:convert';
import 'dart:io';

String lerConsole() => stdin.readLineSync(encoding: utf8) ?? "";

String lerConsoleComMensagem(String mensagem) {
  print(mensagem);
  return lerConsole();
}

double lerDoubleNoConsole() {
  var valor = lerConsole();
  return double.tryParse(valor) ?? 0;
}

int lerIntNoConsole() {
  var valor = lerConsole();
  return int.tryParse(valor) ?? 0;
}

double lerDoubleNoConsoleComMensagem(String mensagem) {
  print(mensagem);
  return lerDoubleNoConsole();
}

int lerIntNoConsoleComMensagem(String mensagem) {
  print(mensagem);
  return lerIntNoConsole();
}

void limparConsole() {
  print("\x1B[2J\x1B[0;0H");
}
