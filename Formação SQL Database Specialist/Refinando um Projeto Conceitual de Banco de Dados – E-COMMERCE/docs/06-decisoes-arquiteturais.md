# Registro de decisões

| Decisão | Alternativa e motivo da escolha | Consequência e limite |
|---|---|---|
| D01 · RN001 · Supertipo e dois subtipos | Uma tabela única com dois documentos opcionais e CHECK exclusivo simplificaria a gravação. Separar os ramos explicita a especialização e restringe a exposição por perfil. | Chave herdada e documento único por ramo. Exige rotina atômica para cobertura total e disjunção. |
| D02 · RN002–003, RN013–014 · Carteira, pagamento e evento | Um atributo em pedido perderia instrumentos ainda não usados e novas tentativas. Separar a intenção da captura preserva recusas. | Aceita divisão por forma, com conciliação e validação do titular. PIX e boleto dispensam guardar chaves ou linhas digitáveis. |
| D03 · RN004, RN015 · Entrega autônoma | Um código em pedido limitaria o envio a um pacote. Código interno único evita colisões entre transportadoras. | Consulta direta por remessa. A previsão atual substitui a anterior. Eventos de percurso, ocorrências e conteúdo por pacote exigiriam histórico próprio. |
| D04 · RN006, RN008–009 · Oferta como origem do item | Produto diretamente no item perderia a condição comercial ou repetiria o produto já definido pela oferta. A prática de 5.3 prevalece sobre a simplificação inicial. | A oferta identifica o vendedor, inclusive quando vários vendem o mesmo SKU. Sua identidade não pode mudar. Uma campanha simultânea extra exigiria revisar a chave alternativa. |
| D05 · RN007, RN016 · Posição física e cota separadas | Um total em produto esconderia distribuição e concorrência entre vendedores. | A quantidade em Oferta mantém o atributo da associação original. A soma de cotas pode superar o estoque e não serve de saldo físico. |
| D06 · RN010–012 · Compra imutável | Recalcular frete ou consultar preço atual altera a venda passada. O VARCHAR citado em 5.2 admite texto impróprio para soma. | DECIMAL(14,2) em BRL e retratos comerciais congelados. Cadastro de nomes legais e razão social não tem histórico fiscal neste recorte. |
| D07 · RN011, RN017 · Prazo no pedido | Uma configuração global alteraria pedidos anteriores. O material não fornece o número de dias. | Guardar dias por compra permite derivar limites por entrega. A política ainda precisa de validação. |
| D08 · RN012 · Linha fraca | Chave por pedido e produto impediria repetições legítimas. | Sequência local permite condições diferentes sem ID global. A contagem mínima requer controle transacional. |

## Limites de representação

O EER usa cartões com atributos internos e multiplicidade junto à entidade contada. O verbo é lido na direção A → B da [matriz](04-matriz-de-relacionamentos.md). Azul identifica contas e vendas, violeta identifica pagamentos, verde identifica catálogo e abastecimento e ocre identifica logística. As etiquetas textuais continuam válidas em escala de cinza.

DBML descreve chaves, referências e nulabilidade. O Mermaid resume as colunas e representa participação. O par único da oferta está definido no DBML. O marcador XOR no EER e as regras de domínio, concorrência e ciclo de vida exigem implementação complementar.
