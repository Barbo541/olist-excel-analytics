let
    Fonte = stg_payments,
    Agrupado = Table.Group(Fonte,{"payment_type"},{
        {"Registros",each Table.RowCount(_),Int64.Type},{"Pedidos",each List.Count(List.Distinct([order_id])),Int64.Type},
        {"Valor",each Number.Round(List.Sum([payment_value]),2),Currency.Type},{"Valor médio / registro",each Number.Round(List.Average([payment_value]),2),Currency.Type}
    }),
    Ren=Table.RenameColumns(Agrupado,{{"payment_type","Meio"}}),
    Ord=Table.Sort(Ren,{{"Valor",Order.Descending}})
in Ord
