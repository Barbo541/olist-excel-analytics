# Validação analítica e operacional

Data da validação: 16/12/2026.

- Atualização realizada no Excel Desktop.
- 30 consultas Power Query disponíveis.
- 25 de 25 controles analíticos e de integridade conferidos.
- Resultados correspondentes à baseline do projeto.

| Indicador | Valor validado |
|---|---:|
| Pedidos | 99.441 |
| Pedidos com itens | 98.666 |
| Itens | 112.650 |
| Valor produtos | R$ 13.591.643,70 |
| Valor frete | R$ 2.251.909,54 |
| Pagamentos | R$ 16.008.872,12 |
| Entregas válidas | 96.470 |
| No prazo | 89.936 |
| Pedidos com alerta | 1.373 |
| RQ001 | 8 |
| RQ002 | 6 |
| RQ003 | 1.359 |
| Pedidos avaliados | 98.673 |
| Linhas de avaliação | 99.224 |
| Vendedores | 3.095 |
| Categorias | 74 |
| Baixa satisfação | 13.849 |
| Divergências acima de R$ 0,01 | 303 |

Taxa de entrega no prazo: 93,23%.

Os resultados são históricos e não demonstram causalidade.
Divergências financeiras constituem evidências para investigação,
não comprovação de cobrança indevida.

## Controles adicionais de integridade

| Controle | Esperado | Validado |
|---|---:|---:|
| Chaves duplicadas na dimensão de categorias | 0 | 0 |
| Diferença de itens por categoria | 0 | 0 |
| Diferença de produtos por categoria | 0 | 0 |
| Diferença de frete por categoria | 0 | 0 |
| Diferença de itens por vendedor | 0 | 0 |
| Diferença de produtos por vendedor | 0 | 0 |
| Diferença de frete por vendedor | 0 | 0 |

A dimensão de categorias contém 74 chaves únicas.
Os totais de itens, produtos e frete foram reconciliados
com as respectivas fontes de origem.

## Tratamento de privacidade

Valores incompatíveis com o campo de cidade dos vendedores
foram tratados no Power Query.

Os registros comerciais foram preservados e os 25 controles
permaneceram aprovados após a atualização.