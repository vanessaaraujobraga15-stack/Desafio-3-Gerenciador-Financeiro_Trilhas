    Finanças CLI — Gerenciador Financeiro no Terminal

    - Integrante(s): Vanessa Rayssa Araújo Braga
    - Trilha: Desemvolvimento_Mobile_Desafio 3

        Descrição do Projeto
        O Financial Control é um sistema de controle financeiro pessoal desenvolvido em Dart para execução no terminal. Ele permite registrar receitas e despesas em memória, consultar e filtrar histórico de lançamentos, remover registros incorretos e gerar um resumo financeiro consolidado com cálculo de saldo e agrupamento de despesas por categoria.

        Funcionalidades
        - Cadastro de receitas e despesas com identificador único automático, descrição, valor e categoria.
        - Listagem completa de todas as movimentações registradas formatadas em reais.
        - Filtros dinâmicos por tipo (Receita ou Despesa) ou por categoria.
        - Remoção de movimentações pelo ID, recalculando automaticamente os totais.
        - Resumo financeiro assíncrono, exibindo total de receitas, total de despesas, saldo disponível (incluindo saldo negativo) e gastos agrupados por categoria.
        - Validação rigorosa de entradas (impedindo campos vazios, valores negativos, zero, `NaN`, infinitos ou textos inválidos) com tratamento de exceções.
        - Opção integrada para carregar dados fictícios e agilizar os testes.

        Como Executar o Projeto

        Pré-requisitos
    -   Dart SDK instalado na máquina.

        Passo a passo
         1.  Clone este repositório ou acesse a pasta do projeto:
        bash --> cd Gerenciador_Financeiro_Trilhas
        Uso de Inteligência Artificial
       
         1.Como ajudou: A IA foi utilizada como apoio na estruturação inicial da arquitetura em camadas (lib/ para regras de negócio e bin/ para interface CLI) e na revisão de casos de borda para validação de entradas numéricas.
         2.O que foi adaptado: Os nomes das categorias sugeridas, o fluxo do menu interativo, a opção de carga de dados fictícios para testes rápidos e a formatação de saída em moeda brasileira (R$) foram ajustados para atender exatamente aos critérios do Desafio 3.
         3.Como o resultado foi verificado: O código foi executado várias vezes, testando cadastros válidos, tentativas de entradas vazias ou não numéricas, filtros por tipo/categoria, remoção por ID inexistente e existente, e conferência manual dos cálculos do resumo assíncrono.
         

