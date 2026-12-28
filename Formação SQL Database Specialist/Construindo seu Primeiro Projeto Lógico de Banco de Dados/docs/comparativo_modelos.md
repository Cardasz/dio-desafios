# Do modelo conceitual ao modelo relacional

## Base e critérios

A reconstrução parte do enunciado, das dez entidades e associações indicadas e do projeto anterior da formação. O arquivo Considerações(1).txt não estava disponível na pasta autorizada. Por isso, os nomes, atributos físicos e volumes são escolhas locais. Os dados dos dois bancos são independentes. A numeração compartilhada serve a comparações didáticas.

| Aspecto | Original | Refinado | Motivo |
| :--- | :--- | :--- | :--- |
| Contas | PF com CPF | PF e PJ em cliente com discriminador | Tornar cobertura e exclusividade verificáveis em cada gravação |
| Participantes comerciais | fornecedor e vendedor com CNPJ por papel | Mesmos cadastros | Permitir a comparação por documento mesmo com nomes diferentes |
| Comercialização | produto_vendedor guarda cota | oferta guarda cota e preço atual | Representar condições específicas do vendedor |
| Compra | produto_pedido por pedido e produto | item_pedido por pedido, produto e vendedor com FK composta para oferta | Identificar o anunciante e evitar vender um par inexistente |
| Estoque e origem | produto_estoque e produto_fornecedor | Mesmos pares | Não confundir posição física com fonte possível de reposição |
| Pedido | Status, data, cliente, destino e frete | Acrescenta prazo de devolução | Congelar a janela comercial contratada |
| Carteira | Ausente | forma_pagamento | Representar o atributo multivalorado sem listas nem colunas repetidas |
| Liquidação | Ausente | pagamento e transacao | Distinguir opção, valor devido e respostas do provedor |
| Remessas | Ausentes | entrega | Separar estado comercial, financeiro e logístico |

Os modelos têm 10 e 14 tabelas. Duas associações mudam de nome e quatro tabelas são acrescentadas. As dez tabelas iniciais adotam salvaguardas como preço da compra, destino e frete decimal já na primeira versão. Isso evita que as comparações dependam de texto monetário ou do preço de hoje.

## Mapeamento EER

- **Entidades fortes.** Cliente, produto, pedido, fornecedor, vendedor e estoque têm identificadores próprios. O cadastro de uma empresa em outro papel é opcional.
- **Atributos.** Preço e data são valores simples. O nome é tratado como nome de exibição. O endereço composto foi reduzido à linha postal que o atendimento utiliza por inteiro. Uma futura pesquisa por CEP exigiria separar os componentes. A carteira multivalorada torna-se uma relação filha.
- **1:N e N:M.** Um cliente participa de zero ou muitos pedidos e cada pedido tem exatamente um cliente. O mesmo princípio orienta as demais FKs obrigatórias. Pares com PK composta resolvem os N:M. Em item_pedido o segundo participante é a oferta identificada pelo par produto e vendedor.
- **1:1 opcional.** Um pedido pode aguardar seleção do meio. A FK de pagamento é sua própria PK e impede uma segunda liquidação cadastrada para a mesma compra. As transações não têm esse limite.
- **Especialização total e disjunta.** A abstração anterior distinguia Cliente, Pessoa Física e Pessoa Jurídica. A implementação consolida os dois subtipos em uma tabela com campos opcionais condicionados. Isso dispensa conferir cardinalidades entre três gravações em um SGBD sem validação diferida dessa regra.
- **Participação mínima.** As tabelas filhas exigem pais. Os diagramas mostram o mínimo estrutural zero no lado dos filhos. RN03 exige ao menos uma linha para considerar a compra completa.

## Diferenças em relação ao refinamento anterior

A oferta usa sua chave natural composta. O item agrupa uma única condição por anúncio e pedido, sem sequência de linhas a preços distintos. O preço fica registrado, mas a descrição é a atual do catálogo. A carteira separa crédito de débito e delega a validade do instrumento ao provedor. Há somente um pagamento integral com várias tentativas. O rastreio pode ser emitido após o preparo, conforme o enunciado atual. O estado comercial não determina o estado de cada remessa.

## Decisões físicas

InnoDB e utf8mb4 com colação sensível a acentos e caixa. O modo estrito deve estar ativo. As chaves primárias usam o nome nativo PRIMARY. Os demais nomes identificam função e tabela. As colunas ligadas compartilham o tipo INT. Ações em cascata poderiam remover histórico e SET NULL perderia a identidade do pai.

O índice de data_pedido atende recortes temporais por intervalo. O par status_entrega e previsao favorece filas por estado e prazo. As restrições UNIQUE e as FKs já fornecem caminhos para as junções. No pedido refinado, a unicidade de cliente e pedido é logicamente implicada pela PK, mas fornece a chave composta para validar o titular e cobre pesquisas por cliente. Um índice adicional só por cliente repetiria o prefixo. A carga pequena não permite concluir que todo índice será usado.

Veja o [diagrama original](../modelagem/original/modelo_logico.md), o [refinado](../modelagem/refinado/modelo_logico.md) e as [regras](regras_de_negocio.md).
