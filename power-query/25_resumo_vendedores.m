let
    Fonte = anl_items_enriched,
    Agrupado = Table.Group(Fonte,{"seller_id","cidade_seller","uf_seller"},{
        {"Pedidos associados", each List.Count(List.Distinct([order_id])), Int64.Type},
        {"Itens", each Table.RowCount(_), Int64.Type},
        {"Categorias", each List.Count(List.Distinct([categoria_chave])), Int64.Type},
        {"Valor produtos", each Number.Round(List.Sum([price]),2), Currency.Type},
        {"Frete", each Number.Round(List.Sum([freight_value]),2), Currency.Type},
        {"Baixa satisfação associada", each let T=Table.Distinct(Table.SelectColumns(_,{"order_id","satisfacao"}),{"order_id"}) in Table.RowCount(Table.SelectRows(T, each [satisfacao]="Baixa")), Int64.Type},
        {"Pedidos válidos prazo", each let T=Table.Distinct(Table.SelectColumns(_,{"order_id","entrega_valida"}),{"order_id"}) in List.Sum(T[entrega_valida]), Int64.Type},
        {"Pedidos no prazo", each let T=Table.Distinct(Table.SelectColumns(_,{"order_id","no_prazo"}),{"order_id"}) in List.Sum(T[no_prazo]), Int64.Type}
    }),
    TaxaBaixa = Table.AddColumn(Agrupado,"Taxa baixa associada",each if [Pedidos associados]=0 then null else [Baixa satisfação associada]/[Pedidos associados],Percentage.Type),
    TaxaPrazo = Table.AddColumn(TaxaBaixa,"Taxa no prazo associada",each if [Pedidos válidos prazo]=0 then null else [Pedidos no prazo]/[Pedidos válidos prazo],Percentage.Type),
    Ren = Table.RenameColumns(TaxaPrazo,{{"seller_id","Seller"},{"cidade_seller","Cidade"},{"uf_seller","UF"}}),
    Sel = Table.SelectColumns(Ren,{"Seller","Cidade","UF","Pedidos associados","Itens","Categorias","Valor produtos","Frete","Baixa satisfação associada","Taxa baixa associada","Taxa no prazo associada"}),
    Ord = Table.Sort(Sel,{{"Valor produtos",Order.Descending}})
in Ord
