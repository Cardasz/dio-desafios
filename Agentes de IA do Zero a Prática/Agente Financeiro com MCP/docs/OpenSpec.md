# Astra Finance · Especificação do chat

## Proposta

Oferecer a um cliente de banco digital uma conversa em português sobre dinheiro disponível, dívidas e padrões de consumo. Usar apenas registros fictícios. A implementação é local e não depende do Lovable.

## Requisitos e cenários de aceite

### Orientação inicial

- **Dado** um primeiro acesso, **quando** o cliente abre o chat, **então** vê a origem dos dados, uma saudação, sugestões acionáveis, campo de mensagem e botão de envio.
- **Dada** uma conversa ativa, **quando** o cliente inicia outra, **então** a conversa anterior permanece acessível no histórico da sessão.
- **Dada** uma mensagem vazia, **quando** o cliente tenta enviar, **então** nenhum pedido é feito. Enter envia e Shift+Enter quebra a linha.

### Contas e extrato

- **Dado** um pedido de saldo, **quando** a ferramenta contas retorna depósitos e cartões, **então** somar somente valores disponíveis informados em depósitos, separar dívidas de limites e indicar ausências.
- **Dado** um pedido de extrato, **quando** o período e a conta são reconhecidos, **então** aplicar os filtros antes da ordenação e do recorte. Exibir cinco itens para o pedido de últimas transações se houver ao menos cinco.
- **Dada** uma análise de gastos, **quando** existirem pendências, transferências e pagamentos de dívida, **então** distinguir saídas confirmadas do consumo e mostrar período e contagem. Usar centavos de USD, sem conversão cambial.

### Integrações e limites

- **Dada** uma dúvida sobre Item, **quando** o cliente consulta a explicação, **então** oferecer a fonte da Pluggy. No ambiente de desenvolvimento, src/integracoes/pluggy.mjs reproduz a pesquisa via MCP.
- **Dado** um ambiente Sandbox configurado, **quando** o usuário pede dados, **então** o cliente Node usa o MCP de leitura por STDIO, que consulta exclusivamente a API de testes da Plaid. O MCP oficial cria o Item separadamente. Nunca registrar ou enviar credenciais ao navegador.
- **Dado** um resultado tabular e o modelo instalado, **quando** o modelo responder, **então** anexar somente explicação e sugestão permitidas. Preservar os cálculos em caso de falha.
- **Dado** um pedido de pagamento, um erro ou uma consulta sem registros, **então** comunicar a limitação. Não executar operações de escrita nem mudar silenciosamente para outro conjunto de dados.

## Decisões de entrega

A demonstração portátil contém uma amostra embutida. A integração roda em localhost com acesso individual. O ambiente não é uma instituição financeira real. Publicação, webhook, conversão para reais e envio de mensagens estão fora desta entrega local.
