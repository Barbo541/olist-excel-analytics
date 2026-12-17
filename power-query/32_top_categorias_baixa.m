let
    Fonte = resumo_categorias,
    Ordenado = Table.Sort(Fonte,{{"Baixa satisfação",Order.Descending},{"Pedidos",Order.Descending},{"Categoria",Order.Ascending}}),
    Top10 = Table.FirstN(Ordenado,10),
    Saida = Table.SelectColumns(Top10,{"Categoria","Baixa satisfação"}),
    Ren = Table.RenameColumns(Saida,{{"Baixa satisfação","Pedidos baixa"}})
in Ren
