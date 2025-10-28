import 'package:tcc/models/ordem_servico.dart';

final List<OrdemServico> ordens_ = [];

List<OrdemServico> pegarOrdensDeServicos() => ordens_;

bool ordemExistente(OrdemServico ordem) => ordens_.any((o) => o.id == ordem.id);

List<OrdemServico>? adicionarOrdemDeServico(OrdemServico ordem) {
  if (ordemExistente(ordem)) return null;

  ordem.id = ordens_.length + 1;

  ordens_.add(ordem);

  return ordens_;
}
