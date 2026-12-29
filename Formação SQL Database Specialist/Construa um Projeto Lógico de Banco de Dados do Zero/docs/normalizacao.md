# Dependências funcionais e normalização

A análise considera o estado válido em um instante. Os nomes resumidos abaixo correspondem às colunas homônimas ou aos respectivos códigos no [dicionário](dicionario_de_dados.md). As chaves candidatas são os determinantes mínimos de todas as colunas da linha.

| Relação | Chaves candidatas | Dependências não triviais consideradas |
| :--- | :--- | :--- |
| cliente | id_cliente | Código → nome. Homônimos são permitidos. |
| veiculo | id_veiculo ou placa | Cada chave determina a outra e o modelo. Uma placa identifica o cadastro atual, mas o código sustenta o histórico. |
| mecanico | id_mecanico | Código → nome, endereço e especialidade. Não se assume nome exclusivo. |
| equipe | id_equipe ou nome | Código e nome determinam um ao outro pela unicidade operacional. |
| equipe_mecanico | id_equipe + id_mecanico | Não há atributos fora do par nem dependência de um membro para uma única equipe. |
| referencia_mao_obra | id_referencia | Código → valor vigente. Valores iguais podem pertencer a tarifas diferentes. |
| servico | id_servico | Código → descrição, tipo e referência. Uma tarifa pode precificar vários serviços. |
| peca | id_peca | Código → descrição, unidade e preço atual. A unidade não determina preço. |
| ordem_servico | numero_os | Número → três participantes, prazos, estado, resposta e instantes. Nem o veículo nem a combinação de solicitante e veículo identifica uma única visita. |
| item_servico | numero_os + id_servico | Par → quantidade e valor aplicado. Cada serviço pode ser orçado em momentos e preços diferentes. |
| item_peca | numero_os + id_peca | Par → quantidade e valor aplicado. A mesma peça admite quantidades e preços diferentes por atendimento. |

## Avaliação por forma normal

**1FN.** Cada célula contém um valor de seu domínio. O endereço é a linha postal indivisível para esta finalidade. Não há listas de serviços, peças ou membros. As datas opcionais e a decisão ausente representam eventos que ainda não ocorreram.

**2FN.** Nas relações com chave simples não há parte própria da chave determinando atributos não primos. A associação de equipe contém apenas as chaves. Nos dois conjuntos de itens nem a ordem sozinha nem o catálogo sozinho determinam quantidade ou preço contratado. Persistir o modelo do veículo ou a unidade de consumo em cada linha produziria dependências desnecessárias.

**3FN.** O caminho numero_os → id_veiculo → modelo exige separar dados cadastrais do cabeçalho. De modo semelhante, id_servico → id_referencia → valor vigente justifica o tarifário. O nome da equipe e o endereço do profissional permanecem nos respectivos cadastros. A decisão é própria do atendimento e o cliente responsável já está determinado pela OS.

**BCNF.** Sob as dependências declaradas, os determinantes das DFs não triviais são superchaves. Isso sustenta BCNF nas projeções relacionais com essas chaves. Restrições condicionais em colunas opcionais merecem cuidado no SQL. Uma ordem em execução exige aprovação, mas o estado não determina globalmente o resultado da decisão, pois uma cancelada admite ausência, recusa ou autorização anterior. Nem os prazos nem os instantes são definidos por intervalos fixos, ainda que a carga de exemplo use intervalos regulares.

## Decomposição e anomalias

Se a tarifa vigente fosse copiada em todos os serviços, uma alteração poderia atualizar apenas parte deles. A referência separada pode existir antes do primeiro serviço e sobrevive à retirada da última atividade que a utiliza. Assim se evitam anomalias de atualização, inserção e exclusão. A decomposição de uma ficha ampla em servico e referencia_mao_obra é sem perda para a ficha de serviço porque a interseção id_referencia é chave do segundo conjunto. As duas dependências são verificáveis localmente. O mesmo argumento vale para a separação veículo–OS e cabeçalho–item.

Já a quantidade e o preço aplicado descrevem o par contratado. A troca de uma tarifa não deve recalcular o passado. O subtotal depende de quantidade e preço, por isso é calculado. O total depende do conjunto de itens e é apresentado por visão. Juntar as duas coleções de itens diretamente pelo número cria combinações entre linhas sem relação de pareamento. A visão agrega cada coleção por OS antes de juntá-las. A consulta de conferência usa UNION ALL e um cálculo alternativo.

## Índices

As PKs compostas das linhas começam com numero_os e servem à leitura de um orçamento. O InnoDB fornece índices necessários às FKs quando falta um prefixo compatível. O índice de veículo e emissão atende histórico por veículo. O de situação e conclusão apoia recortes de finalizadas. Os planos observados estão no [relatório](../testes/resultados_testes.md). Evitou-se indexar cada coluna sem uma consulta que justificasse o custo.
