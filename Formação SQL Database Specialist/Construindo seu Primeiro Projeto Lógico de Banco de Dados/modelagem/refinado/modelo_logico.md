# Modelo lógico refinado

Cada linha representa uma FK. Linhas contínuas indicam que todas as colunas da FK participam da PK da tabela filha. Uma relação composta liga as duas colunas como um par. UK indica unicidade individual. Os tipos completos e os grupos UNIQUE constam no [dicionário](../../docs/dicionario_de_dados.md).

```mermaid
erDiagram
    cliente {
        int id_cliente PK
        varchar nome
        varchar tipo
        varchar cpf UK
        varchar cnpj UK
        varchar endereco
    }
    produto {
        int id_produto PK
        varchar sku UK
        varchar descricao
        varchar categoria
        decimal preco
    }
    vendedor {
        int id_vendedor PK
        varchar cnpj UK
        varchar razao_social
        varchar localidade
    }
    fornecedor {
        int id_fornecedor PK
        varchar cnpj UK
        varchar razao_social
        varchar localidade
    }
    estoque {
        int id_estoque PK
        varchar localidade UK
    }
    produto_fornecedor {
        int id_produto PK, FK
        int id_fornecedor PK, FK
    }
    produto_estoque {
        int id_produto PK, FK
        int id_estoque PK, FK
        int quantidade
    }
    oferta {
        int id_produto PK, FK
        int id_vendedor PK, FK
        int quantidade
        decimal preco_atual
    }
    pedido {
        int id_pedido PK
        int id_cliente FK
        datetime data_pedido
        varchar status_pedido
        decimal frete
        varchar destino
        int prazo_devolucao
    }
    item_pedido {
        int id_pedido PK, FK
        int id_produto PK, FK
        int id_vendedor PK, FK
        int quantidade
        decimal preco_unitario
    }
    forma_pagamento {
        int id_cliente PK, FK
        int numero_forma PK
        varchar metodo
        varchar token_cartao
    }
    pagamento {
        int id_pedido PK, FK
        int id_cliente FK
        int numero_forma FK
        decimal valor
        varchar status_pagamento
    }
    transacao {
        varchar referencia PK
        int id_pedido FK
        varchar operacao
        varchar resultado
        datetime ocorrido_em
        decimal valor
    }
    entrega {
        int id_entrega PK
        int id_pedido FK
        varchar rastreio UK
        varchar status_entrega
        datetime enviado_em
        datetime previsao
        datetime entregue_em
    }
    produto ||--o{ produto_fornecedor : "id_produto"
    fornecedor ||--o{ produto_fornecedor : "id_fornecedor"
    produto ||--o{ produto_estoque : "id_produto"
    estoque ||--o{ produto_estoque : "id_estoque"
    produto ||--o{ oferta : "id_produto"
    vendedor ||--o{ oferta : "id_vendedor"
    cliente ||..o{ pedido : "id_cliente"
    pedido ||--o{ item_pedido : "id_pedido"
    oferta ||--o{ item_pedido : "id_produto, id_vendedor"
    cliente ||--o{ forma_pagamento : "id_cliente"
    pedido ||..o| pagamento : "id_cliente, id_pedido"
    forma_pagamento ||..o{ pagamento : "id_cliente, numero_forma"
    pagamento ||..o{ transacao : "id_pedido"
    pedido ||..o{ entrega : "id_pedido"
```

O mínimo zero do lado dos filhos descreve a estrutura permitida pelo DDL. A compra completa exige itens, verificados na reconciliação da carga.
