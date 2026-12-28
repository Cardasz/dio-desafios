# Escopo e requisitos

Na compra online, a plataforma precisa saber quem comprou, qual vendedor ofereceu cada produto, quanto foi cobrado e como localizar a entrega. O recorte começa na conta e termina no acompanhamento da remessa, incluindo condições para cancelamento e devolução.

## Leitura e plano

A apostila descreve em 5.1 uma plataforma inicialmente sem terceiros. A construção de 5.2–5.3 distingue quem fornece de quem vende. Prevalece a prática, pois dois parceiros podem anunciar o mesmo produto com quantidades diferentes. O modelo original contém Cliente, Pedido, Produto, Fornecedor, Estoque e Terceiro. Cliente solicita pedidos em 1:N. Conteúdo do pedido, armazenamento, fornecimento e venda são quatro N:N.

A seção 5.4 deixa a localização dos dados financeiros e logísticos a critério do projetista. A seção 8 alerta para a ausência das imagens originais e de tipos completos. Os mínimos de participação, a origem do saldo, a unidade de prazo e a política de unicidade documental precisam de decisões locais.

O plano parte da matriz abaixo, valida identidade e cardinalidade no EER, mapeia as associações e dependências, compara os modelos com o dicionário e revisa os cenários e as exportações. A entrega é de projeto OLTP. Ficam fora execução SQL, integração com adquirentes, emissão fiscal, operação de devoluções e publicação.

## Matriz inicial e critérios de aceite

| ID | Classificação | Origem | Requisito | Aceite |
|---|---|---|---|---|
| RN001 | Obrigatório da DIO | 5.4 | Cada conta é exatamente PF ou PJ | Aceitar cada subtipo isolado, rejeitar ambos ou nenhum |
| RN002 | Obrigatório da DIO | 5.4 | Cadastrar várias formas por cliente | Dois cartões distintos podem coexistir |
| RN003 | Obrigatório da DIO | 5.4 | Excluir códigos de segurança | Rejeitar entrada com código de verificação |
| RN004 | Obrigatório da DIO | 5.4 | Manter situação e rastreio | Consultar código e estado por remessa |
| RN005 | Herdado do modelo original | 5.1–5.3 | Vincular compras ao titular | Repetir cliente em pedidos distintos, impedir pedido órfão |
| RN006 | Herdado do modelo original | 5.3 | Registrar produtos e quantidades compradas | Recuperar dois produtos no mesmo pedido |
| RN007 | Herdado do modelo original | 5.3 | Controlar quantidade por localização | Manter saldos distintos do mesmo produto |
| RN008 | Herdado do modelo original | 5.3 | Relacionar fornecedores e catálogo | Aceitar vários fornecedores por produto e vice-versa |
| RN009 | Herdado do modelo original | 5.1–5.3 | Preservar parceiros e quantidade à venda | Permitir dois vendedores para um produto |
| RN010 | Herdado do modelo original | 5.1–5.2 | Fixar frete e destino na compra | Editar cadastro sem alterar o destino nem o frete contratado |
| RN011 | Herdado do modelo original | 5.1 | Cancelar antes do envio e guardar prazo para devolução | Recusar cancelamento após despacho e consultar prazo |
| RN012 | Decisão arquitetural | Briefing §10 | Exigir item e congelar preço unitário | Impedir pedido vazio e preservar preço após reajuste |
| RN013 | Decisão arquitetural | Briefing §7 | Usar referência tokenizada de cartão, excluir número integral | Recusar cartão sem token ou com número integral |
| RN014 | Melhoria complementar | Briefing §7 | Separar parcela alocada e eventos financeiros | Distinguir recusas, capturas e estornos |
| RN015 | Melhoria complementar | Briefing §8 | Admitir remessas independentes | Duas remessas podem ter datas e códigos diferentes |
| RN016 | Hipótese que necessita de validação | Lacuna §5.3 | Compartilhar saldo físico entre ofertas | Limitar a venda pelo saldo físico e pela cota comercial |
| RN017 | Hipótese que necessita de validação | Lacuna §5.1 | Contar prazo por remessa recebida | Calcular limite a partir do recebimento de cada remessa |
