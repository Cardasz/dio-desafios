# Checklist de validação

## Verificações estáticas

Execute `python -B validation/verificar.py` na raiz com Python 3.12. O script lê o formato específico desta entrega. Se o layout ou a codificação das imagens mudar, revise as verificações correspondentes.

- [x] XML bem formado, identificadores de células únicos e grafo conectado.
- [x] Correspondência das entidades, das referências e dos intervalos da matriz com o modelo lógico.
- [x] Consistência de nomes, tipos, marcadores de chave, domínios e nulabilidade no dicionário.
- [x] Ausência de colunas dedicadas a códigos de segurança ou número completo de cartão.
- [x] Cobertura das 17 regras e numeração dos 26 cenários.
- [x] Destinos dos links relativos presentes e arquivos não vazios.
- [x] Integridade dos blocos do PNG e presença da imagem no PDF.

## Revisão conceitual e visual

- [x] Relacionar os três itens da seção 5.4 a RN001–RN004.
- [x] Preservar os seis participantes originais e as quatro relações N:N.
- [x] Distinguir exclusividade, cobertura, unicidade e participação obrigatória.
- [x] Revisar chaves alternativas, DFs e junções sem perda em [normalização](../docs/05-normalizacao.md).
- [x] Separar carteira, pagamento e movimento financeiro. Revisar titularidade e dados vedados.
- [x] Revisar compra histórica, frete, cancelamento, rastreio, cota e saldo.
- [x] Abrir PNG e PDF e conferir visualmente a legibilidade e a posição dos conectores.

## Fora desta execução

- [ ] Abrir o XML no diagrams.net e importar os modelos nos editores nativos de DBML e Mermaid.
- [ ] Homologar as hipóteses de estoque e prazo de devolução.
- [ ] Testar em SGBD as regras, os bloqueios concorrentes, as permissões e a integração com o provedor.
