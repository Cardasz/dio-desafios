# Relatório final de auditoria

## Objetivo e resultado

Refinar o cenário de venda online da DIO com contas exclusivas, carteira reutilizável e entrega rastreável. Os três itens da seção 5.4 estão atendidos no projeto conceitual. A [matriz de rastreabilidade](../docs/07-rastreabilidade.md) vincula a fonte às regras e aos casos de aceite. As hipóteses permanecem abertas à validação do negócio.

## Inventário

- `.gitignore`
- `README.md`
- `docs/01-escopo-e-requisitos.md`
- `docs/02-regras-de-negocio.md`
- `docs/03-dicionario-de-dados.md`
- `docs/04-matriz-de-relacionamentos.md`
- `docs/05-normalizacao.md`
- `docs/06-decisoes-arquiteturais.md`
- `docs/07-rastreabilidade.md`
- `docs/08-evolucao-analitica.md`
- `docs/09-referencias.md`
- `models/conceptual/ecommerce-conceitual.drawio`
- `models/conceptual/ecommerce-conceitual.pdf`
- `models/conceptual/ecommerce-conceitual.png`
- `models/logical/ecommerce-logico.dbml`
- `models/logical/ecommerce-logico.mmd`
- `validation/cenarios-de-teste.md`
- `validation/checklist-validacao.md`
- `validation/relatorio-final.md`
- `validation/verificar.py`

## Estrutura e vínculos

O EER tem 16 entidades e 16 vínculos, dos quais 14 são associações binárias e dois são ramos de uma única especialização. O modelo lógico contém 16 tabelas e 72 colunas.

- Cliente especializa-se em Pessoa física ou Pessoa jurídica, cadastra Forma de pagamento e realiza Pedido.
- Pedido contém Item de pedido, gera Entrega e recebe Pagamento. Forma de pagamento viabiliza Pagamento, que registra Transação.
- Vendedor publica Oferta, Produto compõe Oferta e Oferta origina Item de pedido.
- Estoque mantém Saldo e Produto possui Saldo. Produto integra Fornecimento e Fornecedor firma Fornecimento.

As [decisões](../docs/06-decisoes-arquiteturais.md) detalham a identidade estável da oferta, a linha fraca, a separação entre saldo e cota e os valores contratados em decimal.

## Parecer por requisito

Atendido significa representado e revisado no escopo da modelagem. Parcialmente atendido identifica uma hipótese modelada ainda sem homologação. Os códigos C indicam cenários, sem execução em banco.

| Regra | Exigência | Situação | Evidência | Casos |
|---|---|---|---|---|
| RN001 | Cada conta é exatamente PF ou PJ | Atendido | XOR total no EER e documento único por subtipo | C01, C02, C03, C04, C05 |
| RN002 | Cadastrar várias formas por cliente | Atendido | FK de forma sem unicidade de titular | C06 |
| RN003 | Excluir códigos de segurança | Atendido | Carteira sem coluna de código e regra de rejeição | C07 |
| RN004 | Manter situação e rastreio | Atendido | Código único e status obrigatórios em entrega | C19, C20, C24 |
| RN005 | Vincular compras ao titular | Atendido | FK obrigatória de pedido para cliente | C09 |
| RN006 | Registrar produtos e quantidades compradas | Atendido | Quantidade na linha e vínculo imutável com oferta | C10 |
| RN007 | Controlar quantidade por localização | Atendido | PK composta de saldo com quantidade | C11 |
| RN008 | Relacionar fornecedores e catálogo | Atendido | PK composta de fornecimento | C12 |
| RN009 | Preservar parceiros e quantidade à venda | Atendido | Par único na oferta e cota por anunciante | C13 |
| RN010 | Fixar frete e destino na compra | Atendido | Destino e frete persistidos no pedido | C14 |
| RN011 | Cancelar antes do envio e guardar prazo para devolução | Atendido | Prazo em dias e condição de despacho em RN011 | C15, C22 |
| RN012 | Exigir item e congelar preço unitário | Atendido | Mínimo 1..N no EER e preço unitário gravado | C16, C17 |
| RN013 | Usar referência tokenizada de cartão, excluir número integral | Atendido | Token e validade condicionais, sem número completo | C08 |
| RN014 | Separar parcela alocada e eventos financeiros | Atendido | Alocação separada dos eventos de captura e estorno | C18, C23, C25, C26 |
| RN015 | Admitir remessas independentes | Atendido | FK de entrega sem unicidade do pedido | C19 |
| RN016 | Compartilhar saldo físico entre ofertas | Parcialmente atendido | Cota e saldo modelados, falta confirmar compartilhamento | C21 |
| RN017 | Contar prazo por remessa recebida | Parcialmente atendido | Datas e dias disponíveis, falta confirmar marco inicial | C22 |

## Problemas e correções

1. A narrativa excluía terceiros e o exercício prático os incluía. A oferta conserva o vendedor e a quantidade anunciada. O fornecimento permanece independente.
2. O frete textual do exemplo foi substituído por decimal exato. A compra preserva preço, destino e frete mesmo após alterações de cadastro.
3. Dois vínculos individuais 1:1 permitiriam cadastros inválidos. O EER explicita a cobertura total e disjunta, com protocolo de escrita descrito em RN001.
4. Na primeira renderização, rótulos encobriam parte da diagonal entre Produto e Oferta. Os textos foram reposicionados, as exportações regeneradas e a região conferida ampliada.
5. O verificador inicialmente tratava uma linha vazia no Mermaid como coluna. A leitura passou a ignorar linhas em branco e a conferência foi repetida.

## Evidências e alcance

A auditoria cruzou os 16 pares de origem e destino do XML com DBML, Mermaid e matriz. A inspeção das chaves compostas confirmou os pares de saldo e fornecimento, a sequência local de item e a unicidade comercial da oferta. A revisão de dependências está em [05](../docs/05-normalizacao.md). A imagem PNG RGB de 3640 × 2600 foi aberta com System.Drawing. O PDF de uma página foi aberto e renderizado por Windows.Data.Pdf. A edição XML foi lida e desenhada por um renderizador local para este conjunto de formas.

Resultado reproduzível de [verificar.py](verificar.py) — 20 arquivos, 38 links internos, 16 entidades, 16 vínculos, 72 colunas. Verificação estática concluída.

Os [26 cenários](cenarios-de-teste.md) foram revisados conceitualmente. Não houve testes SQL, simulação de pagamentos externos ou homologação por usuários. Verificações de nomes de colunas não demonstram a segurança de uma aplicação futura. A revisão dos modelos editáveis foi estrutural, sem importação nos editores nativos. O [checklist](checklist-validacao.md) separa os níveis de verificação.

## Limitações e continuidade

Implementação física e publicação remota recebem a classificação **Não aplicável** nesta entrega local. Nenhum requisito obrigatório foi classificado como **Não atendido**. Validar a propriedade dos saldos, o prazo e o marco da devolução. Em uma próxima etapa, registrar origem de baixa, eventos de transporte e itens de cada remessa, testar concorrência e revisar retenção de dados. A [evolução analítica](../docs/08-evolucao-analitica.md) depende de fontes adicionais para faturamento e histórico de cancelamentos.

O projeto está apto à apresentação conceitual. O funcionamento em produção depende da implementação das regras e de testes de integração.
