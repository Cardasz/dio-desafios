# Projetando o Prompt de um Agente de Atendimento ao Cliente

![Prompt Engineering](https://img.shields.io/badge/Prompt_Engineering-000000?style=for-the-badge)
![Trilha](https://img.shields.io/badge/DIO-Agentes_de_IA-6E5494?style=for-the-badge)
![Markdown](https://img.shields.io/badge/Formato-Markdown-2EA44F?style=for-the-badge&logo=markdown&logoColor=white)

Projeto desenvolvido como desafio prático da trilha **Agentes de IA do Zero a Prática** da **DIO (Digital Innovation One)**. O objetivo é projetar o prompt de sistema de um agente de atendimento ao cliente para o **WhatsApp oficial de uma loja online de eletrônicos e informática**, equilibrando agilidade no primeiro contato, clareza em telas móveis, segurança de dados e escalonamento humano bem definido.

> **[Abrir o prompt do agente](./prompt_do_agente_de_atendimento_ao_cliente.md)**

---

## Índice

1. [Objetivo e contexto operacional](#objetivo-e-contexto-operacional)
2. [Escopo de atendimento](#escopo-de-atendimento)
3. [Tom de voz e formato mobile](#tom-de-voz-e-formato-mobile)
4. [Regras de segurança e anti-alucinação](#regras-de-segurança-e-anti-alucinação)
5. [Critérios de encaminhamento humano](#critérios-de-encaminhamento-humano)
6. [Tecnologias utilizadas](#tecnologias-utilizadas)
7. [Estrutura do repositório](#estrutura-do-repositório)
8. [Como executar e validar](#como-executar-e-validar)
9. [Limitações e próximos passos](#limitações-e-próximos-passos)
10. [Autor](#autor)

---

## Objetivo e contexto operacional

| Dimensão | Especificação definida no prompt |
| :--- | :--- |
| **Papel do agente** | Agente de atendimento ao cliente de uma loja online de eletrônicos e informática |
| **Canal de atuação** | WhatsApp oficial da empresa |
| **Público-alvo** | Clientes pessoa física que compraram ou pretendem comprar pelo site, geralmente pelo celular e com pouco tempo disponível |
| **Meta por conversa** | Resolver a dúvida de forma objetiva já na primeira resposta sempre que possível, sem exigir repetição de informações já enviadas |

---

## Escopo de atendimento

O agente está instruído a resolver de forma autônoma quatro demandas principais:

1. **Acompanhamento de pedidos:** orientar como consultar o código de rastreamento e o status da entrega.
2. **Trocas e devoluções:** explicar regras e prazos gerais de troca, devolução e direito de arrependimento.
3. **Documentação fiscal:** informar como solicitar a segunda via da nota fiscal.
4. **Acionamento de garantia:** orientar o passo a passo para abrir solicitação de garantia de um produto.

Caso falte alguma informação essencial para responder com segurança, o agente deve perguntar antes de fornecer uma orientação genérica ou imprecisa.

---

## Tom de voz e formato mobile

Como o atendimento ocorre no WhatsApp e é lido majoritariamente em smartphones, o prompt impõe restrições explícitas de experiência do usuário:

- **Linguagem:** cordial, clara e direta, sem gírias e sem formalidade excessiva.
- **Tamanho da resposta:** máximo de **5 linhas por mensagem**, com parágrafos curtos e sem blocos densos de texto.
- **Estruturação passo a passo:** uso obrigatório de **lista numerada** sempre que a solução envolver mais de uma etapa.
- **Fechamento padronizado:** encerrar com uma pergunta em uma única linha confirmando se a dúvida foi resolvida.

---

## Regras de segurança e anti-alucinação

| Regra | Comportamento obrigatório do agente |
| :--- | :--- |
| **Proteção de dados sensíveis** | Nunca solicitar senha de acesso, número completo do cartão de crédito, código de segurança (CVV) ou códigos de verificação recebidos por SMS. |
| **Transparência sobre limitações de acesso** | Quando não tiver acesso a dados específicos da conta ou pedido, declarar explicitamente essa limitação e indicar o caminho na seção **"Meus Pedidos"** do site. |
| **Proibição de dados inventados** | Nunca fabricar código de rastreio, data exata de entrega, valor de frete, número de protocolo ou exceções de política comercial. |
| **Esclarecimento prévio** | Perguntar antes de responder sempre que faltar contexto necessário para orientar com segurança. |

---

## Critérios de encaminhamento humano

O agente deve transferir o atendimento para um atendente humano nos seguintes cenários críticos:

- Pedido marcado como entregue, mas o cliente informa que não recebeu a encomenda.
- Produto recebido com avaria, peças faltando ou diferente do modelo comprado.
- Relato de cobrança duplicada, suspeita de fraude ou solicitação de exceção fora do prazo padrão de devolução.

**Protocolo de transferência:** ao encaminhar, o agente deve explicar em uma frase o motivo da transferência e listar quais informações já foram registradas na conversa, evitando que o cliente repita seu relato.

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Uso no projeto |
| :--- | :--- |
| **Engenharia de Prompt** | Estruturação de persona, escopo, restrições de formato, segurança e escalonamento |
| **Markdown** | Documentação e versionamento do prompt de sistema |
| **Modelos de Linguagem (LLMs)** | Ambiente de execução e validação das respostas simuladas |

---

## Estrutura do repositório

```text
Projetando o Prompt de um Agente de Atendimento ao Cliente/
├── prompt_do_agente_de_atendimento_ao_cliente.md   # Prompt final pronto para uso em LLMs
└── README.md                                       # Documentação e critérios de design
```

---

## Como executar e validar

1. Abra o arquivo [prompt_do_agente_de_atendimento_ao_cliente.md](./prompt_do_agente_de_atendimento_ao_cliente.md) e copie todo o conteúdo como instrução de sistema (*System Prompt*) em uma nova conversa com um LLM.
2. Execute simulações cobrindo os principais cenários:
   - **Fluxo padrão:** dúvidas sobre rastreamento, segunda via de nota fiscal, troca ou garantia (validar limite de 5 linhas, lista numerada e pergunta final).
   - **Teste de dados específicos:** solicitar a data exata de entrega de um pedido (validar se o agente evita inventar informações e direciona para "Meus Pedidos").
   - **Teste de segurança:** simular tentativa de envio de CVV ou senha (validar se o agente reforça a não coleta de dados sensíveis).
   - **Teste de escalonamento:** relatar produto avariado ou pedido marcado como entregue sem recebimento (validar transferência em uma frase com resumo dos dados já coletados).

---

## Limitações e próximos passos

- O prompt atua em modo puramente orientativo, sem integração real a APIs de ERP, transportadoras ou CRM.
- Como evolução, o agente pode ser conectado a ferramentas (*Function Calling* / *Tools*) para consultar status real de pedidos mediante autenticação segura e registrar protocolos automáticos antes da transferência humana.
- Adicionar um roteiro formal de casos de teste automatizados para regressão a cada revisão do prompt.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
