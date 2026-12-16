# Do alerta à resposta — Investigação com Amazon GuardDuty

![AWS](https://img.shields.io/badge/AWS-GuardDuty-232F3E?style=for-the-badge)
![Trilha](https://img.shields.io/badge/DIO-Ciberseguran%C3%A7a-6E5494?style=for-the-badge)
![Markdown](https://img.shields.io/badge/Formato-Markdown-2EA44F?style=for-the-badge&logo=markdown&logoColor=white)

Desafio criativo da **DIO (Digital Innovation One)** na trilha de **Cibersegurança**. O projeto usa um prompt para orientar a investigação de um alerta de força bruta contra o acesso SSH de um servidor de Business Intelligence (BI).

> **[Abrir o prompt final](PROMPT.md)** · [Consultar os três testes](TESTES.md)

---

## Índice

1. [Objetivo](#objetivo)
2. [Cenário simulado](#cenário-simulado)
3. [Tecnologias e evidências](#tecnologias-e-evidências)
4. [Estrutura do repositório](#estrutura-do-repositório)
5. [Como executar](#como-executar)
6. [Resultados e aprendizados](#resultados-e-aprendizados)
7. [Limitações e próximos passos](#limitações-e-próximos-passos)
8. [Referências](#referências)

---

## Objetivo

Às 02h40, faltam 20 minutos para a próxima carga de dados. A equipe precisa avaliar se consegue reduzir a exposição do servidor sem interromper o processamento e identificar qual evidência justificaria o isolamento da máquina.

## Cenário simulado

| Campo | Valor do exercício |
| :--- | :--- |
| Achado | `UnauthorizedAccess:EC2/SSHBruteForce` |
| Alvo | EC2 com Ubuntu Server em homologação, região sa-east-1 |
| Janela | 15/12/2026, 02h10–02h40 em Brasília, equivalente a 05h10–05h40 UTC |
| Severidade | 2,0 (baixa), valor fictício compatível com o papel de alvo |
| Exposição | TCP 22 liberada para qualquer IPv4 |
| Uso previsto | Administração por chave pública via VPN corporativa |

## Tecnologias e evidências

| Fonte | Pergunta de investigação | O que consultar |
| :--- | :--- | :--- |
| Amazon GuardDuty | Qual recurso foi sinalizado? | Detalhes do achado, papel da instância, origem e janela |
| VPC Flow Logs | O tráfego foi permitido? | `srcaddr`, `dstport`, `action`, `start` e `end` |
| Ubuntu Server | Houve autenticação SSH? | Eventos do `sshd` no journal ou em `/var/log/auth.log`, se disponível |
| AWS CloudTrail | Quem alterou a regra de entrada? | Eventos como `AuthorizeSecurityGroupIngress` e `ModifySecurityGroupRules`, identidade e parâmetros |
| Controle de mudanças | A atividade estava autorizada? | Responsável, origem, alvo e horário aprovados |

---

## Estrutura do repositório

Dentro de `dio-desafios/Cibersegurança/Amazon GuardDuty/` ficam os três arquivos do projeto.

| Arquivo | Finalidade |
| :--- | :--- |
| [README.md](README.md) | Apresentação e instruções |
| [PROMPT.md](PROMPT.md) | Entrega principal do desafio, pronta para copiar |
| [TESTES.md](TESTES.md) | Entradas, respostas de exemplo e critérios de validação |

## Como executar

1. Abra o [prompt final](PROMPT.md) e copie seu conteúdo em uma conversa nova com uma IA de texto.
2. Confira se a resposta distingue o alerta de uma autenticação bem-sucedida.
3. Na mesma conversa, faça a pergunta do segundo teste. Para o terceiro, abra outra conversa e substitua os blocos indicados no [roteiro](TESTES.md).
4. Compare cada resposta com os critérios do roteiro. Registre divergências, ajuste a instrução correspondente e repita o teste.

## Resultados e aprendizados

A primeira decisão depende de duas verificações distintas. A regra pública já justifica revisar a exposição do SSH. Para avaliar comprometimento, é preciso correlacionar autenticações e autorizações. Uma conexão aceita pela rede ainda pode ser recusada pelo serviço SSH.

O refinamento do prompt permite registrar uma decisão provisória mesmo quando faltam dados. Isso evita que uma pergunta sobre a origem resulte em um país inventado ou que uma máquina de laboratório seja descartada da análise sem checagem.

## Limitações e próximos passos

Os casos são simulações textuais. Não houve acesso a uma conta AWS nem coleta de logs reais. Em um laboratório autorizado, o próximo passo é comparar as respostas com registros anonimizados e verificar se a decisão muda diante de uma autenticação confirmada.

## Referências

- [AWS — Tipos de achado do GuardDuty para EC2](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_finding-types-ec2.html)
- [AWS — Níveis de severidade](https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_findings-severity.html)
- [AWS — Campos dos registros de fluxo da VPC](https://docs.aws.amazon.com/vpc/latest/userguide/flow-log-records.html)
- [AWS — Histórico de eventos do CloudTrail](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/view-cloudtrail-events.html)

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
