# Exemplo: Processando PDF com MarkItDown

## Cenário

Usuário anexa um PDF de relatório financeiro com 10 páginas.

## Sem MarkItDown (método antigo)

```
Usuário: [anexa relatorio.pdf]
Hermes: [read_file relatorio.pdf]
        → Recebe binário/texto bruto
        → ~15.000 tokens entram no contexto
        → Estrutura perdida (tabelas viram bagunça)
        → Difícil de entender e processar
```

## Com MarkItDown (automático)

```
Usuário: [anexa relatorio.pdf]
Hermes: [detecta .pdf]
        → [markitdown relatorio.pdf]
        → Recebe Markdown estruturado
        → ~4.000 tokens entram no contexto (73% economia)
        → Estrutura preservada:
            • # Títulos como headings
            • Tabelas como tabelas MD
            • Listas como listas
            • Links preservados
        → Fácil de entender e processar
```

## Exemplo de Output

**Entrada:** PDF com tabela de vendas

**Saída MarkItDown:**

```markdown
# Relatório de Vendas - Q2 2026

## Resumo Executivo

O trimestre registrou crescimento de 15% em relação ao Q1...

## Tabela de Vendas por Região

| Região | Vendas (R$) | Crescimento |
|--------|-------------|-------------|
| Sul    | 1.200.000   | +12%        |
| Sudeste| 3.500.000   | +18%        |
| Norte  | 800.000     | +8%         |

## Conclusões

1. Expansão no Sudeste foi o destaque
2. Norte precisa de atenção
3. Metas foram atingidas em todas as regiões
```

## Benefícios Visíveis

1. **Token efficiency**: 15K → 4K tokens
2. **Estrutura preservada**: Tabelas legíveis
3. **Processamento mais rápido**: Menos contexto pra IA analisar
4. **Resultado melhor**: IA entende melhor o documento
