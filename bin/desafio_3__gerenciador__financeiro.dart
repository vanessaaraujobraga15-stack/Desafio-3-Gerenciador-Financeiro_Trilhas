import 'dart:io';
import 'package:desafio_3__gerenciador__financeiro/financeiro_service.dart';
import 'package:desafio_3__gerenciador__financeiro/movimentacao.dart';

String formatarMoeda(double valor) {
  final negativo = valor < 0;
  final absoluto = valor.abs().toStringAsFixed(2).replaceAll('.', ',');
  return negativo ? '-R\$ $absoluto' : 'R\$ $absoluto';
}

String lerTextoObrigatorio(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    final entrada = stdin.readLineSync()?.trim() ?? '';
    if (entrada.isNotEmpty) {
      return entrada;
    }
    print('Erro: este campo não pode ficar vazio. Tente novamente.');
  }
}

double lerValorValido(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    final entrada = stdin.readLineSync()?.trim().replaceAll(',', '.') ?? '';
    try {
      final valor = double.parse(entrada);
      if (valor.isNaN || valor.isInfinite || valor <= 0) {
        print('Erro: digite um número positivo e finito maior que zero.');
        continue;
      }
      return valor;
    } on FormatException {
      print('Erro: entrada inválida. Digite apenas valores numéricos (ex: 150.50).');
    }
  }
}

void exibirCabecalho() {
  print('\n==================================================');
  print('       FINANCIAL CONTROL — GERENCIADOR FINANCEIRO      ');
  print('  Controle suas receitas, despesas e saldo fácil  ');
  print('==================================================');
}

void exibirMenu() {
  print('\n----------------- MENU PRINCIPAL -----------------');
  print('1. Cadastrar Receita');
  print('2. Cadastrar Despesa');
  print('3. Listar Todas as Movimentações');
  print('4. Filtrar Movimentações (por Tipo ou Categoria)');
  print('5. Remover Movimentação por ID');
  print('6. Consultar Resumo Financeiro');
  print('7. Carregar Dados Fictícios para Teste');
  print('0. Sair');
  print('--------------------------------------------------');
  stdout.write('Escolha uma opção: ');
}

void cadastrarMovimentacaoUI(
  FinanceiroService service,
  TipoMovimentacao tipo,
) {
  print('\n--- Cadastrar ${tipo.rotulo} ---');
  print('Sugestões de categorias: Alimentação, Transporte, Moradia, Lazer, Saúde, Salário, Renda Extra');

  final descricao = lerTextoObrigatorio('Descrição: ');
  final valor = lerValorValido('Valor (R\$): ');
  final categoria = lerTextoObrigatorio('Categoria: ');

  try {
    final criada = service.cadastrar(
      descricao: descricao,
      valor: valor,
      tipo: tipo,
      categoria: categoria,
    );
    print('\nSucesso! Movimentação registrada:');
    print(criada);
  } on ArgumentError catch (e) {
    print('\nFalha ao cadastrar: ${e.message}');
  } catch (e) {
    print('\nErro inesperado ao cadastrar: $e');
  }
}

void listarMovimentacoesUI(List<Movimentacao> lista, String titulo) {
  print('\n--- $titulo ---');
  if (lista.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }
  for (final mov in lista) {
    print(mov);
  }
}

void filtrarMovimentacoesUI(FinanceiroService service) {
  print('\n--- Filtrar Movimentações ---');
  print('1. Filtrar por Tipo (Receita / Despesa)');
  print('2. Filtrar por Categoria');
  stdout.write('Escolha o tipo de filtro: ');
  final opcao = stdin.readLineSync()?.trim();

  if (opcao == '1') {
    print('1. Receitas | 2. Despesas');
    stdout.write('Digite 1 ou 2: ');
    final tipoOpcao = stdin.readLineSync()?.trim();
    if (tipoOpcao == '1') {
      listarMovimentacoesUI(
        service.filtrarPorTipo(TipoMovimentacao.receita),
        'Movimentações: RECEITAS',
      );
    } else if (tipoOpcao == '2') {
      listarMovimentacoesUI(
        service.filtrarPorTipo(TipoMovimentacao.despesa),
        'Movimentações: DESPESAS',
      );
    } else {
      print('Opção de tipo inválida.');
    }
  } else if (opcao == '2') {
    final categoria = lerTextoObrigatorio('Digite o nome da categoria: ');
    listarMovimentacoesUI(
      service.filtrarPorCategoria(categoria),
      'Movimentações na Categoria "$categoria"',
    );
  } else {
    print('Opção de filtro inválida.');
  }
}

void removerMovimentacaoUI(FinanceiroService service) {
  print('\n--- Remover Movimentação ---');
  if (service.movimentacoes.isEmpty) {
    print('Não há movimentações cadastradas para remover.');
    return;
  }

  listarMovimentacoesUI(service.movimentacoes, 'Movimentações Atuais');
  stdout.write('\nDigite o ID da movimentação que deseja remover: ');
  final entrada = stdin.readLineSync()?.trim() ?? '';

  try {
    final id = int.parse(entrada);
    final removido = service.removerPorId(id);
    if (removido) {
      print('Movimentação ID $id removida com sucesso! Totais atualizados.');
    } else {
      print('Aviso: Nenhuma movimentação encontrada com o ID $id.');
    }
  } on FormatException {
    print('Erro: ID inválido. Digite um número inteiro.');
  } catch (e) {
    print('Erro inesperado ao remover: $e');
  }
}

Future<void> consultarResumoUI(FinanceiroService service) async {
  print('\nCalculando e consolidando resumo financeiro... Aguarde.');
  final resumo = await service.gerarResumoAssincrono();

  print('\n=============== RESUMO FINANCEIRO ================');
  print('Total de Receitas : ${formatarMoeda(resumo.totalReceitas)}');
  print('Total de Despesas : ${formatarMoeda(resumo.totalDespesas)}');
  print('Saldo Disponível  : ${formatarMoeda(resumo.saldo)}');
  print('--------------------------------------------------');
  print('Gastos por Categoria:');

  if (resumo.gastosPorCategoria.isEmpty) {
    print('  Nenhuma despesa registrada até o momento.');
  } else {
    resumo.gastosPorCategoria.forEach((categoria, total) {
      print('  - $categoria: ${formatarMoeda(total)}');
    });
  }
  print('==================================================');
}

Future<void> main() async {
  final service = FinanceiroService();
  exibirCabecalho();

  bool executando = true;

  while (executando) {
    exibirMenu();
    final opcao = stdin.readLineSync()?.trim();

    switch (opcao) {
      case '1':
        cadastrarMovimentacaoUI(service, TipoMovimentacao.receita);
        break;
      case '2':
        cadastrarMovimentacaoUI(service, TipoMovimentacao.despesa);
        break;
      case '3':
        listarMovimentacoesUI(
          service.movimentacoes,
          'TODAS AS MOVIMENTAÇÕES',
        );
        break;
      case '4':
        filtrarMovimentacoesUI(service);
        break;
      case '5':
        removerMovimentacaoUI(service);
        break;
      case '6':
        await consultarResumoUI(service);
        break;
      case '7':
        service.carregarDadosFicticios();
        print('\n5 movimentações fictícias foram carregadas para teste!');
        break;
      case '0':
        print('\nEncerrando o Financial Control. Até logo!');
        executando = false;
        break;
      default:
        print('\nOpção inválida! Escolha um número entre 0 e 7.');
    }
  }
}