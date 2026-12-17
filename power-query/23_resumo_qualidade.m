let
    Fonte = #table(type table [Regra=text, Descrição=text, Casos=Int64.Type, Severidade=text],{
        {"RQ001","Pedido entregue sem data de entrega",List.Sum(fact_orders[RQ001]),"Alta"},
        {"RQ002","Pedido cancelado com data de entrega",List.Sum(fact_orders[RQ002]),"Média"},
        {"RQ003","Envio à transportadora anterior à aprovação",List.Sum(fact_orders[RQ003]),"Média"}
    })
in Fonte
