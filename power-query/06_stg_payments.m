let
    Fonte = Csv.Document(File.Contents(pPastaDados & "\\olist_order_payments_dataset.csv"), [Delimiter=",", Columns=5, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Cabecalhos = Table.PromoteHeaders(Fonte, [PromoteAllScalars=true]),
    Tipos = Table.TransformColumnTypes(Cabecalhos, {
        {"order_id", type text}, {"payment_sequential", Int64.Type}, {"payment_type", type text},
        {"payment_installments", Int64.Type}, {"payment_value", Currency.Type}
    }, "en-US")
in Tipos
