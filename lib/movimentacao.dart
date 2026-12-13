enum TipoMovimentacao {
  receita('Receita'),
  despesa('Despesa');

  final String rotulo;
  const TipoMovimentacao(this.rotulo);
}

class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final TipoMovimentacao tipo;
  final String categoria;

  Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
  });

  String formatarValorReais() {
    return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  @override
  String toString() {
    final sinal = tipo == TipoMovimentacao.receita ? '+' : '-';
    return '[ID: $id] ${tipo.rotulo.toUpperCase()} | $descricao | '
        'Categoria: $categoria | $sinal ${formatarValorReais()}';
  }
}