let
    Fonte = anl_orders,
    Agrupado = Table.Group(Fonte,{"classe_conciliacao"},{
        {"Pedidos",each Table.RowCount(_),Int64.Type},
        {"Produtos+frete",each Number.Round(List.Sum(List.Transform(List.Zip({[valor_produtos],[valor_frete]}), each _{0}+_{1})),2),Currency.Type},
        {"Pagamentos",each Number.Round(List.Sum([valor_pagamentos]),2),Currency.Type},
        {"Diferença líquida",each Number.Round(List.Sum([diferenca_conciliacao]),2),Currency.Type},
        {"Diferença absoluta",each Number.Round(List.Sum(List.Transform([diferenca_conciliacao], Number.Abs)),2),Currency.Type}
    }),
    Ren=Table.RenameColumns(Agrupado,{{"classe_conciliacao","Classe"}}),
    Ordem = {"Conciliado ao centavo","Diferença de até R$ 0,01","Diferença maior que R$ 0,01","Sem itens","Sem pagamento"},
    Pos=Table.AddColumn(Ren,"_ord",each List.PositionOf(Ordem,[Classe]),Int64.Type),
    Sort=Table.Sort(Pos,{{"_ord",Order.Ascending}}),
    Out=Table.RemoveColumns(Sort,{"_ord"})
in Out
