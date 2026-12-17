# Simulando um Ataque de Brute Force de Senhas com Medusa e Kali Linux

![Python](https://img.shields.io/badge/Python-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Cibersegurança](https://img.shields.io/badge/Cibersegurança-Análise%20de%20logs-176B66?style=for-the-badge)
![Serviços](https://img.shields.io/badge/Cenários-FTP%20%7C%20DVWA%20%7C%20SMB-6E5494?style=for-the-badge)

Projeto desenvolvido como **Desafio de Projeto da DIO (Digital Innovation One)** na trilha de **Cibersegurança**. Escolhi a modalidade de estudo documentado com uma prática de análise de dados em Python.

**Cinco falhas de login têm sempre o mesmo significado?** Na amostra de FTP, todas pertencem a uma conta. Na de SMB, cada falha pertence a uma conta diferente. O objetivo é mostrar como essa diferença muda a investigação.

> **Escopo da simulação** — Os 18 registros foram construídos para o exercício. Kali Linux e Medusa fazem parte do conteúdo estudado. A execução deste projeto se limita à leitura de um CSV local, sem máquinas virtuais, conexões de rede ou tentativas de autenticação.

---

## Índice

1. [Conceitos estudados](#conceitos-estudados)
2. [Ambiente e tecnologias](#ambiente-e-tecnologias)
3. [Estrutura do repositório](#estrutura-do-repositório)
4. [Critérios de análise](#critérios-de-análise)
5. [Como executar](#como-executar)
6. [Resultados](#resultados)
7. [Prevenção e resposta](#prevenção-e-resposta)
8. [Aprendizados e limitações](#aprendizados-e-limitações)
9. [Referências](#referências)
10. [Autor](#autor)

---

## Conceitos estudados

| Conceito | Característica | O que os registros permitem observar |
| :--- | :--- | :--- |
| Força bruta pura | Busca exaustiva de combinações | Repetição de falhas, sem revelar o método de escolha das senhas |
| Dicionário | Uso de uma lista de candidatos, chamada *wordlist* | O log de autenticação não identifica qual lista foi usada |
| Método híbrido | Combinação de listas e transformações de palavras (*mangling rules*) | Pode produzir o mesmo padrão de falhas de um dicionário |
| *Password spraying* | Uma ou poucas senhas testadas em várias contas | Muitas contas com poucas falhas por conta |
| *Credential stuffing* | Reutilização de pares de usuário e senha expostos em outros serviços | Falhas e sucessos em várias contas, sem evidência direta da origem das credenciais |

A enumeração de usuários ocorre quando um sistema revela quais contas existem. Uma aplicação que exibe mensagens diferentes para usuário inexistente e senha incorreta pode expor essa informação. A amostra não contém mensagens de erro e, portanto, não permite avaliar essa exposição.

---

## Ambiente e tecnologias

| Componente | Papel no desafio |
| :--- | :--- |
| VirtualBox e Metasploitable 2 | Ambiente vulnerável de referência proposto pela DIO |
| Kali Linux e Medusa | Distribuição e ferramenta de auditoria de autenticação apresentadas na aula |
| FTP, DVWA e SMB | Cenários de transferência de arquivos, formulário web e compartilhamento de recursos |
| Python 3.12 | Processamento local com os módulos nativos `csv`, `collections`, `datetime` e `pathlib` |
| unittest | Verificação das regras com casos reproduzíveis |

---

## Estrutura do repositório

```text
Simulando um Ataque de Brute Force/
├── dados/
│   └── eventos.csv           # Eventos sintéticos de autenticação
├── resultados/
│   └── resumo.csv            # Indicadores por intervalo, serviço e origem
├── src/
│   └── analisar.py           # Agrupamento, contagem e classificação
├── tests/
│   └── test_analise.py       # Testes automatizados
├── .gitignore                # Arquivos ignorados pelo Git
├── README.md                 # Documentação do projeto
└── TESTES.md                 # Casos, resultados esperados e conferência manual
```

---

## Critérios de análise

Cada linha de entrada representa um evento. O campo `instante` usa data e hora em uma mesma referência de tempo. As letras A a D representam origens fictícias e os códigos U01 a U08 representam contas. O arquivo registra apenas o resultado da autenticação, sem senhas.

O script separa os eventos por **serviço, origem e intervalo fixo de cinco minutos**. Dentro de cada grupo, ordena os registros por horário e conta as falhas de cada conta.

| Sinal | Regra didática |
| :--- | :--- |
| Concentrado | Pelo menos cinco falhas em uma mesma conta |
| Distribuído | Pelo menos cinco contas distintas com falhas |
| Sucesso após falhas | Uma conta registra sucesso depois de acumular pelo menos cinco falhas no grupo |
| Sem alerta | Nenhum dos dois padrões de concentração ou distribuição foi atingido |

Os dois padrões podem coexistir. Os limites foram escolhidos para facilitar a conferência manual. Em um ambiente real, a equipe precisaria calibrá-los com o histórico de cada serviço.

---

## Como executar

Abra a pasta deste desafio no VS Code. No terminal, com Python 3.12 disponível, execute os comandos abaixo. Não há dependências externas.

```bash
python src/analisar.py
python -m unittest discover -s tests -v
```

No Windows, também é possível usar `py` no lugar de `python`. O primeiro comando recria `resultados/resumo.csv` e imprime os padrões encontrados. O segundo executa os seis testes descritos em [TESTES.md](TESTES.md).

---

## Resultados

**18 eventos sintéticos** · **16 falhas** · **2 sucessos** · **3 grupos com alerta**

| Horário | Serviço | Origem | Falhas | Contas com falha | Sucessos | Padrão |
| :--- | :--- | :---: | ---: | ---: | ---: | :--- |
| 10h00 | FTP | A | 5 | 1 | 0 | Concentrado |
| 10h10 | DVWA | B | 5 | 1 | 1 | Concentrado, com sucesso posterior |
| 10h20 | SMB | C | 5 | 5 | 0 | Distribuído |
| 10h30 | DVWA | D | 1 | 1 | 1 | Sem alerta |

### Qual evento investigar primeiro?

Eu começaria pelo **DVWA da origem B**. A conta U02 acumulou cinco falhas e registrou sucesso às 10h10min55s. Conferiria se o usuário reconhece a sessão e quais ações ocorreram depois. O mesmo histórico também pode surgir quando alguém finalmente se lembra da senha.

No **FTP**, verificaria se algum cliente está usando uma credencial desatualizada. No **SMB**, investigaria se as cinco contas compartilham uma origem legítima. A distribuição é compatível com *password spraying*, mas os registros não mostram se a senha utilizada foi a mesma.

O **DVWA da origem D** serve como controle. Uma falha seguida de sucesso fica abaixo do limite. Esse caso mostra por que contar apenas sucessos posteriores a qualquer erro geraria um alerta adicional.

---

## Prevenção e resposta

| Cenário | Medida preventiva | Verificação defensiva |
| :--- | :--- | :--- |
| FTP | Desativar serviços sem uso e avaliar a migração para SFTP com chaves | Identificar clientes antigos e acompanhar falhas recorrentes por conta |
| Formulário web | Adotar MFA, limitar tentativas por conta e uniformizar mensagens de erro | Revisar sessões após sequências de falhas e verificar se os erros expõem contas válidas |
| SMB | Restringir o acesso às redes necessárias e revisar permissões dos compartilhamentos | Correlacionar falhas entre contas e verificar acessos posteriores aos recursos |

A migração para um canal criptografado protege o tráfego. Ainda é necessário proteger a autenticação. Ao registrar eventos, evite guardar senhas, tokens ou identificadores de sessão em texto claro.

---

## Aprendizados e limitações

A escolha do indicador muda a conclusão. Uma regra baseada apenas em cinco falhas por conta deixaria o caso SMB passar despercebido. A contagem distinta de contas evidencia esse padrão.

O agrupamento também tem limites. Três falhas às 10h04 e duas às 10h05 caem em intervalos diferentes. Uma evolução seria comparar o resultado atual com uma janela móvel e medir quantos alertas adicionais exigiriam revisão. Outra seria importar o CSV de saída no Power BI para comparar os serviços por período.

---

## Referências

- Isadora Garcia Ferrão. *Criando um Ataque Brute Force de senhas com Medusa e Kali Linux*. Material de aula da DIO, slides 3 a 7.
- [Kali Linux](https://www.kali.org/) e [DVWA](https://github.com/digininja/DVWA)
- [OWASP — Authentication Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html)
- [OWASP — Logging Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html)

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
