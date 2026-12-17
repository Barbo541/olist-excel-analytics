let
    Fonte = Csv.Document(File.Contents(pPastaDados & "\\olist_orders_dataset.csv"), [Delimiter=",", Columns=8, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Cabecalhos = Table.PromoteHeaders(Fonte, [PromoteAllScalars=true]),
    Tipos = Table.TransformColumnTypes(Cabecalhos, {
        {"order_id", type text}, {"customer_id", type text}, {"order_status", type text},
        {"order_purchase_timestamp", type datetime}, {"order_approved_at", type datetime},
        {"order_delivered_carrier_date", type datetime}, {"order_delivered_customer_date", type datetime},
        {"order_estimated_delivery_date", type datetime}
    }, "en-US")
in Tipos
