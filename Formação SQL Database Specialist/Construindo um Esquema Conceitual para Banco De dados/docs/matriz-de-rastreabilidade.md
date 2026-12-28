# Matriz de rastreabilidade

O atendimento é conceitual. Os identificadores remetem aos [requisitos](requisitos.md), às [regras](regras-de-negocio.md), aos [relacionamentos](decisoes-de-modelagem.md) e aos [casos de validação](validacao.md). O [dicionário](dicionario-de-dados.md) detalha os atributos do [diagrama](../diagrams/modelo-conceitual.png).

| RF | Necessidade | Origem | Evidência no modelo | Regra | Casos | Cobertura |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| RF01 | Atender clientes que apresentam veículos | Explícita na narrativa | Cliente e Veículo ligados pela OS, R01 e R03 | RN01 | 01 | Atendido |
| RF03 | Registrar a ordem de cada atendimento | Explícita na narrativa | OS, R03 e R04 | RN02 | 02 | Atendido |
| RF02 | Preservar a responsabilidade da equipe | Explícita na narrativa | Equipe, R04 | RN03 | 07 | Atendido |
| RF02 | Identificar os profissionais | Explícita na narrativa | Mecânico, R05 | RN04 | 07 | Atendido |
| RF04 | Consultar a tabela de mão de obra | Explícita na narrativa | Serviço e Referência, R08 | RN05 | 06 | Atendido |
| RF05 | Incluir o custo dos materiais | Explícita na narrativa | Peça, R07 | RN06 | 04 | Atendido |
| RF07 | Calcular o valor da ordem | Explícita na narrativa | Valor total, R06 e R07 | RN07 | 10 | Atendido |
| RF06 | Obter autorização antes de executar | Explícita na narrativa | Cliente, R02 | RN08 | 05 | Atendido |
| RF01 | Atender vários veículos por cliente | Complementada pela aula | R01 e R03, aula 00:40 | RN09 | 01 | Atendido |
| RF04 | Reutilizar serviços em ordens diferentes | Complementada pela aula | R06, aula 02:40 | RN10 | 03, 09 | Atendido |
| RF05 | Reutilizar peças em ordens diferentes | Complementada pela aula | R07, aula 02:40 | RN11 | 04, 09 | Atendido |
| RF04 | Distinguir conserto e revisão periódica | Complementada pela aula | Tipo de Serviço, aula 01:20 | RN12 | 02, 03 | Atendido |
| RF02 | Definir composição e estabilidade da equipe | Premissa de modelagem | R04 e R05 | RN13 | 07 | Adotada |
| RF01 | Definir a unidade de atendimento | Premissa de modelagem | R01, R03 e R06 | RN14 | 01, 02 | Adotada |
| RF07 | Preservar o orçamento histórico | Premissa de modelagem | Atributos de R06 e R07 | RN15 | 04, 06, 08, 10 | Adotada |
| RF03 | Controlar transições e datas | Premissa de modelagem | Status e datas da OS | RN16 | 05, 11 | Adotada |
| RF06 | Vincular a decisão ao orçamento | Premissa de modelagem | R01 e R02 | RN17 | 05, 12 | Adotada |
| RF04 | Identificar cadastros sem ambiguidade | Premissa de modelagem | Identificadores sublinhados, R08 | RN18 | 02, 09 | Adotada |
| RF07 | Definir a precisão do orçamento | Premissa de modelagem | Subtotal e Valor total | RN19 | 10, 13 | Adotada |

## Orientações de método e entrega

| Requisito | Origem | Evidência | Cobertura |
| :--- | :--- | :--- | :--- |
| Identificar objetos e refinar o esboço | Aula 00:40 e 03:25 | D01 a D06 com papéis, alternativas e consequências | Atendido |
| Avaliar atributos dos relacionamentos | Aula 03:25 | D04 e D05, oito atributos em três vínculos | Atendido |
| RF08 · Exportar o desenho | Aula 04:02 e enunciado | [PNG](../diagrams/modelo-conceitual.png) e [XML editável](../diagrams/modelo-conceitual.drawio) | Atendido |
| Publicar e submeter | Aula 04:02 | README e arquivos locais preparados | Etapa externa pendente de autorização |
