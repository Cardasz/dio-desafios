# Cibersegurança — Desafios de Projeto (DIO)

![AWS](https://img.shields.io/badge/AWS-GuardDuty-232F3E?style=for-the-badge)
![Python](https://img.shields.io/badge/Python-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Cibersegurança](https://img.shields.io/badge/Cibersegurança-Análise_Defensiva-176B66?style=for-the-badge)
![Trilha](https://img.shields.io/badge/DIO-Cibersegurança-6E5494?style=for-the-badge)

Diretório central dos projetos desenvolvidos na trilha de **Cibersegurança** da **DIO (Digital Innovation One)**. Reúne entregas práticas focadas em investigação orientada por evidências, resposta a incidentes em nuvem (AWS) e análise defensiva de logs de autenticação com Python.

> [Voltar ao repositório principal](../README.md)

---

## Índice

1. [Sobre a trilha](#sobre-a-trilha)
2. [Estrutura do diretório](#estrutura-do-diretório)
3. [Projetos concluídos](#projetos-concluídos)
4. [Detalhamento dos projetos](#detalhamento-dos-projetos)
5. [Competências e ferramentas consolidadas](#competências-e-ferramentas-consolidadas)
6. [Autor](#autor)

---

## Sobre a trilha

Os projetos deste diretório priorizam o raciocínio defensivo (*Blue Team*): diferenciar alertas de comprometimento confirmado, correlacionar múltiplas fontes de telemetria e construir regras reprodutíveis para priorização de incidentes sem depender de exploração ativa em ambientes reais.

---

## Estrutura do diretório

```text
Cibersegurança/
├── Amazon GuardDuty/
│   ├── PROMPT.md
│   ├── README.md
│   └── TESTES.md
├── Simulando um Ataque de Brute Force/
│   ├── dados/
│   ├── resultados/
│   ├── src/
│   ├── tests/
│   ├── .gitignore
│   ├── README.md
│   └── TESTES.md
└── README.md
```

---

## Projetos concluídos

| # | Projeto | Principais Tecnologias e Conceitos | Pasta |
| :-: | :--- | :--- | :--- |
| **01** | **Amazon GuardDuty — Do alerta à resposta** | AWS GuardDuty, VPC Flow Logs, CloudTrail, SSH, Prompt Engineering | [Acessar projeto](<./Amazon GuardDuty/README.md>) |
| **02** | **Simulando um Ataque de Brute Force** | Python 3.12, `unittest`, Análise de Logs (FTP, DVWA, SMB), *Password Spraying* | [Acessar projeto](<./Simulando um Ataque de Brute Force/README.md>) |

---

## Detalhamento dos projetos

### Amazon GuardDuty — Do alerta à resposta

Desafio criativo que utiliza um prompt estruturado e um roteiro de três testes para conduzir a investigação de um alerta `UnauthorizedAccess:EC2/SSHBruteForce` em um servidor Ubuntu de Business Intelligence na região `sa-east-1`.

- **Destaques:**
  - Correlação estruturada entre Amazon GuardDuty, VPC Flow Logs, logs do `sshd`, AWS CloudTrail e controle de mudanças.
  - Separação clara entre exposição indevida (TCP 22 aberta), tráfego permitido em rede e autenticação SSH efetivamente bem-sucedida.
  - Decisão operacional balanceando contenção e continuidade antes de uma janela crítica de carga de dados.
- [Acessar documentação completa](<./Amazon GuardDuty/README.md>)

### Simulando um Ataque de Brute Force

Estudo documentado sobre ataques de força bruta com Medusa e Kali Linux acompanhado de uma implementação defensiva em Python puro para análise de logs sintéticos de autenticação em FTP, DVWA e SMB.

- **Destaques:**
  - Agrupamento de eventos por serviço, origem e janelas fixas de 5 minutos, sem dependências externas.
  - Detecção de padrões **Concentrado**, **Distribuído** (*password spraying*) e **Sucesso após falhas**, além de caso controle.
  - Suíte com 6 testes automatizados em `unittest` e recomendações preventivas alinhadas às referências da OWASP.
- [Acessar documentação completa](<./Simulando um Ataque de Brute Force/README.md>)

---

## Competências e ferramentas consolidadas

- **Resposta a Incidentes em Nuvem:** Amazon GuardDuty, VPC Flow Logs, AWS CloudTrail, análise de `sshd` e gestão de mudanças.
- **Análise Defensiva de Autenticação:** classificação de ataques de força bruta, dicionário, híbrido, *password spraying* e *credential stuffing*.
- **Automação e Verificação:** Python 3.12 (biblioteca padrão), `unittest`, roteiros de validação e boas práticas OWASP.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
