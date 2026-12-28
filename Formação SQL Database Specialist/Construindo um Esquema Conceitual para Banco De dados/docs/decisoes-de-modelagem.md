# Decisões de modelagem

## Leitura do diagrama

Adaptação de Chen com entidades retangulares e atributos internos para reduzir o número de linhas. Identificadores aparecem sublinhados. Losangos representam relacionamentos e elipses mostram atributos próprios desses vínculos. A barra antes do valor total e o contorno tracejado dos subtotais sinalizam derivados.

O par junto a A indica quantas vezes **uma ocorrência de A** participa do vínculo com B. Mínimo zero permite ausência, mínimo um exige participação, máximo um limita a uma ocorrência e N admite várias. Por exemplo, em Recebe, Veículo (0,N) pode ter várias ordens e OS (1,1) exige um único veículo.

| ID | A e participação | Relação | B e participação | Atributos do vínculo | Justificativa | Regra |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| R01 | Cliente (0,N) | Solicita | Ordem de serviço (1,1) | — | Uma conta pode aguardar atendimento. Cada OS identifica um solicitante. | RN01 |
| R02 | Cliente (0,N) | Decide | Ordem de serviço (0,1) | Resultado, Instante | Uma OS pode aguardar resposta. Apenas o solicitante pode decidir, uma vez. | RN08 |
| R03 | Veículo (0,N) | Recebe | Ordem de serviço (1,1) | — | O veículo pode ser pré-cadastrado e voltar em outras datas. Cada OS trata um veículo. | RN02 |
| R04 | Equipe (0,N) | Avalia e executa | Ordem de serviço (1,1) | — | A equipe pode estar livre. Uma só equipe assume ambas as etapas, mesmo que a execução não venha a ocorrer. | RN03 |
| R05 | Mecânico (0,N) | Integra | Equipe (1,N) | — | Profissionais podem aguardar alocação ou participar de várias equipes. Equipe constituída exige ao menos um membro. | RN13 |
| R06 | Ordem de serviço (1,N) | Inclui | Serviço (0,N) | Quantidade, Valor unitário aplicado, Subtotal | A emissão exige um primeiro serviço identificado. O catálogo pode preceder o uso. | RN10 |
| R07 | Ordem de serviço (0,N) | Utiliza | Peça (0,N) | Quantidade, Valor unitário aplicado, Subtotal | Inspeção pode dispensar materiais. Peça pode existir sem consumo. | RN11 |
| R08 | Serviço (1,1) | Consulta | Referência de mão de obra (0,N) | — | Cada serviço usa uma tarifa vigente. Serviços podem compartilhar tarifa, inclusive antes de qualquer venda. | RN05 |

## Do primeiro esboço ao modelo refinado

**D01 · Atendimento.** Cliente identifica quem solicita e pode autorizar. Veículo reúne o histórico de manutenção. Um vínculo direto de posse confundiria quem levou o veículo com o proprietário. O caminho Cliente → Solicita → OS ← Recebe ← Veículo produz os pares de apresentação efetivos. Essa relação derivada é N:N, opcional nos dois lados. A placa é uma pista de busca atual. A identidade estável é o código.

**D02 · Equipe.** Mecânico descreve o profissional. Equipe reúne os profissionais responsáveis pelo atendimento. Admitimos equipes compartilhando mecânicos e recusamos equipe vazia. Integra é N:N sem atributos adicionais. Uma escala datada só seria necessária para provar a composição histórica. A igualdade exigida é da equipe, sem promessa de membros imutáveis. Um único vínculo fixo por OS evita divergência entre equipe avaliadora e executora. A designação de veículo a equipe vale naquela visita, não em todas as visitas futuras.

**D03 · Serviços e tarifas.** Conserto e revisão usam os mesmos dados e relações. Tipo em Serviço permite combiná-los na mesma OS. Especialização seria útil se cada tipo tivesse atributos ou restrições próprios. Referência de mão de obra centraliza a tarifa atual compartilhável. Cada linha do tarifário tem identidade própria e pode aguardar associação. A OS conserva o preço aplicado, sem reproduzir todas as versões do tarifário.

**D04 · Composição.** Ordem de serviço identifica o evento e Peça representa o material reutilizável. Inclui e Utiliza carregam os atributos dos dois N:N. Não há identidade de linha independente nem relacionamento de terceiro com ela. Por isso, os losangos bastam. A quantidade e o preço dependem do par, enquanto a descrição vigente depende do código de catálogo. Valores históricos são fatos da negociação. Subtotal e total derivam da composição e não admitem uma segunda fonte de edição. O modelo pressupõe uma unidade comercial estável por peça e dispensa observações livres.

**D05 · Emissão e decisão.** A oficina faz a triagem antes de emitir. Em avaliação já há um serviço identificado, embora o diagnóstico possa crescer. Um rascunho vazio ficaria fora da OS. Solicita é obrigatório na OS. Decide é opcional até a resposta e carrega resultado e instante. Um indicador isolado perderia a distinção entre recusa e ausência de resposta. Uma entidade de autorizações seria necessária para várias rodadas ou aprovação parcial. A regra de mesmo cliente é uma restrição entre dois relacionamentos.

**D06 · Ciclo.** Conclusão corresponde ao término técnico e entrega à devolução do veículo. A narrativa pede prazos. As datas realizadas e o início foram acrescentados para verificar a sequência. A situação atual controla o avanço, enquanto a resposta do cliente preserva a evidência de autorização mesmo em cancelamento posterior.

## Pontos para homologação

Confirmar com a oficina a abertura após triagem, a alocação em várias equipes, o compartilhamento de tarifas, a autorização integral sem procurador e o cancelamento somente antes do início. Estas escolhas delimitam a solução acadêmica.
