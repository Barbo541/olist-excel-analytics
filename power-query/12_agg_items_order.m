let
    Fonte = stg_order_items,
    Agrupado = Table.Group(Fonte, {"order_id"}, {
        {"qtd_itens", each Table.RowCount(_), Int64.Type},
        {"valor_produtos", each Number.Round(List.Sum([price]),2), Currency.Type},
        {"valor_frete", each Number.Round(List.Sum([freight_value]),2), Currency.Type}
    })
in Agrupado
