let
    Fonte = Csv.Document(File.Contents(pPastaDados & "\\olist_order_items_dataset.csv"), [Delimiter=",", Columns=7, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Cabecalhos = Table.PromoteHeaders(Fonte, [PromoteAllScalars=true]),
    Tipos = Table.TransformColumnTypes(Cabecalhos, {
        {"order_id", type text}, {"order_item_id", Int64.Type}, {"product_id", type text}, {"seller_id", type text},
        {"shipping_limit_date", type datetime}, {"price", Currency.Type}, {"freight_value", Currency.Type}
    }, "en-US")
in Tipos
