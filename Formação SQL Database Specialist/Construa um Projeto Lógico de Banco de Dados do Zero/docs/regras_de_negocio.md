# Regras de negócio

A numeração acompanha o projeto conceitual da oficina. As regras são herdadas. Os mecanismos de implementação e os limites desta versão aparecem na última coluna.

| Regra | Enunciado | Garantia e alcance |
| :--- | :--- | :--- |
| RN01 | O cliente apresenta o veículo | Dois vínculos obrigatórios da OS identificam o atendimento. O sistema não declara propriedade legal. |
| RN02 | A OS tem número, emissão, valor, estado e dois prazos | PK, campos obrigatórios, CHECK de prazos e visão vw_valores_os. |
| RN03 | A mesma equipe avalia e executa | Uma FK por ordem. O gatilho os_fluxo impede reatribuição. |
| RN04 | Mecânico tem código, nome, endereço e especialidade | PK, campos obrigatórios e verificação de texto não vazio. Uma especialidade principal. |
| RN05 | A mão de obra usa o tarifário | Serviço aponta a uma tarifa compartilhável. O gatilho compara o preço informado com a referência vigente na inclusão. |
| RN06 | Cada material contribui pelo preço aplicado | A inclusão confere o preço no cadastro da peça. Uma OS pode dispensar peças. |
| RN07 | Total inclui serviços e materiais | A visão soma grupos independentes. Uma classe ausente vale zero. Não há desconto. |
| RN08 | O solicitante aprova antes da execução | registrar_decisao confere o solicitante e a etapa. Estado, decisão e instantes precisam ser coerentes. |
| RN09 | Cliente pode apresentar vários veículos | O histórico vincula cada solicitante a suas visitas, inclusive quando o veículo volta com outra pessoa. |
| RN10 | Uma ordem admite vários serviços, reutilizáveis | A PK de item_servico é o par ordem e atividade. |
| RN11 | Uma ordem admite várias peças, reutilizáveis | A PK de item_peca é o par ordem e material. |
| RN12 | Distinguir revisão e conserto | CHECK em tipo. Não há atributos exclusivos que exijam subtipos. |
| RN13 | Equipe possui membros e mantém identidade durante a OS | A associação permite múltiplas equipes por mecânico. A abertura verifica a presença de membros. A aplicação deve criar equipe e membros em conjunto e impedir a retirada do último. D08 identifica desvios. |
| RN14 | Uma OS tem um veículo, um solicitante e pelo menos um serviço | abrir_os grava o conjunto atomicamente. O fluxo bloqueia saída da avaliação sem serviço. Inserção direta de cabeçalho pode deixar avaliação incompleta. D09 e D10 verificam a carga. |
| RN15 | Quantidades positivas e valores não negativos | CHECK nas linhas e preços. Somente litros admitem fração. A quantidade pode mudar durante a avaliação. Identidade, valor aplicado e unidade são protegidos. |
| RN16 | Avançar sem pular etapas | os_abertura, os_fluxo e os CHECKs de estado e cronologia. Prazos e eventos já ocorridos não podem ser reescritos. |
| RN17 | A decisão é única e integral | A resposta é opcional até a decisão. O procedimento registra recusa e cancelamento juntos. A ordem guarda a decisão mesmo se cancelada após aprovação. |
| RN18 | Identificadores estáveis e uma tarifa por atividade | PKs, placa e nome de equipe únicos e FKs RESTRICT. Não reutilizar códigos. A política de cadastro deve impedir a troca do significado de um código. |
| RN19 | Arredondar por linha antes de somar | DECIMAL exato e ROUND com duas casas por par. Meio centavo positivo arredonda para cima. Não há coluna editável de total. |

## Ciclo da ordem

| Origem | Destinos válidos | Condição |
| :--- | :--- | :--- |
| Nova | EM_AVALIACAO | Emissão ≤ previsão de conclusão ≤ previsão de entrega |
| EM_AVALIACAO | AGUARDANDO_AUTORIZACAO ou CANCELADA | Há serviço. O orçamento deixa de admitir alterações. |
| AGUARDANDO_AUTORIZACAO | AUTORIZADA ou CANCELADA | Aprovação, recusa ou desistência sem resposta |
| AUTORIZADA | EM_EXECUCAO ou CANCELADA | Início estritamente posterior à aprovação ou desistência antes do início |
| EM_EXECUCAO | CONCLUIDA | Conclusão técnica igual ou posterior ao início |
| CONCLUIDA | ENTREGUE | Entrega igual ou posterior ao término |
| ENTREGUE ou CANCELADA | Nenhum | Estado terminal |

A data de decisão não pode anteceder a emissão. Uma conclusão tardia é válida. As previsões correspondem a compromissos e as datas efetivas registram fatos. O modelo não confunde devolução com conclusão. Em caso de erro na composição, cancelam-se os orçamentos antes do início e abre-se nova OS. Excluir linhas históricas diretamente é proibido.

## Fronteira transacional

A criação de OS em operação normal deve passar por abrir_os, que controla a própria transação. A carga em lote usa outra rota, com todos os cabeçalhos e itens na mesma transação. Não chamar abrir_os dentro de outra transação. Para registrar uma resposta, chamar registrar_decisao com o código do cliente autenticado, o número da OS, o resultado e o instante na ordem indicada no DDL.

O banco garante que a decisão pertence ao solicitante registrado. Só a aplicação pode autenticar quem está operando. Em produção, conceder execução das rotinas necessárias em vez de acesso direto irrestrito às tabelas, restringir edição e excluir informações pessoais dos relatórios públicos. As permissões do servidor não foram alteradas. A manutenção dos membros da equipe deve serializar mudanças por equipe. Não há histórico nominal de escala nem controle de concorrência testado sob carga.

## Critérios das consultas

Q02–Q03 tratam de veículos apresentados. Q05 inclui canceladas. Q07 abrange avaliação e espera por resposta. Q09–Q12 medem trabalhos tecnicamente finalizados. Q13–Q15 exibem todos os orçamentos, identificáveis pela OS. Q16–Q19 e Q21–Q25 avaliam CONCLUIDA e ENTREGUE pela conclusão efetiva. Q20 exibe também todas as atribuições. Q25 compara meses observados com conclusão. Não há dados de recebimento ou nota fiscal.
