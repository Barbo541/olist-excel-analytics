let
    Fonte = stg_orders,
    DataCompra = Table.AddColumn(Fonte, "data_compra", each Date.From([order_purchase_timestamp]), type date),
    MesCompra = Table.AddColumn(DataCompra, "mes_compra", each Date.ToText([data_compra], "yyyy-MM"), type text),
    AnoCompra = Table.AddColumn(MesCompra, "ano_compra", each Date.Year([data_compra]), Int64.Type),
    RQ001 = Table.AddColumn(AnoCompra, "RQ001", each if [order_status]="delivered" and [order_delivered_customer_date]=null then 1 else 0, Int64.Type),
    RQ002 = Table.AddColumn(RQ001, "RQ002", each if [order_status]="canceled" and [order_delivered_customer_date]<>null then 1 else 0, Int64.Type),
    RQ003 = Table.AddColumn(RQ002, "RQ003", each if [order_approved_at]<>null and [order_delivered_carrier_date]<>null and [order_delivered_carrier_date] < [order_approved_at] then 1 else 0, Int64.Type),
    Alerta = Table.AddColumn(RQ003, "alerta_qualidade", each if [RQ001]+[RQ002]+[RQ003] > 0 then 1 else 0, Int64.Type),
    Regras = Table.AddColumn(Alerta, "regras_acionadas", each Text.Combine(List.RemoveNulls({if [RQ001]=1 then "RQ001" else null, if [RQ002]=1 then "RQ002" else null, if [RQ003]=1 then "RQ003" else null}), ";"), type text),
    EntregaValida = Table.AddColumn(Regras, "entrega_valida", each if [order_status]="delivered" and [order_delivered_customer_date]<>null and [order_estimated_delivery_date]<>null then 1 else 0, Int64.Type),
    NoPrazo = Table.AddColumn(EntregaValida, "no_prazo", each if [entrega_valida]=1 and Date.From([order_delivered_customer_date]) <= Date.From([order_estimated_delivery_date]) then 1 else 0, Int64.Type),
    DiasAtraso = Table.AddColumn(NoPrazo, "dias_atraso_entrega", each if [entrega_valida]=1 then Duration.Days(Date.From([order_delivered_customer_date]) - Date.From([order_estimated_delivery_date])) else null, Int64.Type)
in DiasAtraso
