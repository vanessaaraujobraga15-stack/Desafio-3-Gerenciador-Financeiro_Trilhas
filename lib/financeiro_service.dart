import 'movimentacao.dart';

class ResumoFinanceiro {
  final double totalReceitas;
  final double totalDespesas;
  final double saldo;
  final Map<String, double> gastosPorCategoria;

  ResumoFinanceiro({
    required this.totalReceitas,
    required this.totalDespesas,
    required this.saldo,
    required this.gastosPorCategoria,
  });
}

class FinanceiroService {
  final List<Movimentacao> _movimentacoes = [];
  int _proximoId = 1;

  List<Movimentacao> get movimentacoes => List.unmodifiable(_movimentacoes);

  void carregarDadosFicticios() {
    cadastrar(
      descricao: 'Salário Mensal',
      valor: 3500.00,
      tipo: TipoMovimentacao.receita,
      categoria: 'Salário',
    );
    cadastrar(
      descricao: 'Supermercado',
      valor: 485.90,
      tipo: TipoMovimentacao.despesa,
      categoria: 'Alimentação',
    );
    cadastrar(
      descricao: 'Conta de Energia',
      valor: 210.45,
      tipo: TipoMovimentacao.despesa,
      categoria: 'Moradia',
    );
    cadastrar(
      descricao: 'Freelance Projeto',
      valor: 850.00,
      tipo: TipoMovimentacao.receita,
      categoria: 'Renda Extra',
    );
    cadastrar(
      descricao: 'Combustível',
      valor: 150.00,
      tipo: TipoMovimentacao.despesa,
      categoria: 'Transporte',
    );
  }

  Movimentacao cadastrar({
    required String descricao,
    required double valor,
    required TipoMovimentacao tipo,
    required String categoria,
  }) {
    final descLimpa = descricao.trim();
    final catLimpa = categoria.trim();

    if (descLimpa.isEmpty) {
      throw ArgumentError('A descrição não pode ficar vazia.');
    }
    if (catLimpa.isEmpty) {
      throw ArgumentError('A categoria não pode ficar vazia.');
    }
    if (valor.isNaN || valor.isInfinite || valor <= 0) {
      throw ArgumentError('O valor deve ser numérico, positivo e finito.');
    }

    final nova = Movimentacao(
      id: _proximoId++,
      descricao: descLimpa,
      valor: valor,
      tipo: tipo,
      categoria: catLimpa,
    );

    _movimentacoes.add(nova);
    return nova;
  }

  List<Movimentacao> filtrarPorTipo(TipoMovimentacao tipo) {
    return _movimentacoes.where((m) => m.tipo == tipo).toList();
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    final busca = categoria.trim().toLowerCase();
    return _movimentacoes
        .where((m) => m.categoria.toLowerCase() == busca)
        .toList();
  }

  bool removerPorId(int id) {
    final indice = _movimentacoes.indexWhere((m) => m.id == id);
    if (indice == -1) {
      return false;
    }
    _movimentacoes.removeAt(indice);
    return true;
  }

  Future<ResumoFinanceiro> gerarResumoAssincrono() async {
    // Simula processamento/carregamento assíncrono dos dados financeiros
    await Future.delayed(const Duration(seconds: 2));

    double totalReceitas = 0.0;
    double totalDespesas = 0.0;
    final Map<String, double> gastosPorCategoria = {};

    for (final mov in _movimentacoes) {
      if (mov.tipo == TipoMovimentacao.receita) {
        totalReceitas += mov.valor;
      } else {
        totalDespesas += mov.valor;
        gastosPorCategoria[mov.categoria] =
            (gastosPorCategoria[mov.categoria] ?? 0.0) + mov.valor;
      }
    }

    final saldo = totalReceitas - totalDespesas;

    return ResumoFinanceiro(
      totalReceitas: totalReceitas,
      totalDespesas: totalDespesas,
      saldo: saldo,
      gastosPorCategoria: gastosPorCategoria,
    );
  }
}