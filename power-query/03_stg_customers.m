let
    Fonte = Csv.Document(File.Contents(pPastaDados & "\\olist_customers_dataset.csv"), [Delimiter=",", Columns=5, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Cabecalhos = Table.PromoteHeaders(Fonte, [PromoteAllScalars=true]),
    Tipos = Table.TransformColumnTypes(Cabecalhos, {
        {"customer_id", type text}, {"customer_unique_id", type text}, {"customer_zip_code_prefix", type text},
        {"customer_city", type text}, {"customer_state", type text}
    })
in Tipos
