# Dependências funcionais e normalização

O grão indica o que uma linha identifica. Na tabela, cada chave listada determina todos os demais atributos da respectiva relação. A análise considera apenas as regras declaradas, sem deduzir dependências acidentais da amostra.

| Relação | Chaves e dependências relevantes |
| :--- | :--- |
| cliente | id_cliente → nome, endereço e identificação. CPF também é chave no original. No refinado CPF identifica apenas o ramo PF e CNPJ apenas PJ. As colunas anuláveis isoladas não identificam a população inteira. |
| produto | id_produto ou sku → descrição, categoria, preço e o outro identificador. Categoria não determina preço. |
| fornecedor e vendedor | Em cada papel, o respectivo código ou CNPJ → nome e localidade. O nome de um papel não determina o outro. |
| estoque | id_estoque ou localidade → o outro atributo, assumindo um nome exclusivo por unidade. |
| produto_fornecedor | O par produto e fornecedor é a chave. Não há coluna não chave. |
| produto_estoque | (produto, estoque) → quantidade física. Os componentes isolados não definem saldo. |
| produto_vendedor e oferta | (produto, vendedor) → cota e, no refinado, preço vigente. O mesmo produto pode ter preços diferentes. |
| pedido | id_pedido → cliente, data, estado, frete, destino e prazo quando presente. A combinação com cliente é superchave não mínima. |
| produto_pedido | (pedido, produto) → quantidade e preço na compra. |
| item_pedido | (pedido, produto, vendedor) → quantidade e preço na compra. O mesmo pedido admite vendedores distintos do mesmo produto. |
| forma_pagamento | (cliente, numero_forma) → método e referência opcional. O número é local. Não se assume que o token seja chave de negócio. |
| pagamento | id_pedido → cliente, numero_forma, valor e situação. O par titular e opção não identifica a compra. |
| transacao | referencia → pagamento, operação, resultado, instante e valor. Uma tentativa pode ter montante diferente de outra. |
| entrega | id_entrega → pedido, status, rastreio e datas. O rastreio identifica apenas remessas com código atribuído. |

## Formas normais

**1FN.** Uma coluna representa um valor do domínio adotado. Endereço é a linha postal indivisível para este uso. Vários meios, itens, eventos e remessas ocupam linhas separadas. As listas em GROUP_CONCAT pertencem somente à saída das consultas.

**2FN.** As chaves simples não têm parte própria que determine atributo não primo. Nas chaves compostas, a quantidade por local depende dos dois participantes. A cota e o preço corrente dependem do anúncio completo. Preço contratado e quantidade dependem de toda a chave da linha. Nenhum dos componentes da carteira determina sozinho método ou token. Informações cadastrais foram separadas das associações.

**3FN e BCNF.** Para o conjunto de dependências acima, os determinantes das DFs não triviais de cada relação são superchaves. Isso dá suporte a BCNF e, por consequência, a 3FN no modelo relacional sob essas hipóteses. A leitura formal da especialização considera cada ramo com seu documento obrigatório. No SQL, nulidade condicional e unicidade parcial exigem cuidado ao interpretar chaves. Categorias, nomes e métodos não determinam outros atributos descritivos. O estado logístico limita datas possíveis sem determinar seus valores.

## Redundâncias controladas e limites

Em pagamento, id_cliente também pode ser obtido de pedido. Sua repetição entre relações viabiliza as duas FKs de titularidade. Como o determinante id_pedido é chave da própria relação pagamento, não há dependência parcial nessa tabela. Se várias parcelas passassem a usar uma chave (pedido, parcela), o cliente dependeria apenas do pedido e seria necessário rever a decomposição.

O preço aplicado e o destino representam condições da compra. Não vale a dependência produto → preço histórico nem cliente → destino histórico. Já a consistência entre valor pago e soma dos itens depende de outras linhas e requer conciliação. Status e montante financeiro não são inferidos automaticamente das tentativas.

## Anomalias e decomposição

Se a descrição de produto aparecesse em todas as posições de estoque, seria preciso atualizar vários registros. Sem um catálogo próprio, seria impossível incluir um produto sem posição, e excluir a última posição apagaria sua descrição. A decomposição em produto e produto_estoque usa id_produto como interseção e chave do catálogo. A junção recupera as posições sem associações espúrias e as dependências básicas ficam locais. O mesmo raciocínio separa pedido das linhas de compra.

Fornecedor e localização são independentes. Juntar diretamente os dois conjuntos por produto multiplica saldos. O03 agrega fornecedores antes da junção e R03 agrega cada conjunto separadamente. A identidade de uma fonte potencial não demonstra a procedência de um lote físico.
