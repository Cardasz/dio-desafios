# Dicionário conceitual

N representa a narrativa, A a orientação da aula e P uma premissa de projeto. A origem indica o motivo para registrar o dado. A classificação e a obrigatoriedade detalham o desenho escolhido. Os identificadores valem no contexto de cada entidade. A barra no diagrama e o contorno tracejado denotam cálculo.

## Entidades

| Entidade | Atributo | Descrição | Classificação | Obrigatório | Origem |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Cliente | Código | Distingue solicitantes homônimos | Identificador | Sim | P |
| Cliente | Nome | Identificação para atendimento | Simples | Sim | P |
| Veículo | Código | Identidade estável entre visitas | Identificador | Sim | P |
| Veículo | Placa | Identificação operacional atual, única entre cadastros ativos | Simples | Sim | P |
| Veículo | Modelo | Descrição do modelo atendido | Simples | Sim | P |
| Ordem de serviço | Número | Número único da OS | Identificador | Sim | N |
| Ordem de serviço | Emissão | Instante de abertura | Simples | Sim | N |
| Ordem de serviço | Status | Etapa atual definida em RN16 | Simples | Sim | N |
| Ordem de serviço | Conclusão prevista | Prazo acordado para finalizar o trabalho | Simples | Sim | N |
| Ordem de serviço | Entrega prevista | Data combinada para devolver o veículo | Simples | Sim | N |
| Ordem de serviço | Início da execução | Instante de início após autorização | Simples | Condicional | P |
| Ordem de serviço | Conclusão efetiva | Instante de término dos serviços | Simples | Condicional | P |
| Ordem de serviço | Entrega efetiva | Instante da devolução ao cliente | Simples | Condicional | P |
| Ordem de serviço | Valor total | Soma dos subtotais das duas associações | Derivado | Sim | N |
| Equipe | Código | Identidade da equipe responsável | Identificador | Sim | P |
| Equipe | Nome | Denominação operacional | Simples | Sim | P |
| Mecânico | Código | Código único do profissional | Identificador | Sim | N |
| Mecânico | Nome | Nome do mecânico | Simples | Sim | N |
| Mecânico | Endereço | Endereço cadastral tratado como unidade | Simples | Sim | N |
| Mecânico | Especialidade | Área principal de atuação | Simples | Sim | N |
| Serviço | Código | Identidade da atividade no catálogo | Identificador | Sim | P |
| Serviço | Descrição | Trabalho oferecido pela oficina | Simples | Sim | P |
| Serviço | Tipo | Conserto ou revisão | Simples | Sim | A |
| Referência de mão de obra | Código | Identidade da tarifa atual | Identificador | Sim | P |
| Referência de mão de obra | Valor de referência | Preço vigente por unidade de serviço | Simples | Sim | N |
| Peça | Código | Identidade do material no catálogo | Identificador | Sim | P |
| Peça | Descrição | Nome do material | Simples | Sim | P |
| Peça | Unidade | Unidade de consumo, por exemplo litro ou kit | Simples | Sim | P |
| Peça | Preço atual | Valor vigente por unidade | Simples | Sim | N |

## Relacionamentos com atributos

Cada atributo é obrigatório quando o vínculo existe. A identificação de Inclui e Utiliza usa o par de participantes. Em Decide, a OS admite no máximo uma resposta. O próprio participante Cliente identifica o responsável.

| Relacionamento | Atributo | Descrição | Classificação | Obrigatório | Origem |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Inclui | Quantidade | Número positivo de execuções | Simples | Sim | P |
| Inclui | Valor unitário aplicado | Preço de mão de obra na inclusão | Simples | Sim | P |
| Inclui | Subtotal | Quantidade multiplicada pelo preço aplicado | Derivado | Sim | P |
| Utiliza | Quantidade | Consumo positivo na unidade da peça | Simples | Sim | P |
| Utiliza | Valor unitário aplicado | Preço da peça na inclusão | Simples | Sim | P |
| Utiliza | Subtotal | Quantidade multiplicada pelo preço aplicado | Derivado | Sim | P |
| Decide | Resultado | Autorizada ou recusada. A ausência do vínculo indica que não houve resposta. | Simples | Sim | P |
| Decide | Instante | Data e hora da resposta, inclusive quando há recusa | Simples | Sim | P |

Os instantes condicionais dependem do [ciclo da OS](regras-de-negocio.md). Conclusão prevista e entrega prevista representam compromissos distintos, ainda que coincidam no calendário.
