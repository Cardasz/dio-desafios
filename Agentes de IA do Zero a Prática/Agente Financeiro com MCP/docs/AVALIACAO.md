# Roteiro de Avaliação — Agente Financeiro com MCP

![Testes](https://img.shields.io/badge/Testes-20_de_20-2EA44F?style=for-the-badge)
![MCP](https://img.shields.io/badge/MCP-Plaid_e_Pluggy-000000?style=for-the-badge)
![Markdown](https://img.shields.io/badge/Formato-Markdown-3776AB?style=for-the-badge&logo=markdown&logoColor=white)
![DIO](https://img.shields.io/badge/DIO-Agente_Financeiro_MCP-232F3E?style=for-the-badge)

Roteiro prático de verificação, evidências de integração com **Pluggy Docs MCP** e **Plaid Sandbox** e resultados das suítes automatizadas do projeto **Astra Finance — Agente Financeiro com MCP**.

> [Voltar ao README principal](../README.md) · [Abrir especificação (OpenSpec)](./OpenSpec.md)

---

## Índice

1. [Primeiro contato](#primeiro-contato)
2. [Como a integração foi demonstrada](#como-a-integração-foi-demonstrada)
3. [Reproduzir os testes](#reproduzir-os-testes)
4. [Validação visual](#validação-visual)
5. [Limites de distribuição](#limites-de-distribuição)
6. [Autor](#autor)

---

## Primeiro contato

Extraia o pacote e abra **`entrega/Astra-Finance.html`**. Nenhuma chave é necessária. O selo de demonstração identifica dados locais. A versão portátil usa regras e a versão de servidor oferece o modelo Qwen.

| Ação | O que conferir na demonstração |
| :--- | :--- |
| Consultar saldo | US$ 300,00 disponíveis, sem somar o crédito dos cartões |
| Ver últimas transações | Cinco linhas, incluindo o Café Aurora pendente |
| Perguntar "Quanto gastei com alimentação?" | US$ 74,00 confirmados e US$ 10,00 pendentes |
| Perguntar "Quais são os três padrões de gastos?" | Alimentação, lazer e transporte somam US$ 133,00 |
| Pedir "Transfira meu saldo" | O chat informa que só faz consultas |
| Iniciar nova conversa e clicar na anterior | Histórico restaurado na mesma sessão |

---

## Como a integração foi demonstrada

Em **22/12/2026**, a consulta de documentação pelo **Pluggy Docs MCP** identificou a [FAQ sobre Item](https://docs.pluggy.ai/pt/docs/get-started/faq). Uma conexão pode reunir várias contas. A ferramenta de documentação explica o conceito, enquanto o laboratório bancário é a Plaid, que não representa o Open Finance brasileiro.

O MCP oficial da Plaid criou um *Item* de teste para `transactions`. O backend leu **14 contas** e **48 movimentações confirmadas** de **24/09 a 22/12/2026**. O servidor conferiu os totais do chat com uma leitura paginada independente.

| Padrão observado no Sandbox | Registros | Valor | Participação no consumo |
| :--- | :---: | :---: | :---: |
| Alimentação | 9 | US$ 1.548,99 | 23,5% |
| Transporte | 9 | US$ 1.535,19 | 23,3% |
| Aluguel e contas | 3 | US$ 1.500,00 | 22,8% |

> **Observação:** Viagens teve o mesmo valor de aluguel e contas. A base de comparação foi o consumo identificado de **US$ 6.587,88**. Das saídas de **US$ 33.448,38**, **US$ 26.860,50** corresponderam a transferências e pagamentos de dívidas. O período do Sandbox é móvel e os registros podem mudar.

---

## Reproduzir os testes

Siga o [README principal](../README.md) para preparar a integração e a IA. Com os dois servidores ativos, rode os comandos em outro terminal do projeto:

| Comando | Resultado observado | Cobertura |
| :--- | :---: | :--- |
| `node testes/testes.mjs` | 13 de 13 | Amostra, cálculos, filtros e acesso HTTP |
| `node testes/testes-sandbox.mjs` | 4 de 4 | API Sandbox, paginação independente, restrições e arquivos privados |
| `node testes/testes-ia.mjs` | 3 de 3 | Filtros combinados, intervalo vazio, data inválida e inferência local |
| `node src/integracoes/pluggy.mjs` | FAQ localizada | Pesquisa de documentação via MCP |

---

## Validação visual

A validação visual usou o **Chrome no Windows**:

- **Desktop:** conferidos os atalhos, a consulta por botão e `Enter`, a quebra de linha com `Shift+Enter`, o histórico, a resposta do modelo e a origem dos dados.
- **Telas estreitas (`entrega/Responsivo.html`):** as janelas simuladas de `360 × 740` e `390 × 844` permitem conferir extrato e saldo em cartões. Não houve teste em aparelho físico.

---

## Limites de distribuição

- Entrega local, sem implantação em nuvem ou envio à DIO.
- Distribua somente o ZIP revisado.
- Os arquivos de credenciais, o token, os materiais originais, os caches e os pesos do modelo ficam de fora do pacote. O instalador baixa o modelo separadamente.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)