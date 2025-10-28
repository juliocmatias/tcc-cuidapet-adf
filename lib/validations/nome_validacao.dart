String? validacaoNome(String? name) {
  if (name == null || name.isEmpty) {
    return 'Nome não pode ser vazio.';
  }
  if (name.length < 2) {
    return 'Nome deve ter pelo menos 2 caracteres.';
  }
  final nameRegExp = RegExp(r'^[a-zA-ZÀ-ÿ\s]+$');
  if (!nameRegExp.hasMatch(name)) {
    return 'Nome deve conter apenas letras e espaços.';
  }
  return null;
}
