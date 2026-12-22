# Astra Finance — Agente Financeiro com MCP

## Índice

- [Objetivo e contexto](#objetivo-e-contexto)
- [Tecnologias utilizadas](#tecnologias-utilizadas)
- [Estrutura do projeto](#estrutura-do-projeto)
- [Como executar](#como-executar)
- [Como funciona uma consulta](#como-funciona-uma-consulta)
- [Demonstração visual](#demonstração-visual)
- [Testes e resultados](#testes-e-resultados)
- [Segurança e limitações](#segurança-e-limitações)

## Objetivo e contexto

Projeto educacional desenvolvido para o desafio **Agente Financeiro com MCP**, da DIO. O Astra Finance apresenta um chat em português para consultar contas, saldos e transações fictícias, calcular gastos por categoria e explicar os resultados.

O projeto conecta o cliente a dois ambientes distintos. O MCP da Pluggy permite consultar documentação sobre Open Finance brasileiro. O MCP da Plaid cria um Item e viabiliza consultas ao Sandbox. A Plaid é usada como laboratório de testes, não como representação do Open Finance brasileiro.

## Tecnologias utilizadas

| Tecnologia ou recurso | Aplicação no projeto |
|---|---|
| Node.js | Servidor HTTP local, cliente MCP e processamento das consultas |
| Model Context Protocol (MCP) | Comunicação com ferramentas locais por STDIO e com a documentação da Pluggy por Streamable HTTP |
| Plaid Sandbox | Criação de um Item de teste e consulta de contas e transações fictícias |
| Qwen2.5 0.5B Instruct | Geração local de uma explicação contextual e sugestão de pergunta |
| HTML, CSS e JavaScript | Interface responsiva do chat |
| JSON e arquivos .env | Amostra demonstrativa e configuração local das credenciais |
| Testes integrados do Node.js | Validação dos cálculos, filtros, conexões e proteções |

O Qwen é opcional. Se o modelo ainda não estiver instalado, o chat continua apresentando os resultados calculados. Perguntas e credenciais ficam no computador.

## Estrutura do projeto

```text
Agente Financeiro com MCP/
├── config/          # Configuração privada da Plaid e modelo .env.example
├── dados/           # Amostra fictícia usada pelo modo offline
├── docs/            # Especificação OpenSpec, avaliação e imagens
├── entrega/         # Demonstração HTML, teste visual e pacote ZIP
├── executar/        # Atalhos do Windows
├── materiais-desafio/ # PDFs de referência da DIO
├── scripts/         # Preparação, instalação da IA, demonstração e empacotamento
├── src/
│   ├── agente/      # Regras, classificação de intenções e IA local
│   ├── backend/     # Servidor HTTP e servidor MCP local
│   ├── frontend/    # Chat HTML, CSS e JavaScript
│   └── integracoes/ # Clientes da Plaid e da documentação Pluggy
├── testes/          # Suítes funcionais, Sandbox e IA
├── .cache/          # Cache, modelo local e arquivos temporários
├── node_modules/    # Dependências locais do Node.js
├── package.json
└── README.md
```

As credenciais locais estão em `config/.env` e `config/.env.plaid`. O Git as ignora. Os arquivos `.env.example` e `entrega/Entrega-Astra-Finance.zip` não incluem valores secretos. Não distribua a pasta de trabalho completa.

## Como executar

### Demonstração portátil

Abra `entrega/Astra-Finance.html` no navegador. A página não precisa de instalação, conexão MCP ou acesso à internet. Ela usa quatro contas e doze movimentações fictícias embutidas. Para ver o layout em larguras de celular, abra `entrega/Responsivo.html`.

### Chat com dados locais

Abra `executar/Offline.cmd` e acesse [http://127.0.0.1:4387](http://127.0.0.1:4387). Esse modo usa `dados/dados.json` pelo MCP local.

### Chat integrado à Plaid Sandbox

Em Windows x64, abra `executar/Instalar-IA.cmd` uma vez para instalar as dependências e baixar o Qwen local. O modelo tem cerca de 491 MB e o arquivo é conferido por SHA-256. O download requer conexão à internet.

Depois, abra `executar/Iniciar.cmd` e acesse [http://127.0.0.1:4388](http://127.0.0.1:4388). O primeiro preparo do Sandbox exige Node.js, `uvx`, Client ID e secret Sandbox preenchidos localmente em `config/.env`. Os comandos encerram com Ctrl+C no terminal.

## Como funciona uma consulta

1. O navegador envia a pergunta ao servidor local por `POST /chat`.
2. O classificador identifica a intenção e o servidor escolhe a ferramenta MCP de contas ou movimentações.
3. Na integração, o backend consulta a API da Plaid exclusivamente em `sandbox.plaid.com`. Contas são lidas por `/accounts/get` e as transações por `/transactions/get`, percorrendo as páginas retornadas.
4. O código calcula os totais e separa saldo disponível, dívida de cartão, transferências, pagamentos de dívida e movimentações pendentes.
5. Se o Qwen estiver instalado, recebe a pergunta e o resumo calculado localmente. Ele sugere uma explicação e uma próxima pergunta a partir de opções limitadas. Os números exibidos vêm dos cálculos do código.

Para contas de depósito, o chat soma somente valores disponíveis informados. Crédito livre de cartão não é dinheiro depositado. Valores positivos de transação na Plaid são saídas. A conversão para reais não está implementada.

A integração de documentação da Pluggy está em `src/integracoes/pluggy.mjs`. Para testá-la separadamente, execute `node src/integracoes/pluggy.mjs` na raiz do projeto. Ela pesquisa a FAQ oficial para explicar o conceito de Item.

## Demonstração visual

Capturas do projeto estão em `docs/images/`. O arquivo `entrega/Responsivo.html` apresenta a interface em 360 × 740 e 390 × 844. Nas telas estreitas, os registros tabulares se tornam cartões para facilitar a leitura.

## Testes e resultados

Com os servidores ativos e o modelo instalado, execute `npm test` na raiz do projeto. A suíte inclui 20 verificações funcionais, do Sandbox e do modelo local. Também foi conferido que o conteúdo final do ZIP abre e executa a demonstração offline.

A consulta registrada em 22/12/2026 retornou 14 contas e 48 transações confirmadas no período móvel de 90 dias. Os totais são próprios do Sandbox e podem mudar em consultas futuras.

Para atualizar os artefatos:

| Ação | Comando |
|---|---|
| Regerar a demonstração portátil | `node scripts/demo.mjs` |
| Regenerar e verificar o pacote | `python -B scripts/empacotar.py` |
| Gerar o Item de teste | `node scripts/preparar.mjs` |

A avaliação detalhada está em [docs/AVALIACAO.md](docs/AVALIACAO.md) e os critérios funcionais estão em [docs/OpenSpec.md](docs/OpenSpec.md). O pacote regenerado fica em `entrega/Entrega-Astra-Finance.zip`.

## Segurança e limitações

- O projeto consulta apenas o Sandbox da Plaid e oferece operações de leitura.
- Credenciais e token ficam no backend, em arquivos ignorados pelo Git.
- O servidor local é destinado ao uso individual em localhost. Ele não está preparado para usuários remotos.
- A classificação de intenções tem cobertura limitada. Filtros por estabelecimento não estão implementados.
- O Qwen local é pequeno. Pode sugerir uma explicação pouco útil, sem substituir os totais calculados.
- Webhooks, conversão cambial e integração de produção não fazem parte desta versão.
