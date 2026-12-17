# Análise Comercial Olist

Projeto de análise descritiva e diagnóstica em **Excel + Power Query**, com dados públicos históricos da Olist.


## Dashboard executivo

![Dashboard executivo Olist](assets/dashboard_excel.png)
## Pergunta de negócio

Quais problemas comerciais, operacionais e de experiência do cliente merecem prioridade de investigação?

## Arquivo e atualização

Abra `excel/Olist_Analise_Comercial.xlsx` no Excel Desktop. Use **Dados → Atualizar Tudo**, aguarde a conclusão e salve o arquivo. As 30 consultas nativas leem os sete arquivos existentes em `data/raw` e alimentam 14 tabelas analíticas.

Se a pasta do projeto for movida, ajuste o parâmetro `pPastaDados` no Power Query para o novo endereço de `data/raw` antes de atualizar. Mantenha os nomes e as colunas dos arquivos de origem.

## Ciclo de Análise de Dados

1. **Entender:** definir a pergunta, os indicadores e as decisões que a análise pode apoiar.
2. **Obter:** utilizar os sete conjuntos de dados históricos de pedidos, itens, clientes, produtos, vendedores, pagamentos e avaliações.
3. **Validar e Preparar:** tipar os dados, preservar os grãos, consolidar avaliações por pedido e agregar itens e pagamentos separadamente antes da conciliação.
4. **Analisar:** examinar evolução mensal, entrega, categorias, vendedores, regiões, pagamentos e satisfação.
5. **Comunicar:** apresentar dashboard, conclusões, limitações e fila de investigação.
6. **Agir e Acompanhar:** priorizar casos, investigar causas e acompanhar os indicadores após novas atualizações.

## Análises disponíveis

As oito abas principais cobrem dashboard executivo, evolução comercial, entrega e qualidade, categorias, vendedores, clientes e regiões, pagamentos e conciliação, e satisfação. As abas de apoio contêm investigação, base de exploração, controles, dicionário e metodologia.

## Baseline

| Controle | Esperado |
|---|---:|
| Pedidos | 99.441 |
| Pedidos com itens | 98.666 |
| Itens | 112.650 |
| Valor de produtos | R$ 13.591.643,70 |
| Frete | R$ 2.251.909,54 |
| Pagamentos | R$ 16.008.872,12 |
| Entregas válidas | 96.470 |
| Entregas no prazo | 89.936 |
| Taxa no prazo | 93,23% |
| RQ001 | 8 |
| RQ002 | 6 |
| RQ003 | 1.359 |
| Pedidos distintos com alerta | 1.373 |
| Pedidos avaliados | 98.673 |
| Linhas de avaliação | 99.224 |
| Vendedores | 3.095 |
| Categorias | 74 |
| Baixa satisfação comercial | 13.849 |
| Divergências de conciliação acima de R$ 0,01 | 303 |

## Conclusões e próximas ações

- A RQ003 concentra os alertas identificados: investigar os 1.359 registros com entrega à transportadora anterior à aprovação, comparando timestamps completos e verificando a origem dos eventos.
- As 303 divergências financeiras acima de R$ 0,01 merecem conciliação individual, preservando a agregação separada de itens e pagamentos.
- Os 13.849 pedidos comerciais com baixa satisfação justificam investigação por categoria, vendedor e situação de entrega. Priorizar segmentos considerando volume e taxa, e verificar hipóteses antes de atribuir causas.
- A pontualidade de 93,23% se refere às 96.470 entregas válidas; não usar todos os pedidos como denominador desse indicador.

## Limitações e interpretação

Os dados são históricos e não representam a operação atual. Associação entre atraso e satisfação não demonstra causalidade. Divergência de conciliação não significa automaticamente cobrança incorreta. `customer_id` e `customer_unique_id` representam conceitos diferentes. Um pedido pode participar de mais de uma categoria ou vendedor; seus totais associados não devem ser somados como pedidos distintos globais.

A avaliação é consolidada por pedido. A fila de investigação apresenta até 500 casos conforme a ordenação definida na consulta, não o universo completo de ocorrências. Os resultados dependem da cobertura e da qualidade dos arquivos de origem.

Os resultados da validação estão documentados em [docs/VALIDACAO.md](docs/VALIDACAO.md).



## Reprodutibilidade

Os sete CSVs originais devem ser colocados em `data/raw/`.
Abra `excel/Olist_Analise_Comercial.xlsx` no Excel Desktop.
Configure o parâmetro `pPastaDados` para a pasta local dos dados
e execute **Dados → Atualizar Tudo**.

Os arquivos M em `power-query/` documentam as consultas utilizadas.

## Validação

Em 16/12/2026, a atualização no Excel Desktop foi realizada
e os 25 controles analíticos e de integridade corresponderam aos valores esperados.

## Fonte dos dados

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), publicado no Kaggle.
Licença dos dados: [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). Os dados foram tratados, agregados e transformados para fins de análise. Os materiais derivados sujeitos a essa licença seguem suas condições.

Projeto independente de análise educacional e demonstrativa.
Os CSVs originais não são distribuídos neste repositório.

## Autoria e propriedade intelectual

Copyright (c) 2026 Marcos Barbosa.

Projeto independente desenvolvido para fins educacionais,
demonstrativos e de portfólio profissional.

A implementação analítica original, as consultas Power Query,
a documentação e a estrutura desenvolvidas pelo autor não são
oferecidas sob uma licença de código aberto.

Os direitos sobre as contribuições originais são reservados,
respeitadas as permissões legais aplicáveis e os termos do GitHub.

Os dados originais pertencem aos respectivos titulares e foram
obtidos do Brazilian E-Commerce Public Dataset by Olist.

Os materiais derivados sujeitos à licença dos dados são
disponibilizados sob CC BY-NC-SA 4.0:

https://creativecommons.org/licenses/by-nc-sa/4.0/

Este projeto não possui vínculo oficial com a Olist ou a Microsoft.
