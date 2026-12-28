# Modelo lógico original

Cada linha representa uma FK. Linhas contínuas indicam que todas as colunas da FK participam da PK da tabela filha. Uma relação composta liga as duas colunas como um par. UK indica unicidade individual. Os tipos completos e os grupos UNIQUE constam no [dicionário](../../docs/dicionario_de_dados.md).

```mermaid
erDiagram
    cliente {
        int id_cliente PK
        varchar nome
        varchar cpf UK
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
    produto_vendedor {
        int id_produto PK, FK
        int id_vendedor PK, FK
        int quantidade
    }
    pedido {
        int id_pedido PK
        int id_cliente FK
        datetime data_pedido
        varchar status_pedido
        decimal frete
        varchar destino
    }
    produto_pedido {
        int id_pedido PK, FK
        int id_produto PK, FK
        int quantidade
        decimal preco_unitario
    }
    produto ||--o{ produto_fornecedor : "id_produto"
    fornecedor ||--o{ produto_fornecedor : "id_fornecedor"
    produto ||--o{ produto_estoque : "id_produto"
    estoque ||--o{ produto_estoque : "id_estoque"
    produto ||--o{ produto_vendedor : "id_produto"
    vendedor ||--o{ produto_vendedor : "id_vendedor"
    cliente ||..o{ pedido : "id_cliente"
    pedido ||--o{ produto_pedido : "id_pedido"
    produto ||--o{ produto_pedido : "id_produto"
```

O mínimo zero do lado dos filhos descreve a estrutura permitida pelo DDL. A compra completa exige itens, verificados na reconciliação da carga.
