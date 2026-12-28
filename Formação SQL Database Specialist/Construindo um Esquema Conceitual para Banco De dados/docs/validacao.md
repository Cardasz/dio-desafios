# Validação do modelo conceitual

## Método e alcance

A revisão confrontou a narrativa e a transcrição com o [diagrama](../diagrams/modelo-conceitual.png), as [regras](regras-de-negocio.md) e as [decisões](decisoes-de-modelagem.md). Os exemplos são fictícios. Cada caso foi inspecionado conceitualmente e teve uma verificação auxiliar em Python na memória da sessão. Os cálculos usaram aritmética decimal. As verificações representam combinações de dados e condições de negócio, sem executar banco, aplicação ou integração externa.

## Cenários e resultados

| Caso | Entrada ou tentativa | Resultado observado | Regras |
| :--- | :--- | :--- | :--- |
| 01 | OS 1 com C1 e V1, OS 2 com C1 e V2 | A seleção por C1 reuniu V1 e V2 sem outro código de cliente | RN01, RN09, RN14 |
| 02 | V1 retorna na OS 3 com C2, após a OS 1 com C1 | A seleção por veículo manteve as OS 1 e 3. O vínculo com o solicitante é de cada visita | RN02, RN12, RN14, RN18 |
| 03 | Alinhamento a R$ 60, troca de óleo a R$ 40 e revisão dos freios a R$ 80 | Três serviços distintos somaram R$ 180,00 | RN10, RN12 |
| 04 | Dois filtros a R$ 20, quatro litros de óleo a R$ 30 e um kit de pastilhas a R$ 90 | Três materiais somaram R$ 250,00 | RN06, RN11, RN15 |
| 05 | Tentativa sem resposta, inclusive forçando o estado Autorizada, seguida de aprovação válida | Sem decisão, início bloqueado nas duas tentativas. Com aprovação do solicitante às 9 h, início permitido às 10 h | RN08, RN16, RN17 |
| 06 | Reajuste do filtro de R$ 20 para R$ 35 e do alinhamento de R$ 60 para R$ 75 | A composição dos casos 03 e 04 conservou R$ 430,00 antes e depois da alteração do catálogo | RN05, RN15 |
| 07 | Avaliação por E1 e execução proposta por E2, depois por E1 | E2 rejeitada e E1 admitida com decisão válida. Atributos de Mecânico e composição verificados no desenho | RN03, RN04, RN13 |
| 08 | Apenas revisão dos freios, sem material | Total de R$ 80,00 com conjunto vazio de peças | RN15 |
| 09 | Nova OS usa os mesmos códigos de alinhamento e filtro com preços reajustados | Códigos reutilizados e novo total de R$ 110,00 | RN10, RN11, RN18 |
| 10 | Serviços de R$ 150 e R$ 100, duas peças a R$ 80 e uma a R$ 40 | Mão de obra de R$ 250,00 mais R$ 200,00 em peças resultou em **R$ 450,00** | RN07, RN15, RN19 |
| 11 | Início anterior ou simultâneo à aprovação e tentativa em ordem cancelada | As três tentativas foram bloqueadas | RN16 |
| 12 | Resposta de C2 na ordem de C1 ou recusa de C1 | Nenhuma das respostas permitiu iniciar a execução | RN17 |
| 13 | Meio litro a R$ 10,01 por litro | O subtotal de R$ 5,005 foi arredondado para R$ 5,01 | RN19 |

Nos casos 01 e 02, a simulação filtrou identificadores de visita. A distinção de tipo e as datas foram verificadas no modelo. Nos casos 05, 07, 11 e 12, o predicado de início exigiu estado Autorizada, resposta favorável do solicitante, instante anterior ao início e igualdade entre equipe atribuída e equipe executora. As duas equipes são entradas do ensaio, não dois vínculos persistidos.

## Conferência dos artefatos

- O XML foi aberto, interpretado e renderizado localmente. A estrutura contém oito entidades, oito losangos, 16 ligações de participação e oito ligações de atributos. As 16 indicações de mínimo e máximo foram confrontadas com a matriz de relacionamentos.
- O [dicionário](dicionario-de-dados.md) cobre 29 atributos das entidades e oito dos relacionamentos. Cada entidade apresenta um identificador sublinhado. Quantidades, preços aplicados e subtotais pertencem aos dois vínculos N:N. A presença de decisão não obrigatória permite aguardar autorização.
- O PNG foi reaberto com System.Drawing e inspecionado visualmente. A primeira renderização aproximava o subtotal da caixa Peça e os traços de Cliente de seus rótulos. A versão revista ajustou elipses e conectores. A verificação binária conferiu assinatura, dimensões de 4400 × 3240, integridade dos blocos e descompressão da imagem.
- A [matriz de rastreabilidade](matriz-de-rastreabilidade.md) cobre RN01 a RN19. O README apresenta os arquivos reais e o roteiro de visualização.

## Conclusão e limites

Os dez cenários solicitados e os três adicionais são compatíveis com as premissas adotadas. A aprovação de uma parte da OS, a troca de equipe e a substituição de membros durante o trabalho não têm histórico próprio. A futura aplicação deverá controlar transições, impedir alterações posteriores à autorização e validar as identidades dos participantes.

Não houve importação na interface do diagrams.net, inspeção no GitHub ou homologação pela oficina. A conclusão se restringe ao projeto conceitual.
