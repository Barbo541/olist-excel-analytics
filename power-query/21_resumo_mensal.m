let
    Fonte = anl_orders,
    Agrupado = Table.Group(Fonte,{"mes_compra"},{
        {"Pedidos", each Table.RowCount(_), Int64.Type},
        {"Valor produtos", each Number.Round(List.Sum([valor_produtos]),2), Currency.Type},
        {"Frete", each Number.Round(List.Sum([valor_frete]),2), Currency.Type},
        {"Pagamentos", each Number.Round(List.Sum([valor_pagamentos]),2), Currency.Type},
        {"Entregas válidas", each List.Sum([entrega_valida]), Int64.Type},
        {"No prazo", each List.Sum([no_prazo]), Int64.Type},
        {"Pedidos com itens", each List.Sum([pedido_com_itens]), Int64.Type},
        {"Baixa satisfação", each List.Sum([baixa_satisfacao_comercial]), Int64.Type}
    }),
    TaxaPrazo = Table.AddColumn(Agrupado,"Taxa no prazo",each if [Entregas válidas]=0 then null else [No prazo]/[Entregas válidas],Percentage.Type),
    TaxaBaixa = Table.AddColumn(TaxaPrazo,"Taxa baixa satisfação",each if [Pedidos com itens]=0 then null else [Baixa satisfação]/[Pedidos com itens],Percentage.Type),
    Renomear = Table.RenameColumns(TaxaBaixa,{{"mes_compra","Mês"}}),
    Ordenar = Table.Sort(Renomear,{{"Mês",Order.Ascending}})
in Ordenar
