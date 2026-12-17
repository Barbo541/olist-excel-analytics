let
    Fonte = anl_items_enriched,
    Agrupado = Table.Group(Fonte,{"order_id","categoria_chave","categoria_exibicao"},{
        {"qtd_itens", each Table.RowCount(_), Int64.Type},
        {"valor_produtos", each Number.Round(List.Sum([price]),2), Currency.Type},
        {"valor_frete", each Number.Round(List.Sum([freight_value]),2), Currency.Type},
        {"satisfacao", each List.First([satisfacao]), type text},
        {"entrega_valida", each List.First([entrega_valida]), Int64.Type},
        {"no_prazo", each List.First([no_prazo]), Int64.Type}
    })
in Agrupado
