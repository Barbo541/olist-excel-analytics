# Arquitetura

## Escopo

O produto é um case de Excel + Power Query.

## Camadas

1. `data/raw` — sete CSVs originais.
2. `power-query` — ingestão, tipagem, regras e tabelas analíticas.
3. `excel/Olist_Analise_Comercial.xlsx` — análise, investigação, gráficos, dashboard e documentação.

## Princípios

- pedido, item, pagamento e avaliação possuem grãos distintos;
- itens e pagamentos são agregados separadamente antes da conciliação;
- reviews são consolidados por pedido;
- baixa satisfação comercial usa pedidos com itens;
- dados sem categoria são tratados como `Sem categoria`;
- recursos entram apenas quando resolvem uma necessidade analítica.
