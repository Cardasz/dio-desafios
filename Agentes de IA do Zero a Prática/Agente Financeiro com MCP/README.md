# Astra Finance — Agente Financeiro com MCP

![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![MCP](https://img.shields.io/badge/MCP-Model_Context_Protocol-000000?style=for-the-badge)
![LLM Local](https://img.shields.io/badge/LLM_Local-Qwen2.5_0.5B-6E5494?style=for-the-badge)
![DIO](https://img.shields.io/badge/DIO-Agente_Financeiro_MCP-232F3E?style=for-the-badge)

Projeto educacional desenvolvido para o desafio **Agente Financeiro com MCP**, da **DIO (Digital Innovation One)**. O Astra Finance apresenta um chat em português para consultar contas, saldos e transações fictícias, calcular gastos por categoria e explicar os resultados.

> **Documentação complementar:** [Especificação funcional (OpenSpec)](./docs/OpenSpec.md) · [Roteiro de avaliação e evidências](./docs/AVALIACAO.md)

---

## Índice

1. [Objetivo e contexto](#objetivo-e-contexto)
2. [Tecnologias utilizadas](#tecnologias-utilizadas)
3. [Estrutura do projeto](#estrutura-do-projeto)
4. [Como executar](#como-executar)
5. [Como funciona uma consulta](#como-funciona-uma-consulta)
6. [Demonstração visual](#demonstração-visual)
7. [Testes e resultados](#testes-e-resultados)
8. [Segurança e limitações](#segurança-e-limitações)
9. [Autor](#autor)

---

## Objetivo e contexto

O projeto conecta o cliente a dois ambientes distintos via **Model Context Protocol (MCP)**:

- **MCP da Pluggy:** permite consultar documentação sobre Open Finance brasileiro.
- **MCP da Plaid:** cria um *Item* e viabiliza consultas ao Sandbox. A Plaid é usada como laboratório de testes, não como representação do Open Finance brasileiro.

---

## Tecnologias utilizadas

| Tecnologia ou recurso | Aplicação no projeto |
| :--- | :--- |
| **Node.js** | Servidor HTTP local, cliente MCP e processamento das consultas |
| **Model Context Protocol (MCP)** | Comunicação com ferramentas locais por STDIO e com a documentação da Pluggy por Streamable HTTP |
| **Plaid Sandbox** | Criação de um *Item* de teste e consulta de contas e transações fictícias |
| **Qwen2.5 0.5B Instruct** | Geração local de uma explicação contextual e sugestão de pergunta |
| **HTML, CSS e JavaScript** | Interface responsiva do chat |
| **JSON e arquivos `.env`** | Amostra demonstrativa e configuração local das credenciais |
| **Testes integrados do Node.js** | Validação dos cálculos, filtros, conexões e proteções |

> **Nota sobre a IA local:** o Qwen é opcional. Se o modelo ainda não estiver instalado, o chat continua apresentando os resultados calculados. Perguntas e credenciais ficam no computador.

---

## Estrutura do projeto

```text
Agente Financeiro com MCP/
├── .cache/            # Cache, modelo local e arquivos temporários
├── config/            # Configuração privada da Plaid e modelo .env.example
├── dados/             # Amostra fictícia usada pelo modo offline
├── docs/              # Especificação OpenSpec, avaliação e imagens
│   ├── images/        # Capturas de tela do projeto
│   ├── AVALIACAO.md   # Roteiro de avaliação e evidências de teste
│   └── OpenSpec.md    # Especificação funcional e cenários de aceite
├── entrega/           # Demonstração HTML, teste visual e pacote ZIP
├── executar/          # Atalhos do Windows
├── materiais-desafio/ # PDFs de referência da DIO
├── node_modules/      # Dependências locais do Node.js
├── scripts/           # Preparação, instalação da IA, demonstração e empacotamento
├── src/
│   ├── agente/        # Regras, classificação de intenções e IA local
│   ├── backend/       # Servidor HTTP e servidor MCP local
│   ├── frontend/      # Chat HTML, CSS e JavaScript
│   └── integracoes/   # Clientes da Plaid e da documentação Pluggy
├── testes/            # Suítes funcionais, Sandbox e IA
├── .gitignore         # Arquivos e diretórios ignorados pelo Git
├── package-lock.json  # Registro das versões instaladas das dependências
├── package.json       # Metadados, scripts e dependências do Node.js
└── README.md          # Documentação principal do projeto
```

> **Atenção:** as credenciais locais estão em `config/.env` e `config/.env.plaid`. O Git as ignora. Os arquivos `.env.example` e `entrega/Entrega-Astra-Finance.zip` não incluem valores secretos. Não distribua a pasta de trabalho completa.

---

## Como executar

### Opção 1 — Demonstração portátil

Abra `entrega/Astra-Finance.html` no navegador. A página não precisa de instalação, conexão MCP ou acesso à internet. Ela usa quatro contas e doze movimentações fictícias embutidas. Para ver o layout em larguras de celular, abra `entrega/Responsivo.html`.

### Opção 2 — Chat com dados locais

Abra `executar/Offline.cmd` e acesse [http://127.0.0.1:4387](http://127.0.0.1:4387). Esse modo usa `dados/dados.json` pelo MCP local.

### Opção 3 — Chat integrado à Plaid Sandbox

1. Em **Windows x64**, abra `executar/Instalar-IA.cmd` uma vez para instalar as dependências e baixar o Qwen local. O modelo tem cerca de **491 MB**, o arquivo é conferido por **SHA-256** e o download requer conexão à internet.
2. Depois, abra `executar/Iniciar.cmd` e acesse [http://127.0.0.1:4388](http://127.0.0.1:4388).
3. O primeiro preparo do Sandbox exige **Node.js**, `uvx`, `Client ID` e `secret` Sandbox preenchidos localmente em `config/.env`.

Os comandos em execução encerram com `Ctrl+C` no terminal.

---

## Como funciona uma consulta

1. O navegador envia a pergunta ao servidor local por `POST /chat`.
2. O classificador identifica a intenção e o servidor escolhe a ferramenta MCP de contas ou movimentações.
3. Na integração, o backend consulta a API da Plaid exclusivamente em `sandbox.plaid.com`. Contas são lidas por `/accounts/get` e as transações por `/transactions/get`, percorrendo as páginas retornadas.
4. O código calcula os totais e separa saldo disponível, dívida de cartão, transferências, pagamentos de dívida e movimentações pendentes.
5. Se o Qwen estiver instalado, recebe a pergunta e o resumo calculado localmente. Ele sugere uma explicação e uma próxima pergunta a partir de opções limitadas. Os números exibidos vêm dos cálculos do código.

**Regras de cálculo aplicadas:**

- Para contas de depósito, o chat soma somente valores disponíveis informados. Crédito livre de cartão não é dinheiro depositado.
- Valores positivos de transação na Plaid são tratados como saídas.
- A conversão para reais não está implementada.

**Teste isolado da documentação Pluggy:** a integração está em `src/integracoes/pluggy.mjs` e pesquisa a FAQ oficial para explicar o conceito de *Item*. Para testá-la separadamente na raiz do projeto:

```bash
node src/integracoes/pluggy.mjs
```

---

## Demonstração visual

Capturas do projeto estão em `docs/images/`. O arquivo `entrega/Responsivo.html` apresenta a interface em `360 × 740` e `390 × 844`. Nas telas estreitas, os registros tabulares se tornam cartões para facilitar a leitura.

---

## Testes e resultados

Com os servidores ativos e o modelo instalado, execute na raiz do projeto:

```bash
npm test
```

A suíte inclui **20 verificações** funcionais, do Sandbox e do modelo local. Também foi conferido que o conteúdo final do ZIP abre e executa a demonstração offline.

A consulta registrada em **22/12/2026** retornou **14 contas** e **48 transações confirmadas** no período móvel de **90 dias**. Os totais são próprios do Sandbox e podem mudar em consultas futuras.

### Scripts de manutenção dos artefatos

| Ação | Comando |
| :--- | :--- |
| Regerar a demonstração portátil | `node scripts/demo.mjs` |
| Regenerar e verificar o pacote | `python -B scripts/empacotar.py` |
| Gerar o *Item* de teste | `node scripts/preparar.mjs` |

A avaliação detalhada está em [docs/AVALIACAO.md](./docs/AVALIACAO.md) e os critérios funcionais estão em [docs/OpenSpec.md](./docs/OpenSpec.md). O pacote regenerado fica em `entrega/Entrega-Astra-Finance.zip`.

---

## Segurança e limitações

- O projeto consulta apenas o Sandbox da Plaid e oferece operações de leitura.
- Credenciais e token ficam no backend, em arquivos ignorados pelo Git.
- O servidor local é destinado ao uso individual em `localhost`. Ele não está preparado para usuários remotos.
- A classificação de intenções tem cobertura limitada. Filtros por estabelecimento não estão implementados.
- O Qwen local é pequeno. Pode sugerir uma explicação pouco útil, sem substituir os totais calculados.
- Webhooks, conversão cambial e integração de produção não fazem parte desta versão.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)