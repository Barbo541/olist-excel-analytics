let
    Fonte = stg_reviews,
    Agrupado = Table.Group(Fonte, {"order_id"}, {
        {"qtd_reviews", each Table.RowCount(_), Int64.Type},
        {"review_score_medio", each Number.Round(List.Average([review_score]), 2), type number},
        {"qtd_comentarios", each Table.RowCount(Table.SelectRows(_, each [review_comment_message]<>null and Text.Trim([review_comment_message])<>"")), Int64.Type}
    }),
    Classe = Table.AddColumn(Agrupado, "satisfacao", each if [review_score_medio]>=4 then "Alta" else if [review_score_medio]<=2 then "Baixa" else "Neutra", type text)
in Classe
