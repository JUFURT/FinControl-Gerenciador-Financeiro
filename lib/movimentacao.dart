enum TipoMovimentacao { receita, despesa }

class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final TipoMovimentacao tipo;
  final String categoria;
  final DateTime data;

  Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
    DateTime? data,
  }) : data = data ?? DateTime.now();

  String get tipoTexto => tipo == TipoMovimentacao.receita ? 'RECEITA' : 'DESPESA';

  @override
  String toString() {
    final valorFormatado = 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
    return '[$id] $tipoTexto | $descricao | $valorFormatado | Categoria: $categoria';
  }
}