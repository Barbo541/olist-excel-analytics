let
    Fonte = Table.SelectRows(anl_orders, each [pedido_com_itens]=1),
    Agrupado=Table.Group(Fonte,{"satisfacao"},{
        {"Pedidos",each Table.RowCount(_),Int64.Type},{"Entregas válidas",each List.Sum([entrega_valida]),Int64.Type},{"No prazo",each List.Sum([no_prazo]),Int64.Type}
    }),
    Total=List.Sum(Agrupado[Pedidos]),
    Taxa=Table.AddColumn(Agrupado,"Taxa no prazo",each if [Entregas válidas]=0 then null else [No prazo]/[Entregas válidas],Percentage.Type),
    Part=Table.AddColumn(Taxa,"Participação",each [Pedidos]/Total,Percentage.Type),
    Pct=Table.AddColumn(Part,"Taxa no prazo (%)",each if [Taxa no prazo]=null then null else [Taxa no prazo]*100,type number),
    Ren=Table.RenameColumns(Pct,{{"satisfacao","Satisfação"}}),
    Ordem={"Alta","Neutra","Baixa","Sem avaliação"},
    Pos=Table.AddColumn(Ren,"_ord",each List.PositionOf(Ordem,[Satisfação]),Int64.Type),
    Sort=Table.Sort(Pos,{{"_ord",Order.Ascending}}),
    Out=Table.RemoveColumns(Sort,{"_ord"})
in Out
