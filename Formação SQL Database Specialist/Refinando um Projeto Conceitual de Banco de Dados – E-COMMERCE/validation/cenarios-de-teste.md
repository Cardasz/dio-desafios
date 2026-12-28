# Cenários de aceite

Ensaios conceituais revisados por leitura das regras. A coluna final é o resultado esperado em uma implementação futura. Nenhum cenário foi executado em SGBD. Todos os exemplos são fictícios. Nos casos isolados, assumir válidas as demais precondições. Documentos simbólicos representam uma resposta de validação simulada.

| Caso | Regras | Entrada ou ação | Resultado esperado |
|---|---|---|---|
| C01 | RN001 | Somente PF com CPF simbólico validado pelo cenário | Aceitar um ramo e uma conta |
| C02 | RN001 | Somente PJ com CNPJ simbólico validado pelo cenário | Aceitar o ramo empresarial |
| C03 | RN001 | PF e PJ na mesma conta | Rejeitar a soma 2 |
| C04 | RN001 | Conta sem subtipo | Rejeitar a soma 0 |
| C05 | RN001 | Repetir documento canônico em outra conta do mesmo ramo | Rejeitar pela chave alternativa |
| C06 | RN002 | Cadastrar dois cartões tokenizados e uma preferência PIX | Aceitar três formas para um cliente |
| C07 | RN003 | Enviar campo de código de segurança | Recusar antes de persistir ou registrar entrada |
| C08 | RN013 | Criar cartão com número integral ou sem token | Rejeitar em ambos os casos |
| C09 | RN005 | Criar pedido sem cliente ou referenciar conta inexistente | Rejeitar por obrigatoriedade ou FK |
| C10 | RN006 | Comprar dois produtos distintos com linhas 1 e 2 | Aceitar e recuperar os produtos pelas ofertas |
| C11 | RN007 | Manter saldos 3 e 8 do mesmo SKU em unidades distintas | Aceitar os pares e apurar 11 livres |
| C12 | RN008 | Vincular dois fornecedores a dois produtos e repetir um par | Aceitar quatro pares distintos e rejeitar duplicata |
| C13 | RN009 | Anunciar o mesmo SKU com parceiros A e B | Aceitar duas ofertas com cotas próprias |
| C14 | RN010 | Alterar destino cadastral de Alfa para Beta após compra de frete 8,50 | Manter Alfa e 8,50 no pedido |
| C15 | RN011 | Cancelar antes e depois do primeiro despacho | Permitir antes e recusar depois |
| C16 | RN012 | Gravar pedido sem itens ou com quantidade zero | Reverter em ambos os casos |
| C17 | RN012 | Vender duas unidades a 20 e alterar oferta para 25 | Preservar subtotal 40 |
| C18 | RN014 | Alocar 30 e 10 para total 40, recusar e repetir a primeira captura com nova referência, aprovar ambas e estornar 5 da primeira | Obter líquido 35 e primeira parcela parcialmente estornada |
| C19 | RN004, RN015 | Criar remessa ENVIADA com código REM-A e despacho, depois outra com REM-B | Aceitar estados independentes no mesmo pedido |
| C20 | RN004 | Repetir REM-A ou omitir código | Rejeitar ambas as entradas |
| C21 | RN016 | Pedir 4 com cota 3 e saldo físico 11 | Recusar por cota |
| C22 | RN011, RN017 | Receber no dia 10 com prazo de 5 dias no mesmo mês | Aceitar até dia 15 pela hipótese |
| C23 | RN014 | Usar instrumento de outro titular | Recusar ainda que ambas as FKs existam |
| C24 | RN004 | Registrar ENTREGUE sem despacho | Rejeitar cronologia inválida |
| C25 | RN014 | Repetir referência de captura aprovada | Manter apenas um evento financeiro |
| C26 | RN014 | Estornar 31 de uma captura de 30 | Rejeitar o excedente |
