let
    Fonte = stg_payments,
    Agrupado = Table.Group(Fonte, {"order_id"}, {
        {"qtd_pagamentos", each Table.RowCount(_), Int64.Type},
        {"valor_pagamentos", each Number.Round(List.Sum([payment_value]),2), Currency.Type}
    })
in Agrupado
