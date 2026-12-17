# Regras de negócio

## Qualidade
- RQ001: pedido `delivered` sem data de entrega.
- RQ002: pedido `canceled` com data de entrega.
- RQ003: envio à transportadora anterior à aprovação, comparando timestamps diretamente.

## Prazo
Entrega válida: `delivered` com entrega real e data estimada preenchidas.

No prazo: dia da entrega real <= dia estimado.

## Satisfação
Reviews são consolidados por `order_id`.

- Alta: média >= 4
- Baixa: média <= 2
- Neutra: média entre 2 e 4
- Sem avaliação: pedido sem review

O indicador comercial de baixa satisfação usa pedidos com itens.

## Conciliação
Itens e pagamentos são agregados separadamente por `order_id`.

Diferença = pagamentos - (produtos + frete).

Uma divergência indica necessidade de investigação; não prova cobrança indevida.
