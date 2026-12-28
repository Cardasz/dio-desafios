# Evolução para BI

Proposta futura de leitura, separada do modelo OLTP. Começar pela integração por assunto de clientes, produtos, parceiros e operações. Na linha de Inmon, reconciliar identidades entre fontes, manter chaves de origem, vigência e data de carga e padronizar estados, unidade monetária e fuso. O mesmo CNPJ em papéis diferentes não autoriza mesclar fatos. Resolver a identidade em ambiente restrito.

Na abordagem dimensional de Kimball e Ross, declarar o grão antes das medidas e compartilhar dimensões conformadas de data, produto, vendedor e cliente pseudonimizado nos processos em que façam sentido.

| Processo | Uma linha de fato | Medidas e dimensões |
|---|---|---|
| Venda | Pedido e sequência | Quantidade e valor de linha por produto, vendedor e data da compra |
| Frete | Pedido | Frete contratado por data e cliente, sem repetição por item |
| Faturamento | Item de documento fiscal futuro | Valor faturado por emissão e produto. Requer fonte fiscal |
| Financeiro | Referência de transação | Contagem de recusas e capturas menos estornos aprovados por dia e meio |
| Estoque | Produto, unidade e fim do dia | Saldo por unidade. Usar última posição do período, sem somar dias |
| Entrega | Remessa | Tempo do despacho ao recebimento e atraso por operador |
| Cancelamento | Mudança para CANCELADO | Contagem de pedidos por data do evento. Requer captura de alterações |
| Desempenho de vendedor | Mesma linha da venda | Receita comercial bruta e unidades por parceiro, com regra explícita para cancelados |

No Power BI, relacionar dimensões às tabelas de fatos em 1:N. Usar datas distintas para compra, expedição e recebimento. Versionar atributos de produto se for necessário analisar a categoria da época. Antes da primeira carga, definir captura incremental de alterações para saldos e estados, pois uma fotografia atual não recupera o passado.

Uma compra de duas linhas, três eventos financeiros e duas remessas produziria doze linhas em uma junção direta por pedido. Agregar cada processo ao pedido antes de reconciliar. Não atribuir atraso a vendedor nem estorno a produto sem vínculo adicional ou regra de rateio. Venda, captura e emissão fiscal medem eventos distintos.
