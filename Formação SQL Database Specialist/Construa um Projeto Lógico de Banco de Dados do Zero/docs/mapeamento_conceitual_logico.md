# Do modelo conceitual ao relacional

## Fonte e plano

A fonte principal é o projeto local *Construindo um Esquema Conceitual para Banco De dados*. O levantamento confrontou seu README, diagrama em XML e PNG, requisitos, dicionário, decisões, matriz, validação e regras RN01–RN19. A numeração foi mantida. O projeto de e-commerce orientou apenas a forma da entrega.

O plano parte das oito entidades identificáveis e fixa uma linha por atendimento. Em seguida, resolve os três N:M, incorpora a decisão única ao cabeçalho, define as restrições e separa orçamento de atendimento concluído. A última etapa compara o catálogo físico com os diagramas e reconcilia itens e totais.

## Matriz de rastreabilidade

| Classe | Elemento e origem | Implementação lógica | Chaves, controles e justificativa |
| :--- | :--- | :--- | :--- |
| Herdado do modelo conceitual | Cliente, R01 Solicita, RN01 e RN09 | cliente → ordem_servico | PK id_cliente, FK obrigatória na OS. Um solicitante pode ter zero ou várias visitas. |
| Herdado do modelo conceitual | R02 Decide, RN08 e RN17 | decisao e decidido_em em ordem_servico | Uma decisão opcional por OS. O decisor é o próprio solicitante, sem uma segunda identidade conflitante. |
| Herdado do modelo conceitual | Veículo, R03 Recebe, RN02 e RN14 | veiculo → ordem_servico | Código estável e placa única. Cada OS exige um veículo, com zero ou muitas visitas por veículo. |
| Herdado do modelo conceitual | Equipe, R04 Avalia e executa, RN03 | equipe → ordem_servico | FK única no sentido de um só papel por OS. A mesma equipe atende muitas ordens e o vínculo não pode mudar. |
| Herdado do modelo conceitual | Mecânico, R05 Integra, RN04 e RN13 | mecanico, equipe e equipe_mecanico | PK do par. Mecânico (0,N), equipe (1,N). Membros atuais sem histórico de escala. |
| Herdado do modelo conceitual | Serviço, R06 Inclui, RN10 e RN12 | servico e item_servico | PK (numero_os, id_servico). OS (1,N), serviço (0,N). Tipo distingue conserto de revisão. |
| Herdado do modelo conceitual | Peça, R07 Utiliza, RN06 e RN11 | peca e item_peca | PK (numero_os, id_peca). Ambos (0,N). Materiais são opcionais e admitem quantidade decimal em litros. |
| Herdado do modelo conceitual | Referência de mão de obra, R08 Consulta, RN05 e RN18 | referencia_mao_obra → servico | Cada serviço exige uma tarifa, que pode precificar zero ou muitos serviços. |
| Herdado do modelo conceitual | Ordem de serviço, RN02 e RN16 | ordem_servico | Número como PK, datas e estado com CHECK e validação das transições. |
| Herdado do modelo conceitual | Composição, RN07, RN15 e RN19 | Duas tabelas de itens e vw_valores_os | Preço contratado por par. Subtotais arredondados antes da soma. Total calculado por OS. |
| Obrigatório da DIO | Mapeamento, implementação e persistência | Scripts 01 e 02, diagrama e dicionário | Criação em MySQL, chaves, dados determinísticos e carga transacional. |
| Obrigatório da DIO | Perguntas, SELECT, WHERE, ORDER BY, GROUP BY, HAVING, JOIN e cálculos | Script 03, especialmente Q03, Q09, Q14 e Q25 | Contagens distintas, agregação, filtros e evolução por competência. |
| Obrigatório da DIO | Testar e documentar | testes/integridade.sql, relatório e README | Verificação de resultados reais, rastreabilidade e execução local. |
| Decisão arquitetural | Estado e resposta sem duplicação de titular | Uma transição valida resultado e data | Uma linha já identifica o cliente. A autenticação de quem solicita a operação pertence à aplicação. |
| Melhoria complementar | Reutilização e auditoria dos valores | View de totais e diagnósticos independentes | O relatório não mantém uma segunda cópia editável do total. |
| Hipótese documentada | Unidade operacional e recorte temporal | UN, KIT e L. Q09–Q12 e Q16–Q25 conforme a pergunta | Apenas L aceita frações. Concluída e entregue representam execução finalizada, na data de conclusão técnica. |

## Detalhes de mapeamento

- **Entidades fortes.** Os oito códigos independentes tornam-se PKs. As três associações dependem das chaves dos pais. Não há entidade fraca adicional com discriminador parcial no original.
- **Atributos.** Nome, modelo, especialidade principal e endereço postal são simples para este uso. Não há endereço estruturado nem coleção de telefones na fonte. A participação múltipla do mecânico vira linhas da associação. Subtotais e valor total não são colunas gravadas.
- **1:1 opcional.** A resposta tem no máximo uma ocorrência por ordem. A relação entre cliente e decisões continua 1:N. Não existe outra relação 1:1 independente nem especialização EER. Conserto e revisão compartilham estrutura. PF e PJ não fazem parte do modelo.
- **Limites.** A ligação cliente–veículo é derivada das visitas. Q02 e Q03 medem apresentações. Não se pode inferir posse, quilometragem ou intervalos de propriedade. Não foram incluídos estoque, descontos, pagamentos ou documentos fiscais.
- **Participação mínima.** A criação de uma equipe com seus membros e a abertura de uma OS com o primeiro serviço são unidades de trabalho. O DDL isolado admite o pai antes da associação. Os diagramas retratam as FKs físicas. O fechamento de orçamento exige serviço e os diagnósticos verificam os dois mínimos.

Consulte as [regras](regras_de_negocio.md), o [modelo lógico](../modelagem/modelo_logico.md) e a [normalização](normalizacao.md).
