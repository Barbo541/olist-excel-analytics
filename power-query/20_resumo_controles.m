let
    Pedidos = Table.RowCount(stg_orders),
    PedidosComItens = List.Count(List.Distinct(stg_order_items[order_id])),
    Itens = Table.RowCount(stg_order_items),
    ValorProdutos = Number.Round(List.Sum(stg_order_items[price]),2),
    ValorFrete = Number.Round(List.Sum(stg_order_items[freight_value]),2),
    Pagamentos = Number.Round(List.Sum(stg_payments[payment_value]),2),
    EntregasValidas = List.Sum(anl_orders[entrega_valida]),
    NoPrazo = List.Sum(anl_orders[no_prazo]),
    Alertas = List.Sum(anl_orders[alerta_qualidade]),
    RQ001 = List.Sum(fact_orders[RQ001]), RQ002 = List.Sum(fact_orders[RQ002]), RQ003 = List.Sum(fact_orders[RQ003]),
    Avaliados = Table.RowCount(dim_reviews_order), LinhasAvaliacao = Table.RowCount(stg_reviews),
    Vendedores = Table.RowCount(stg_sellers),
    Categorias = List.Count(List.Distinct(List.Transform(stg_products[product_category_name], each if _=null or Text.Trim(_)="" then "sem_categoria" else _))),
    Baixa = List.Sum(anl_orders[baixa_satisfacao_comercial]),
    DivMaior = Table.RowCount(Table.SelectRows(anl_orders, each [classe_conciliacao]="Diferença maior que R$ 0,01")),
    Fonte = #table(type table [Indicador=text, Valor=number, Grão=text],{
        {"Pedidos",Pedidos,"pedido"},{"Pedidos com itens",PedidosComItens,"pedido"},{"Itens",Itens,"item"},
        {"Valor produtos",ValorProdutos,"item"},{"Valor frete",ValorFrete,"item"},{"Pagamentos",Pagamentos,"pagamento"},
        {"Entregas válidas",EntregasValidas,"pedido"},{"No prazo",NoPrazo,"pedido"},{"Pedidos com alerta",Alertas,"pedido"},
        {"RQ001",RQ001,"pedido"},{"RQ002",RQ002,"pedido"},{"RQ003",RQ003,"pedido"},
        {"Pedidos avaliados",Avaliados,"pedido"},{"Linhas de avaliação",LinhasAvaliacao,"avaliação"},
        {"Vendedores",Vendedores,"seller"},{"Categorias",Categorias,"categoria"},{"Baixa satisfação",Baixa,"pedido"},{"Divergências > R$ 0,01",DivMaior,"pedido"}
    })
in Table.Combine({Fonte, #table(type table [Indicador=text, Valor=number, Grão=text], {
{"Chaves duplicadas - categoria", Table.RowCount(dim_categoria_nome)-Table.RowCount(Table.Distinct(dim_categoria_nome,{"categoria_chave"})), "esperado: 0"},
{"Dif. itens - categorias", List.Sum(resumo_categorias[Itens])-Itens, "esperado: 0"},
{"Dif. produtos - categorias", Number.Round(List.Sum(resumo_categorias[Valor produtos])-ValorProdutos,2), "esperado: 0"},
{"Dif. frete - categorias", Number.Round(List.Sum(resumo_categorias[Frete])-ValorFrete,2), "esperado: 0"},
{"Dif. itens - vendedores", List.Sum(resumo_vendedores[Itens])-Itens, "esperado: 0"},
{"Dif. produtos - vendedores", Number.Round(List.Sum(resumo_vendedores[Valor produtos])-ValorProdutos,2), "esperado: 0"},
{"Dif. frete - vendedores", Number.Round(List.Sum(resumo_vendedores[Frete])-ValorFrete,2), "esperado: 0"}
})})
