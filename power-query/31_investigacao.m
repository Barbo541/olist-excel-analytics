let
    Fonte = anl_orders,
    Filtrar=Table.SelectRows(Fonte, each [alerta_qualidade]=1 or [classe_conciliacao]<>"Conciliado ao centavo"),
    Abs=Table.AddColumn(Filtrar,"_abs",each Number.Abs([diferenca_conciliacao]),Currency.Type),
    Sort=Table.Sort(Abs,{{"_abs",Order.Descending},{"data_compra",Order.Ascending}}),
    Top=Table.FirstN(Sort,500),
    Sel=Table.SelectColumns(Top,{"order_id","data_compra","order_status","uf_cliente","valor_produtos","valor_frete","valor_pagamentos","diferenca_conciliacao","classe_conciliacao","satisfacao","alerta_qualidade","regras_acionadas"}),
    Ren=Table.RenameColumns(Sel,{{"order_status","status"}})
in Ren
