# Requisitos do sistema de ordens de serviço

## Problema e recorte

A oficina precisa responder quem solicitou o atendimento, qual veículo foi recebido, quem avaliou e executará o trabalho, o que foi orçado e quando o cliente concordou. A unidade de acompanhamento é uma ordem de serviço (OS) por atendimento. Uma nova visita preserva as ordens anteriores.

A recepção identifica o solicitante e o veículo. A equipe identifica o primeiro serviço e emite a OS com os prazos. A oficina completa o orçamento a partir da tabela de mão de obra e dos materiais, apresenta o conjunto ao cliente e aguarda a decisão. Após aprovação, registra início, conclusão e entrega. Uma recusa encerra o fluxo sem execução.

## Requisitos funcionais e aceite

| ID | Capacidade | Evidência esperada |
| :--- | :--- | :--- |
| RF01 | Cadastrar clientes e veículos | Distinguir dois veículos de um cliente e reconstituir as visitas de cada veículo |
| RF02 | Formar equipes | Identificar os membros com código, nome, endereço e especialidade e manter uma equipe por OS |
| RF03 | Emitir e acompanhar a OS | Recuperar número, emissão, estado, valor, prazos e datas realizadas |
| RF04 | Orçar mão de obra | Diferenciar consertos e revisões e consultar a referência de cada serviço |
| RF05 | Compor materiais | Aceitar diversas peças ou nenhuma e reaproveitar o catálogo |
| RF06 | Controlar a autorização | Identificar quem decidiu, quando e com qual resultado. Impedir início sem aprovação |
| RF07 | Preservar o valor | Recalcular uma ordem com as quantidades e os preços aplicados, mesmo após reajustes |
| RF08 | Disponibilizar o modelo | Entregar o [diagrama editável](../diagrams/modelo-conceitual.drawio) e o [PNG](../diagrams/modelo-conceitual.png) com legenda |

## Fontes e método

A narrativa fornecida no enunciado prevalece sobre ruídos da transcrição local de [Modelando do Zero](https://youtu.be/S8yzx_jhL78). A leitura da transcrição orientou a identificação de objetos e a revisão do escopo (00:40), o tratamento do tipo de serviço (01:20), a composição do orçamento (01:56), os dois N:N (02:40), os atributos de relacionamento (03:25) e a exportação em PNG (04:02).

O primeiro esboço ligava cliente, veículo, equipe e OS aos catálogos. A releitura separou solicitação e decisão, transferiu preços aplicados para os vínculos e distinguiu prazo de realização. As [decisões](decisoes-de-modelagem.md) justificam esses refinamentos. A [matriz](matriz-de-rastreabilidade.md) separa as exigências das hipóteses adotadas.

Não entram no modelo propriedade legal de veículos, agendamento recorrente, emissão fiscal, fornecedores, contas a receber, folha, estoque ou histórico de escalas. O escopo termina na entrega ou no cancelamento.
