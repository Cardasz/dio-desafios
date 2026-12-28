# Regras de negócio

## Conta e carteira

**RN001 — Identidade.** Para cada cliente c, a contagem de linhas PF(c) mais PJ(c) deve ser 1 ao confirmar a transação. Os conjuntos são disjuntos e a união cobre todos os clientes. Cada subtipo herda a chave da conta. CPF identifica uma PF e CNPJ identifica uma PJ. Admitimos uma conta por documento canônico em cada subtipo. Uma mesma pessoa pode operar contas distintas. Validar formato, caracteres e dígitos verificadores segundo a especificação vigente antes de gravar, sem descartar zeros iniciais. Aceitar letras no domínio empresarial conforme a regra documental aplicável.

Uma implementação com três tabelas deve reservar a escrita a rotinas transacionais. Criar pai e filho juntos, bloquear a linha do pai antes de alterar qualquer ramo, verificar as duas contagens com leitura atual sob o mesmo bloqueio e reverter se a soma divergir de 1. Proibir alterações diretas de subtipo e supressão do filho isolado. Chaves estrangeiras e unicidade em cada ramo ainda permitiriam dois filhos diferentes ou nenhum. Aplicar a mesma disciplina para cargas em lote.

**RN002 — Carteira.** Uma conta pode iniciar sem formas e cadastrar várias, inclusive dois cartões. PIX e boleto representam preferências reutilizáveis. A cobrança concreta nasce no pedido. Desativar formas usadas preserva referências anteriores. Titular e modalidade são imutáveis.

**RN003 — Dados vedados.** Recusar qualquer campo de CVV, CVC ou equivalente já na fronteira de entrada. Não persistir esses valores em tabelas, logs, filas, anexos ou mensagens de erro. Usar uma lista explícita de campos permitidos e descrições comerciais controladas.

**RN013 — Instrumentos.** Para CARTAO exigir token opaco emitido pelo intermediador e validade mensal válida. Nos demais meios ambos devem ser nulos. Usar captura hospedada pelo intermediador, sem número integral na aplicação. Verificar atividade e validade antes de cobrar. Restringir acesso ao token ao serviço de pagamento. Assumir um provedor e tokens vinculados ao contexto da conta, sem inferir unicidade global.

## Compra e abastecimento

**RN005 — Titular.** Cada pedido exige um único comprador imutável. ABERTO pode avançar para CONFIRMADO após liquidação integral. CONCLUIDO exige pelo menos uma entrega concluída e nenhuma remessa em aberto. Cancelamento segue RN011. O estado comercial é independente das tentativas financeiras.

**RN006 — Conteúdo.** Sequência positiva e única dentro da compra. Cada linha indica uma oferta, que determina exatamente um produto e um vendedor. A quantidade é inteira e positiva. Duas linhas podem referenciar a mesma oferta em condições negociadas distintas.

**RN007 — Saldos.** Um par produto e unidade admite um saldo não negativo. Ausência de linha indica posição desconhecida, sem disponibilidade para venda. Zero representa posição conhecida e esgotada.

**RN008 — Origem.** Um fornecimento vigente por par fornecedor e produto. O vínculo indica capacidade de abastecer, sem atribuir a venda ao fornecedor. CNPJ é único dentro de fornecedor. A mesma organização pode exercer outros papéis.

**RN009 — Oferta.** Apenas uma oferta por par vendedor e produto, mesmo quando desativada. Nunca reatribuir o par de uma oferta usada. A quantidade anunciada é a cota restante do parceiro. O preço de catálogo é indicativo. A plataforma pode ter cadastro próprio de vendedor se operar venda direta.

**RN010 — Destino.** Calcular frete com destino e origem no fechamento. Gravar no pedido o valor acordado e o endereço de entrega, ambos imutáveis. O endereço é uma linha postal formatada para expedição. O cadastro pode mudar sem recálculo retroativo. Frete grátis equivale a zero.

**RN012 — Fechamento.** Criar pedido e linhas em uma transação, bloquear o pedido ao editar e rejeitar confirmação sem linha ou remoção da última. Ao contratar, congelar linhas, descrição de compra e preço unitário. Calcular total em BRL pela soma de quantidade × preço unitário mais o frete uma única vez. Preços não negativos, aritmética decimal exata e verificação de limites antes da gravação. Carrinhos e descontos separados ficam fora.

**RN016 — Disponibilidade proposta.** Para oferta ativa, limitar a venda ao menor entre a cota e a soma dos saldos livres do produto. Para inativas, permitir zero. Validar a cesta inteira sob bloqueio de ofertas e saldos em ordem estável, abatendo a cota e as unidades físicas atomicamente. Repor uma única vez em cancelamento, com origem informada pelo operador logístico. A unidade efetivamente usada não é rastreada neste recorte. Validar com operações se os parceiros compartilham unidades ou exigem saldo segregado.

## Financeiro

**RN014 — Alocação e eventos.** Cada pagamento associa uma forma do mesmo cliente do pedido a um valor positivo. Comparar os dois titulares antes de gravar. A soma das alocações não canceladas não pode superar o total na cobrança. Para confirmar, exigir capturas líquidas iguais ao total. Uma compra gratuita dispensa cobrança.

Uma alocação começa PENDENTE. Tentativas recusadas preservam o estado e permitem nova tentativa. Aceitar uma captura aprovada pelo valor completo da alocação, passando a PAGO. Cancelar alocação pendente sem captura gera CANCELADO. Estornos aprovados acumulados devem respeitar o capturado e levam a PARCIAL_ESTORNADO ou ESTORNADO. Cada evento é imutável. Reprocessar a mesma referência externa não gera novo movimento. Serializar a atualização pelo pedido e pagamento, conciliar o estado com eventos aprovados e tratar falhas externas por reconciliação. Uma recusa não cancela a compra.

## Logística

**RN004 — Rastreio.** Criar remessa em PREPARANDO com código único da plataforma, inclusive na entrega própria. Transportadora é opcional. Registrar previsão e exigir despacho apenas ao passar a ENVIADA. ENTREGUE exige despacho e recebimento. PREPARANDO e CANCELADA não têm datas efetivas. Compra ≤ envio ≤ recebimento e previsão ≥ compra. Um atraso pode ultrapassar a previsão.

**RN011 — Cancelamento e devolução.** Permitir cancelar um pedido aberto ou confirmado somente antes do primeiro despacho. Bloquear pedido e remessas também na expedição para evitar corrida. Cancelar remessas em preparação, impedir novos envios, cancelar alocações pendentes e solicitar estorno das capturas. Só marcar estorno após confirmação financeira. Guardar o prazo vigente na compra, sem impor um número de dias externo ao enunciado.

**RN015 — Remessas.** Um pedido pode não ter entrega criada ou gerar várias. Expedir apenas pedido confirmado. Cada remessa mantém seu próprio estado. O frete total permanece no cabeçalho. Sem distribuição de itens por pacote, a conferência física de completude cabe à logística.

**RN017 — Hipótese de prazo.** Aplicar a cada entrega recebida a data civil local de recebimento acrescida dos dias corridos contratados, com limite inclusivo. Validar marco inicial, fuso e tratamento de entregas parciais com o responsável pelo negócio.

## Governança proposta

Cadastro responde pela qualidade documental, comercial por preço e cota, operações por estoque e expedição, financeiro por conciliação. Limitar leitura por finalidade, mascarar documentos e destinos nas telas de suporte, proteger armazenamento e trânsito, registrar acessos sem conteúdo sensível e definir retenção e descarte com os responsáveis antes da produção. Excluir documentos, tokens e endereços completos dos conjuntos de BI. Não foram implantados controles de infraestrutura.
