let
    Fonte = Csv.Document(
        File.Contents(pPastaDados & "\olist_sellers_dataset.csv"),
        [Delimiter=",", Columns=4, Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),

    Cabecalhos = Table.PromoteHeaders(
        Fonte,
        [PromoteAllScalars=true]
    ),

    Tipos = Table.TransformColumnTypes(Cabecalhos, {
        {"seller_id", type text},
        {"seller_zip_code_prefix", type text},
        {"seller_city", type text},
        {"seller_state", type text}
    }),

    CidadeTratada = Table.TransformColumns(Tipos, {
        {"seller_city", each
            if _ = null then "Cidade não informada"
            else if Text.Trim(_) = "" then "Cidade não informada"
            else if Text.Contains(_, "@") then "Cidade inválida"
            else Text.Trim(_),
        type text}
    })

in
    CidadeTratada
