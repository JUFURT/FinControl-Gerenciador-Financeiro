import 'dart:io';
import '../lib/gerenciador.dart';
import '../lib/movimentacao.dart';

void main() async {
    print('=======================================');
  print('   💰 Bem-vindo ao FINCONTROL! 💰');
  print('   Seu gerenciador financeiro pessoal');
  print('=======================================');
  final gerenciador = GerenciadorFinanceiro();

  while (true) {
    print('\n========== FINCONTROL ==========');
    print('1 - Cadastrar Receita');
    print('2 - Cadastrar Despesa');
    print('3 - Listar Movimentações');
    print('4 - Remover por ID');
    print('5 - Filtrar por Tipo');
    print('6 - Filtrar por Categoria');
    print('7 - Exibir Resumo Financeiro');
    print('0 - Sair');
    print('================================');
    stdout.write('Escolha uma opção: ');
    final opcao = stdin.readLineSync();

    try {
      switch (opcao) {
        case '1':
        case '2':
          final tipo = opcao == '1'
              ? TipoMovimentacao.receita
              : TipoMovimentacao.despesa;
          stdout.write('Descrição: ');
          final descricao = stdin.readLineSync() ?? '';
          stdout.write('Valor: ');
          final valor = double.tryParse(
                (stdin.readLineSync() ?? '').replaceAll(',', '.'),
              ) ??
              0;
          stdout.write('Categoria: ');
          final categoria = stdin.readLineSync() ?? '';

          gerenciador.cadastrar(
            descricao: descricao,
            valor: valor,
            tipo: tipo,
            categoria: categoria,
          );
          print('Movimentação cadastrada com sucesso!');
          break;

        case '3':
          if (gerenciador.movimentacoes.isEmpty) {
            print('Nenhuma movimentação registrada.');
          } else {
            for (final m in gerenciador.movimentacoes) {
              print(m);
            }
          }
          break;

        case '4':
          stdout.write('ID para remover: ');
          final id = int.tryParse(stdin.readLineSync() ?? '') ?? -1;
          if (gerenciador.removerPorId(id)) {
            print('Removida com sucesso!');
          } else {
            print('ID não encontrado.');
          }
          break;

        case '5':
          stdout.write('Tipo (receita / despesa): ');
          final texto = (stdin.readLineSync() ?? '').toLowerCase();
          final tipo = texto.contains('receita')
              ? TipoMovimentacao.receita
              : TipoMovimentacao.despesa;
          final lista = gerenciador.filtrarPorTipo(tipo);
          if (lista.isEmpty) {
            print('Nenhuma movimentação desse tipo.');
          } else {
            for (final m in lista) {
              print(m);
            }
          }
          break;

        case '6':
          stdout.write('Categoria: ');
          final cat = stdin.readLineSync() ?? '';
          final lista = gerenciador.filtrarPorCategoria(cat);
          if (lista.isEmpty) {
            print('Nenhuma movimentação nessa categoria.');
          } else {
            for (final m in lista) {
              print(m);
            }
          }
          break;

        case '7':
          await gerenciador.exibirResumo();
          break;

        case '0':
          print('Saindo... Até logo!');
          return;

        default:
          print('Opção inválida. Tente novamente.');
      }
    } catch (e) {
      print('Erro: $e');
    }
  }
}