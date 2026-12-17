let
    Fonte = anl_order_category,
    Agrupado = Table.Group(Fonte,{"categoria_chave","categoria_exibicao"},{
        {"Pedidos",each Table.RowCount(_),Int64.Type},{"Itens",each List.Sum([qtd_itens]),Int64.Type},
        {"Valor produtos",each Number.Round(List.Sum([valor_produtos]),2),Currency.Type},{"Frete",each Number.Round(List.Sum([valor_frete]),2),Currency.Type},
        {"Baixa satisfação",each Table.RowCount(Table.SelectRows(_, each [satisfacao]="Baixa")),Int64.Type},
        {"Alta satisfação",each Table.RowCount(Table.SelectRows(_, each [satisfacao]="Alta")),Int64.Type},
        {"Sem avaliação",each Table.RowCount(Table.SelectRows(_, each [satisfacao]="Sem avaliação")),Int64.Type},
        {"Entregas válidas",each List.Sum([entrega_valida]),Int64.Type},{"No prazo",each List.Sum([no_prazo]),Int64.Type}
    }),
    TaxaBaixa = Table.AddColumn(Agrupado,"Taxa baixa",each if [Pedidos]=0 then null else [Baixa satisfação]/[Pedidos],Percentage.Type),
    TaxaPrazo = Table.AddColumn(TaxaBaixa,"Taxa no prazo",each if [Entregas válidas]=0 then null else [No prazo]/[Entregas válidas],Percentage.Type),
    Ren = Table.RenameColumns(TaxaPrazo,{{"categoria_chave","Categoria-chave"},{"categoria_exibicao","Categoria"}}),
    Ord = Table.Sort(Ren,{{"Valor produtos",Order.Descending}}),
    Sel = Table.SelectColumns(Ord,{"Categoria-chave","Categoria","Pedidos","Itens","Valor produtos","Frete","Baixa satisfação","Taxa baixa","Alta satisfação","Sem avaliação","Entregas válidas","No prazo","Taxa no prazo"})
in Sel
