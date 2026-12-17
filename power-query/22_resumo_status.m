let
    Fonte = fact_orders,
    Agrupado = Table.Group(Fonte,{"order_status"},{{"Pedidos",each Table.RowCount(_),Int64.Type}}),
    Total = List.Sum(Agrupado[Pedidos]),
    Part = Table.AddColumn(Agrupado,"Participação",each [Pedidos]/Total,Percentage.Type),
    Ren = Table.RenameColumns(Part,{{"order_status","Status"}}),
    Ord = Table.Sort(Ren,{{"Pedidos",Order.Descending}})
in Ord
