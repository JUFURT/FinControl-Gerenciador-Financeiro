# 💰 FinControl - Gerenciador Financeiro

**Integrante:** Julia Furtado
**Trilha:** Desenvolvimento com Dart

## Descrição
O FinControl é um gerenciador financeiro em Dart que roda no terminal. Permite cadastrar receitas e despesas, listar, filtrar, remover e ver o resumo financeiro com saldo e gastos por categoria.

## Funcionalidades
- Cadastrar receita e despesa com descrição, valor e categoria
- Listar todas as movimentações
- Remover movimentação por ID
- Filtrar por tipo (receita/despesa) e por categoria
- Exibir resumo: total de receitas, despesas, saldo e gastos por categoria
- Validação de dados e tratamento de erros com try/catch
- Resumo assíncrono com Future.delayed simulando carregamento

## Como executar
```bash
dart run bin/main.dart