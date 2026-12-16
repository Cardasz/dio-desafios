# Validação da análise de autenticação

Na pasta do desafio, execute `python -m unittest discover -s tests -v`. A execução de referência usou Python 3.12.16 e concluiu os seis testes com sucesso.

| Teste | Condição verificada | Resultado esperado |
| :--- | :--- | :--- |
| `test_amostra` | Leitura dos 18 registros | Quatro grupos na ordem FTP, DVWA, SMB e DVWA. Apenas o segundo sinaliza sucesso após cinco falhas |
| `test_ordem` | Sucesso no início ou no fim da sequência, com linhas fora de ordem | Apenas o sucesso posterior ativa o indicador |
| `test_outra_conta` | Sucesso de Y após cinco falhas de X | O sucesso não é associado a X |
| `test_separacao` | Quatro falhas e eventos adicionais em outro intervalo, origem ou serviço | Quatro grupos sem alerta |
| `test_sinais_simultaneos` | Cinco falhas de uma conta e outras quatro contas com uma falha cada | Padrões concentrado e distribuído no mesmo grupo |
| `test_resultado_invalido` | Resultado diferente de falha ou sucesso | Exceção ValueError |

## Conferência independente

1. Abra [eventos.csv](dados/eventos.csv) e filtre a origem C. Há cinco falhas, uma para cada conta de U03 a U07.
2. Filtre a origem A. Há também cinco falhas, todas de U01.
3. Compare B e D. Ambas têm um sucesso, mas apenas U02 acumula cinco falhas antes dele.
4. Execute `python src/analisar.py` e compare [resumo.csv](resultados/resumo.csv) com essas contagens. A soma de falhas e sucessos deve coincidir com as 18 linhas de dados da entrada.

Os testes validam a lógica do analisador. A eficácia dos controles em sistemas reais exigiria uma avaliação separada.
