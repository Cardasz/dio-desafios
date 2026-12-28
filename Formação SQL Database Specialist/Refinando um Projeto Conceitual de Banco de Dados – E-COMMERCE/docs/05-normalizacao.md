# Dependências e normalização

A análise considera o estado válido em um instante, uma moeda, um provedor e apenas as dependências assumidas nas regras. Para cada linha, a PK é a primeira chave indicada. Ela determina todos os atributos da última coluna. Cada chave alternativa também determina a PK e, por transitividade, toda a linha. O sinal + forma uma chave composta.

| Relação | Chaves candidatas | Atributos determinados pela PK |
|---|---|---|
| cliente | id_cliente | endereco |
| pessoa_fisica | id_cliente ou cpf | cpf, nome |
| pessoa_juridica | id_cliente ou cnpj | cnpj, razao_social |
| forma_pagamento | id_forma_pagamento | id_cliente, modalidade, token_cartao, validade, ativa |
| pedido | id_pedido | id_cliente, comprado_em, descricao, status_pedido, endereco_entrega, frete, prazo_devolucao_dias |
| entrega | id_entrega ou codigo_rastreio | id_pedido, codigo_rastreio, status_entrega, transportadora, enviado_em, previsao_em, entregue_em |
| pagamento | id_pagamento | id_pedido, id_forma_pagamento, valor, status_pagamento |
| transacao | referencia | id_pagamento, operacao, resultado, valor, ocorrido_em |
| vendedor | id_vendedor | razao_social, localidade |
| produto | id_produto ou sku | sku, categoria, descricao, preco_referencia |
| oferta | id_oferta ou id_vendedor + id_produto | id_vendedor, id_produto, preco_atual, quantidade_disponivel, ativa |
| item_pedido | id_pedido + sequencia | id_oferta, quantidade, preco_unitario, descricao_compra |
| estoque | id_estoque | localidade |
| saldo | id_estoque + id_produto | quantidade |
| fornecedor | id_fornecedor ou cnpj | cnpj, razao_social |
| fornecimento | id_produto + id_fornecedor | inicio |

## Avaliação

**1FN.** Cada célula recebe um único valor de seu domínio. Instrumentos, linhas, posições e eventos ocupam linhas próprias. O endereço é uma unidade postal indivisível para esta finalidade. Se o negócio exigir pesquisa por CEP ou cidade, estruturar componentes. Validade mensal é um único período, sem lista de datas.

**2FN.** Chaves unitárias não têm subconjunto próprio relevante. Nas compostas, pedido sozinho não define quantidade, oferta, descrição ou preço da linha, e a sequência reinicia a cada pedido. Produto ou unidade isolados não determinam quantidade livre. Produto ou fornecedor isolados não definem início do vínculo. Na chave alternativa da oferta, nenhum lado determina o outro, o preço ou a cota. Logo não se assume dependência parcial de atributo não primo.

**3FN e BCNF.** Para as dependências listadas, todo determinante não trivial é superchave. Isso satisfaz BCNF e implica 3FN. Nenhuma descrição, nome, localidade ou categoria foi tomada por identificador. O preço negociado pode variar entre linhas da mesma oferta. A referência externa identifica um evento, não um grupo de eventos. O token não é tratado como identificador de conta. Se o provedor garantir token global que determine titular e validade entre cadastros repetidos, reavaliar a carteira e separar instrumento de vínculo.

Status financeiro é uma projeção operacional conciliável com o conjunto de movimentos e com cancelamentos sem captura. O agregado envolve outras linhas. Não é uma dependência transitiva interna. A regra de mesmo titular em pagamento e a cobertura dos subtipos também exigem verificações além das DFs.

## Decomposição e anomalias

Em uma relação ampla de vendas, (pedido, sequência) → oferta → produto → categoria e pedido → cliente → endereço atual. Repetir o endereço atual em cada linha exigiria atualização em massa. Manter o produto somente nas vendas impediria cadastrá-lo sem compra. Apagar a última venda eliminaria a categoria do catálogo. Separar Cliente, Produto, Oferta, Pedido e Item remove essas três anomalias.

Para a projeção das vendas, decompor primeiro os dados cadastrais por cliente e produto, depois os da oferta por sua chave e os do cabeçalho pelo pedido. Em cada passo a interseção é chave da projeção extraída, suficiente para junção binária sem perda sob as DFs assumidas. As FKs garantem a correspondência de cada linha ao pai. As DFs básicas continuam verificáveis em suas tabelas. As cadeias originais seguem por transitividade. Entidades ainda sem vendas são consultadas diretamente ou por junção externa.

O mesmo critério separa localidade do estoque de sua posição e razão social do fornecedor de seu vínculo. As associações guardam os pares reais, evitando combinações espúrias. PF e PJ exigem união dos dois ramos associados ao pai para reconstruir a população. Uma junção interna simultânea dos ramos seria vazia.

Preço, descrição e destino contratados descrevem o evento. Não se supõe oferta → preço da compra nem cliente → destino histórico. Atualizar esses retratos a partir do cadastro destruiria informação. A unicidade do par comercial vale para o anúncio vigente durante toda sua identidade, sem versionamento de múltiplas campanhas.
