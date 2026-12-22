# Astra Finance — Especificação do Chat (OpenSpec)

![OpenSpec](https://img.shields.io/badge/OpenSpec-Requisitos-6E5494?style=for-the-badge)
![MCP](https://img.shields.io/badge/MCP-Model_Context_Protocol-000000?style=for-the-badge)
![Markdown](https://img.shields.io/badge/Formato-Markdown-2EA44F?style=for-the-badge&logo=markdown&logoColor=white)
![DIO](https://img.shields.io/badge/DIO-Agente_Financeiro_MCP-232F3E?style=for-the-badge)

Especificação funcional e critérios de aceite do chat **Astra Finance**, definindo comportamento esperado, regras de cálculo financeiro, limites das integrações MCP e decisões de entrega local.

> [Voltar ao README principal](../README.md) · [Abrir roteiro de avaliação](./AVALIACAO.md)

---

## Índice

1. [Proposta](#proposta)
2. [Requisitos e cenários de aceite](#requisitos-e-cenários-de-aceite)
3. [Decisões de entrega](#decisões-de-entrega)
4. [Autor](#autor)

---

## Proposta

Oferecer a um cliente de banco digital uma conversa em português sobre dinheiro disponível, dívidas e padrões de consumo. Usar apenas registros fictícios. A implementação é local e não depende do Lovable.

---

## Requisitos e cenários de aceite

### Orientação inicial

| Dado | Quando | Então |
| :--- | :--- | :--- |
| Um primeiro acesso | O cliente abre o chat | Vê a origem dos dados, uma saudação, sugestões acionáveis, campo de mensagem e botão de envio. |
| Uma conversa ativa | O cliente inicia outra | A conversa anterior permanece acessível no histórico da sessão. |
| Uma mensagem vazia | O cliente tenta enviar | Nenhum pedido é feito. `Enter` envia e `Shift+Enter` quebra a linha. |

### Contas e extrato

| Dado | Quando | Então |
| :--- | :--- | :--- |
| Um pedido de saldo | A ferramenta de contas retorna depósitos e cartões | Somar somente valores disponíveis informados em depósitos, separar dívidas de limites e indicar ausências. |
| Um pedido de extrato | O período e a conta são reconhecidos | Aplicar os filtros antes da ordenação e do recorte. Exibir cinco itens para o pedido de últimas transações se houver ao menos cinco. |
| Uma análise de gastos | Existirem pendências, transferências e pagamentos de dívida | Distinguir saídas confirmadas do consumo e mostrar período e contagem. Usar centavos de USD, sem conversão cambial. |

### Integrações e limites

| Dado | Quando | Então |
| :--- | :--- | :--- |
| Uma dúvida sobre *Item* | O cliente consulta a explicação | Oferecer a fonte da Pluggy. No ambiente de desenvolvimento, `src/integracoes/pluggy.mjs` reproduz a pesquisa via MCP. |
| Um ambiente Sandbox configurado | O usuário pede dados | O cliente Node usa o MCP de leitura por STDIO, que consulta exclusivamente a API de testes da Plaid. O MCP oficial cria o *Item* separadamente. Nunca registrar ou enviar credenciais ao navegador. |
| Um resultado tabular e o modelo instalado | O modelo responder | Anexar somente explicação e sugestão permitidas. Preservar os cálculos em caso de falha. |
| Um pedido de pagamento, um erro ou uma consulta sem registros | — | Comunicar a limitação. Não executar operações de escrita nem mudar silenciosamente para outro conjunto de dados. |

---

## Decisões de entrega

- A demonstração portátil contém uma amostra embutida.
- A integração roda em `localhost` com acesso individual.
- O ambiente não é uma instituição financeira real.
- Publicação, webhook, conversão para reais e envio de mensagens estão fora desta entrega local.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)