# Regras de negócio e limites de integridade

O cenário é transacional, com uma moeda (BRL), unidades inteiras e datas locais de São Paulo. Os códigos de documento, nomes, referências e tokens das cargas são sintéticos. Nenhum pagamento real é processado.

## Cadastros e vendas

| ID | Regra | Como é tratada |
| :--- | :--- | :--- |
| RN01 | Uma conta refinada é PF ou PJ | O discriminador obrigatório e o CHECK de exclusão usam IS NULL e IS NOT NULL nos dois ramos. CPF tem 11 dígitos. CNPJ admite 12 posições alfanuméricas maiúsculas e dois dígitos finais. UNIQUE por coluna preserva os zeros e bloqueia repetição do documento informado. |
| RN02 | Um pedido tem um cliente, que pode nunca comprar | FK obrigatória. A conta é independente da compra. R01 mantém os clientes com contagem zero. |
| RN03 | Todo pedido comercial completo exige itens | Inserir cabeçalho e itens na mesma transação. A FK garante a direção item → pedido. A consulta de integridade identifica cabeçalhos vazios. O DDL admite um cabeçalho sem linhas. |
| RN04 | Cada item registra quantidade positiva e preço contratado não negativo | CHECK nas duas tabelas de linhas. Gatilhos impedem editar ou excluir linhas já gravadas. Agregar unidades do mesmo par ou trio antes da gravação. |
| RN05 | Total da compra = soma das linhas + frete | Usar aritmética decimal. O frete é único por pedido e pode ser zero. R07 preserva o total histórico independentemente de mudanças no catálogo. |
| RN06 | O destino e o frete usados na venda são dados da compra | O endereço atual não substitui o destino em consultas históricas. O serviço de escrita deve restringir alterações diretas do cabeçalho depois da contratação. |
| RN07 | Fornecedor e vendedor são papéis distintos | O mesmo CNPJ pode estar em cada cadastro uma vez. O vínculo com o produto é independente. O fornecimento indica possibilidade de abastecimento, sem rastrear lotes. |
| RN08 | Saldo físico e cota comercial têm grãos diferentes | Os pares produto–local e produto–vendedor são únicos. Ambos admitem zero. A disponibilidade transacional e a reserva concorrente ficam fora da demonstração. |

## Pagamento e logística do refinado

| ID | Regra | Como é tratada |
| :--- | :--- | :--- |
| RN09 | Uma carteira pode ter várias opções | A chave local é (id_cliente, numero_forma). PIX e BOLETO não recebem token. CREDITO e DEBITO exigem uma referência não vazia do intermediador. |
| RN10 | Apenas o titular pode usar sua carteira | A referência (id_cliente, id_pedido) confirma o comprador e (id_cliente, numero_forma) confirma a opção. Alterar apenas o titular ou indicar uma opção inexistente nessa carteira viola uma FK. |
| RN11 | Um pedido admite zero ou um pagamento integral | id_pedido é também PK de pagamento. O valor deve ser positivo. Não há fracionamento. Uma compra gratuita exigiria fluxo próprio sem pagamento. O controle financeiro da carga pressupõe todos os pedidos com valor positivo e pagamento cadastrado. |
| RN12 | Tentativa e liquidação são eventos distintos | transacao admite recusas, capturas e estornos com referência única e valor positivo. A posição líquida soma capturas aprovadas e subtrai estornos aprovados. Valores, limites acumulados e sincronização de status exigem reconciliação. |
| RN13 | Uma compra pode gerar nenhuma, uma ou várias entregas | A FK de entrega não é única. Cada remessa tem previsão e estado próprios. Ainda não há rateio de itens por pacote. |
| RN14 | O rastreio é único quando informado | AGUARDANDO_ENVIO e CANCELADO admitem código nulo e proíbem datas efetivas. ENVIADO e EM_TRANSITO exigem código e envio, sem recebimento. ENTREGUE exige código, envio e recebimento igual ou posterior ao envio. |
| RN15 | Atraso é uma condição calculada | R14 considera recebimento posterior à previsão ou remessa pendente após o prazo. Canceladas são excluídas. O corte fixo de 01/04/2026 às 00h permite reproduzir o cálculo. |
| RN16 | Cancelar antes do despacho e conservar a janela de devolução | O prazo de sete dias é um padrão fictício configurável por pedido. O controle logístico identifica remessas incompatíveis com cancelamentos. O fluxo de cancelamento, reembolso e devolução depende da aplicação. |

## Governança

Os formatos são convenções desta base de demonstração. A validação de dígitos verificadores e a comprovação de titularidade documental não fazem parte do CHECK. As opções de cartão devem receber exclusivamente tokens opacos em integração real. Não há campos para número integral ou código de segurança. Proibir também sua entrada em texto livre e em logs. Restrição de acesso, mascaramento, descarte e retenção precisam de política antes de qualquer uso real.

As FKs usam RESTRICT para alteração e remoção de chaves referenciadas. Gatilhos adicionais bloqueiam DELETE direto em pedido, linhas, pagamento, transacao e entrega quando presentes. As linhas de compra e os eventos financeiros também rejeitam UPDATE. Não conceder DDL a uma aplicação de vendas. A manipulação de estados permitidos pelo domínio não equivale a implementar uma máquina de transições.
