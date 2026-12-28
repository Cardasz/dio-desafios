# Regras de negócio

A coluna de origem classifica a regra. Os mínimos de participação e as demais escolhas que detalham a narrativa são explicitados nas [decisões](decisoes-de-modelagem.md).

| Regra | Origem | Enunciado |
| :--- | :--- | :--- |
| RN01 | Explícita na narrativa | O cliente solicita atendimento para o veículo levado à oficina. |
| RN02 | Explícita na narrativa | A equipe preenche a OS com número, emissão, valor, status, prazo de conclusão e entrega prevista. |
| RN03 | Explícita na narrativa | A equipe designada ao veículo naquela visita identifica os serviços e responde pela execução dos que forem autorizados. |
| RN04 | Explícita na narrativa | Cada mecânico tem código, nome, endereço e especialidade. |
| RN05 | Explícita na narrativa | A oficina consulta o valor tabelado do serviço para orçar a mão de obra. |
| RN06 | Explícita na narrativa | Cada peça utilizada contribui com o respectivo valor para a OS. |
| RN07 | Explícita na narrativa | Mão de obra e peças compõem o valor total. |
| RN08 | Explícita na narrativa | A oficina só pode iniciar os serviços após o cliente autorizar a OS. |
| RN09 | Complementada pela aula | Um cliente pode levar veículos distintos em diferentes atendimentos. |
| RN10 | Complementada pela aula | Uma ordem admite vários serviços e o cadastro de cada serviço pode ser usado em outras ordens. |
| RN11 | Complementada pela aula | Uma ordem admite várias peças e o cadastro de cada peça pode participar de outras ordens. |
| RN12 | Complementada pela aula | Distinguir conserto e revisão no catálogo de serviços. |
| RN13 | Premissa de modelagem | Um profissional pode integrar várias equipes. Toda equipe constituída tem ao menos um membro. O vínculo da OS com a equipe é imutável. |
| RN14 | Premissa de modelagem | Uma OS representa um veículo e um solicitante, com pelo menos um serviço desde a emissão. O mesmo veículo pode voltar com outro solicitante. |
| RN15 | Premissa de modelagem | Cada par OS e item de catálogo tem uma só ocorrência, com quantidade positiva e preço aplicado não negativo. Peças são opcionais. |
| RN16 | Premissa de modelagem | Seguir o ciclo abaixo, distinguir previsões e realizações e impedir saltos de etapa. |
| RN17 | Premissa de modelagem | Somente o solicitante decide, uma vez para a ordem inteira, com resultado e instante. A recusa cancela a ordem. |
| RN18 | Premissa de modelagem | Códigos e número de OS são únicos em seu domínio e estáveis. Cada serviço consulta exatamente uma tarifa, que pode ser compartilhada. |
| RN19 | Premissa de modelagem | Calcular cada subtotal em reais e somar as linhas já arredondadas. Não permitir edição manual dos derivados. |

## Ciclo proposto para RN16 e RN17

| Estado | Entrada e condições | Próximo estado |
| :--- | :--- | :--- |
| Em avaliação | OS emitida após identificar ao menos um serviço. A composição ainda pode mudar | Aguardando autorização ou Cancelada |
| Aguardando autorização | Orçamento fechado para apresentação. Nenhuma decisão registrada | Autorizada ou Cancelada |
| Autorizada | Decisão favorável do solicitante registrada com data e hora | Em execução ou Cancelada |
| Em execução | Mesma equipe da avaliação e início posterior à aprovação | Concluída |
| Concluída | Trabalhos finalizados e instante de conclusão preenchido | Entregue |
| Entregue | Veículo devolvido e entrega efetiva registrada | Terminal |
| Cancelada | Desistência antes do início ou resposta negativa | Terminal |

O par Cliente–OS em **Decide** deve pertencer a **Solicita**. Recusa e cancelamento ocorrem juntos. Desistência sem resposta deixa Decide ausente. Se houver desistência após aprovação, conservar a decisão favorável e impedir a execução da ordem cancelada. Nunca inferir autorização apenas pela existência de resposta.

Emissão, conclusão prevista e entrega prevista são obrigatórias desde a abertura. A data de emissão não pode superar a conclusão prevista, que não pode superar a entrega prevista. Atrasos são possíveis. O instante da decisão deve ser igual ou posterior à emissão. Se houver execução, exigir decisão favorável anterior ao início. Início ≤ conclusão efetiva ≤ entrega efetiva. Comparar os instantes no mesmo fuso da oficina.

Somente Em execução, Concluída e Entregue têm início. Somente Concluída e Entregue têm conclusão efetiva. Apenas Entregue tem entrega efetiva. A OS cancelada conserva as condições orçadas, sem representar cobrança.

## Orçamento e histórico

**RN05, RN15 e RN19.** Na inclusão, copiar o valor da tarifa ou o preço da peça para o vínculo correspondente. Uma tarifa pode atender vários serviços de mesmo preço. O catálogo pode mudar para ordens futuras. Após enviar o orçamento ao cliente, congelar itens, quantidades e valores. Se for preciso renegociar antes do início, cancelar a OS e emitir outra. Preservar os cadastros usados sem reaproveitar códigos nem trocar o significado de um item.

- Quantidade de serviço em execuções inteiras. Peças admitem frações quando a unidade permitir, por exemplo litros de óleo. Repetições do mesmo item são agrupadas pelo par com um único preço.
- Subtotal = quantidade × valor unitário aplicado, arredondado ao centavo mais próximo, com meio centavo para cima. Usar aritmética decimal exata em eventual implementação.
- Total = soma dos subtotais de Inclui + soma dos subtotais de Utiliza. A soma de materiais ausentes é zero. Somar cada grupo separadamente evita multiplicar serviços pelo número de peças.

A cardinalidade limita a quantidade de participações. Identidade do decisor, ordem temporal, congelamento dos preços e imutabilidade da equipe exigem controles adicionais em uma implementação.
