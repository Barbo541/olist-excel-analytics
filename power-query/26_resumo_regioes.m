let
    Fonte = anl_orders,
    Agrupado = Table.Group(Fonte,{"uf_cliente"},{
        {"Pedidos",each Table.RowCount(_),Int64.Type},
        {"Pedidos com itens",each List.Sum([pedido_com_itens]),Int64.Type},
        {"Valor produtos",each Number.Round(List.Sum([valor_produtos]),2),Currency.Type},
        {"Clientes únicos",each List.Count(List.Distinct([customer_unique_id])),Int64.Type},
        {"Baixa satisfação",each List.Sum([baixa_satisfacao_comercial]),Int64.Type},
        {"Entregas válidas",each List.Sum([entrega_valida]),Int64.Type},
        {"No prazo",each List.Sum([no_prazo]),Int64.Type}
    }),
    TaxaBaixa=Table.AddColumn(Agrupado,"Taxa baixa",each if [Pedidos com itens]=0 then null else [Baixa satisfação]/[Pedidos com itens],Percentage.Type),
    TaxaPrazo=Table.AddColumn(TaxaBaixa,"Taxa no prazo",each if [Entregas válidas]=0 then null else [No prazo]/[Entregas válidas],Percentage.Type),
    Ren=Table.RenameColumns(TaxaPrazo,{{"uf_cliente","UF"}}),
    Sel=Table.SelectColumns(Ren,{"UF","Pedidos","Valor produtos","Clientes únicos","Baixa satisfação","Taxa baixa","Entregas válidas","No prazo","Taxa no prazo"}),
    Ord=Table.Sort(Sel,{{"Valor produtos",Order.Descending}})
in Ord
