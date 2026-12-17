let
    Fonte = Csv.Document(File.Contents(pPastaDados & "\\olist_products_dataset.csv"), [Delimiter=",", Columns=9, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Cabecalhos = Table.PromoteHeaders(Fonte, [PromoteAllScalars=true]),
    Tipos = Table.TransformColumnTypes(Cabecalhos, {
        {"product_id", type text}, {"product_category_name", type text}, {"product_name_lenght", Int64.Type},
        {"product_description_lenght", Int64.Type}, {"product_photos_qty", Int64.Type}, {"product_weight_g", Int64.Type},
        {"product_length_cm", Int64.Type}, {"product_height_cm", Int64.Type}, {"product_width_cm", Int64.Type}
    }),
    Categoria = Table.ReplaceValue(Tipos, null, "sem_categoria", Replacer.ReplaceValue, {"product_category_name"})
in Categoria
