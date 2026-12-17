let
    Fonte = anl_orders,
    Agrupado=Table.Group(Fonte,{"mes_compra","ano_compra","order_status","uf_cliente","satisfacao","classe_conciliacao","alerta_qualidade"},{
        {"Pedidos",each Table.RowCount(_),Int64.Type},{"Valor produtos",each Number.Round(List.Sum([valor_produtos]),2),Currency.Type},
        {"Entregas válidas",each List.Sum([entrega_valida]),Int64.Type},{"No prazo",each List.Sum([no_prazo]),Int64.Type},{"Baixa satisfação",each List.Sum([baixa_satisfacao]),Int64.Type}
    }),
    Ren=Table.RenameColumns(Agrupado,{{"mes_compra","Mês"},{"ano_compra","Ano"},{"order_status","Status"},{"uf_cliente","UF"},{"satisfacao","Satisfação"},{"classe_conciliacao","Classe conciliação"},{"alerta_qualidade","Alerta qualidade"}}),
    Ord=Table.Sort(Ren,{{"Mês",Order.Ascending},{"Status",Order.Ascending},{"UF",Order.Ascending}})
in Ord
