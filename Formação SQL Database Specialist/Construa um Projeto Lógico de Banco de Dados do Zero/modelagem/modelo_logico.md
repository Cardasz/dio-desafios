# Modelo lógico da oficina

[Diagrama vetorial](../assets/diagramas/modelo_logico.svg) · [Dicionário completo](../docs/dicionario_de_dados.md)

A linha contínua indica que a FK integra a chave da associação. A linha pontilhada representa referência fora da PK. Cada filho exige exatamente um pai em cada vínculo. O mínimo físico zero admite inserir pai antes dos filhos, dentro da transação. O negócio exige equipe com membro e ordem com serviço.

```mermaid
erDiagram
    cliente {
        int id_cliente PK
        varchar nome
    }
    veiculo {
        int id_veiculo PK
        varchar placa UK
        varchar modelo
    }
    mecanico {
        int id_mecanico PK
        varchar nome
        varchar endereco
        varchar especialidade
    }
    equipe {
        int id_equipe PK
        varchar nome UK
    }
    equipe_mecanico {
        int id_equipe PK, FK
        int id_mecanico PK, FK
    }
    referencia_mao_obra {
        int id_referencia PK
        decimal valor
    }
    servico {
        int id_servico PK
        varchar descricao
        varchar tipo
        int id_referencia FK
    }
    peca {
        int id_peca PK
        varchar descricao
        varchar unidade
        decimal preco
    }
    ordem_servico {
        int numero_os PK
        int id_cliente FK
        int id_veiculo FK
        int id_equipe FK
        datetime emitida_em
        datetime conclusao_prevista
        datetime entrega_prevista
        varchar situacao
        varchar decisao "opcional"
        datetime decidido_em "opcional"
        datetime iniciado_em "opcional"
        datetime concluido_em "opcional"
        datetime entregue_em "opcional"
    }
    item_servico {
        int numero_os PK, FK
        int id_servico PK, FK
        int quantidade
        decimal valor_unitario
    }
    item_peca {
        int numero_os PK, FK
        int id_peca PK, FK
        decimal quantidade
        decimal valor_unitario
    }
    equipe ||--o{ equipe_mecanico : "id_equipe"
    mecanico ||--o{ equipe_mecanico : "id_mecanico"
    referencia_mao_obra ||..o{ servico : "id_referencia"
    cliente ||..o{ ordem_servico : "id_cliente"
    veiculo ||..o{ ordem_servico : "id_veiculo"
    equipe ||..o{ ordem_servico : "id_equipe"
    ordem_servico ||--o{ item_servico : "numero_os"
    servico ||--o{ item_servico : "id_servico"
    ordem_servico ||--o{ item_peca : "numero_os"
    peca ||--o{ item_peca : "id_peca"
```

A visão vw_valores_os é calculada e não introduz outra tabela. A decisão condicional está na ordem. A identidade do solicitante define o responsável pela autorização.
