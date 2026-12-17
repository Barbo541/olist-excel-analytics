let
    Fonte = stg_order_items,
    JProd = Table.NestedJoin(Fonte,{"product_id"},stg_products,{"product_id"},"prod",JoinKind.LeftOuter),
    EProd = Table.ExpandTableColumn(JProd,"prod",{"product_category_name"},{"categoria_chave"}),
    CatKey = Table.TransformColumns(EProd,{{"categoria_chave", each if _=null or Text.Trim(_)="" then "sem_categoria" else _, type text}}),
    JNome = Table.NestedJoin(CatKey,{"categoria_chave"},dim_categoria_nome,{"categoria_chave"},"cat",JoinKind.LeftOuter),
    ENome = Table.ExpandTableColumn(JNome,"cat",{"categoria"},{"categoria"}),
    CatFallback = Table.AddColumn(ENome,"categoria_exibicao",each if [categoria]=null then Text.Proper(Text.Replace([categoria_chave],"_"," ")) else [categoria],type text),
    JSeller = Table.NestedJoin(CatFallback,{"seller_id"},stg_sellers,{"seller_id"},"seller",JoinKind.LeftOuter),
    ESeller = Table.ExpandTableColumn(JSeller,"seller",{"seller_city","seller_state"},{"cidade_seller","uf_seller"}),
    JOrder = Table.NestedJoin(ESeller,{"order_id"},anl_orders,{"order_id"},"ord",JoinKind.LeftOuter),
    EOrder = Table.ExpandTableColumn(JOrder,"ord",{"mes_compra","ano_compra","order_status","uf_cliente","satisfacao","entrega_valida","no_prazo","alerta_qualidade"},{"mes_compra","ano_compra","status","uf_cliente","satisfacao","entrega_valida","no_prazo","alerta_qualidade"})
in EOrder
