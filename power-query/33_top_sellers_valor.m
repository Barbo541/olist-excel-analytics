let
    Fonte = resumo_vendedores,
    Top10 = Table.FirstN(Fonte,10),
    Saida = Table.SelectColumns(Top10,{"Seller","UF","Pedidos associados","Itens","Categorias","Valor produtos","Taxa no prazo associada"}),
    Ren = Table.RenameColumns(Saida,{{"Pedidos associados","Pedidos"},{"Taxa no prazo associada","Taxa no prazo"}})
in Ren
