import 'movimentacao.dart';

class GerenciadorFinanceiro {
  final List<Movimentacao> _movimentacoes = [];
  int _proximoId = 1;

  List<Movimentacao> get movimentacoes => List.unmodifiable(_movimentacoes);

  void cadastrar({
    required String descricao,
    required double valor,
    required TipoMovimentacao tipo,
    required String categoria,
  }) {
    if (descricao.trim().isEmpty) {
      throw ArgumentError('Descrição não pode ser vazia.');
    }
    if (categoria.trim().isEmpty) {
      throw ArgumentError('Categoria não pode ser vazia.');
    }
    if (valor.isNaN || valor.isInfinite || valor <= 0) {
      throw ArgumentError('Valor deve ser numérico, positivo e finito.');
    }

    _movimentacoes.add(Movimentacao(
      id: _proximoId++,
      descricao: descricao.trim(),
      valor: valor,
      tipo: tipo,
      categoria: categoria.trim(),
    ));
  }

  bool removerPorId(int id) {
    final inicial = _movimentacoes.length;
    _movimentacoes.removeWhere((m) => m.id == id);
    return _movimentacoes.length < inicial;
  }

  List<Movimentacao> filtrarPorTipo(TipoMovimentacao tipo) {
    return _movimentacoes.where((m) => m.tipo == tipo).toList();
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    return _movimentacoes
        .where((m) => m.categoria.toLowerCase() == categoria.toLowerCase())
        .toList();
  }

  double totalReceitas() => _movimentacoes
      .where((m) => m.tipo == TipoMovimentacao.receita)
      .fold(0, (soma, m) => soma + m.valor);

  double totalDespesas() => _movimentacoes
      .where((m) => m.tipo == TipoMovimentacao.despesa)
      .fold(0, (soma, m) => soma + m.valor);

  double saldo() => totalReceitas() - totalDespesas();

  Map<String, double> gastosPorCategoria() {
    final Map<String, double> mapa = {};
    for (final m in _movimentacoes) {
      if (m.tipo == TipoMovimentacao.despesa) {
        mapa[m.categoria] = (mapa[m.categoria] ?? 0) + m.valor;
      }
    }
    return mapa;
  }

  Future<void> exibirResumo() async {
    print('\nCarregando resumo financeiro...');
    await Future.delayed(Duration(seconds: 1));

    final receitas = totalReceitas();
    final despesas = totalDespesas();
    final saldoFinal = saldo();
    final porCategoria = gastosPorCategoria();

    print('\n========== RESUMO FINANCEIRO ==========');
    print('Total de Receitas: R\$ ${receitas.toStringAsFixed(2)}');
    print('Total de Despesas: R\$ ${despesas.toStringAsFixed(2)}');
    print('Saldo: R\$ ${saldoFinal.toStringAsFixed(2)}');
    print('\n--- Gastos por Categoria ---');
    if (porCategoria.isEmpty) {
      print('Nenhuma despesa registrada.');
    } else {
      porCategoria.forEach((categoria, valor) {
        print('$categoria: R\$ ${valor.toStringAsFixed(2)}');
      });
    }
    print('=======================================\n');
  }
}