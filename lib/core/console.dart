import 'dart:convert';
import 'dart:io';

String readConsole() => stdin.readLineSync(encoding: utf8) ?? "";

String readConsoleWithMessage(String message) {
  print(message);
  return readConsole();
}

double readDoubleInConsole() {
  var value = readConsole();
  return double.tryParse(value) ?? 0;
}

int readIntInConsole() {
  var value = readConsole();
  return int.tryParse(value) ?? 0;
}

double readDoubleInConsoleWithMessage(String message) {
  print(message);
  return readDoubleInConsole();
}

int readIntInConsoleWithMessage(String message) {
  print(message);
  return readIntInConsole();
}

void clearConsole() {
  print("\x1B[2J\x1B[0;0H");
}
