# Construindo um Esquema Conceitual para Banco de Dados — Formação SQL Database Specialist (DIO)

![Modelagem de Dados](https://img.shields.io/badge/Modelagem_de_Dados-MER-0078D4?style=for-the-badge)
![Draw.io](https://img.shields.io/badge/Draw.io-XML-F08705?style=for-the-badge&logo=diagramsdotnet&logoColor=white)
![Markdown](https://img.shields.io/badge/Markdown-2C3E50?style=for-the-badge&logo=markdown&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação SQL Database Specialist da DIO (Digital Innovation One)**. O modelo conceitual acompanha as ordens de serviço de uma oficina mecânica, desde a avaliação do veículo até a entrega ao cliente.

---

## Índice

1. [Objetivo e escopo da modelagem][sec1]
2. [Diagrama conceitual][sec2]
3. [Entidades e relacionamentos][sec3]
4. [Regras de negócio e premissas][sec4]
5. [Metodologia e validação][sec5]
6. [Tecnologias utilizadas][sec6]
7. [Estrutura do repositório][sec7]
8. [Como visualizar][sec8]
9. [Referências][sec9]
10. [Autor][sec10]

[sec1]: #objetivo-e-escopo-da-modelagem
[sec2]: #diagrama-conceitual
[sec3]: #entidades-e-relacionamentos
[sec4]: #regras-de-negócio-e-premissas
[sec5]: #metodologia-e-validação
[sec6]: #tecnologias-utilizadas
[sec7]: #estrutura-do-repositório
[sec8]: #como-visualizar
[sec9]: #referências
[sec10]: #autor

---

## Objetivo e escopo da modelagem

Um cliente leva o veículo para conserto ou revisão. A equipe identifica o trabalho necessário, consulta a tabela de mão de obra e inclui as peças no orçamento. O cliente decide se autoriza a execução. A mesma equipe que avaliou o veículo assume os serviços aprovados.

A **ordem de serviço (OS)** reúne essas informações por atendimento. Se o veículo voltar em outra data, a oficina abre uma nova OS e preserva os preços e a decisão do atendimento anterior.

A modelagem trata do processo transacional da oficina. Controle fiscal, financeiro e de estoque ficam fora do [escopo](./docs/requisitos.md).

---

## Diagrama conceitual

![Modelo conceitual da oficina com as relações entre cliente, veículo, ordem de serviço, equipe, mecânico, serviço, referência de mão de obra e peça](./diagrams/modelo-conceitual.png)

[Ampliar PNG](./diagrams/modelo-conceitual.png) · [Abrir arquivo editável](./diagrams/modelo-conceitual.drawio)

O desenho adapta a notação de Chen. Os retângulos agrupam entidades e atributos, os losangos nomeiam os relacionamentos e as elipses mostram atributos desses relacionamentos. O par junto à entidade indica sua participação mínima e máxima. Em **Inclui**, por exemplo, uma OS precisa de um ou mais serviços e um serviço pode ainda não ter sido utilizado.

---

## Entidades e relacionamentos

| Entidades | Papel no atendimento |
| :--- | :--- |
| **Cliente e Veículo** | Cada OS identifica um solicitante e um veículo. Um cliente pode apresentar vários veículos e um veículo pode retornar com outro solicitante. |
| **Equipe e Mecânico** | Uma equipe reúne um ou mais profissionais. Um mecânico pode integrar várias equipes. |
| **Ordem de Serviço** | Registra número, emissão, status, prazos, início da execução, conclusão e entrega. O valor total é derivado. |
| **Serviço e Referência de Mão de Obra** | Cada serviço tem um tipo e consulta uma tarifa vigente. Vários serviços podem compartilhar a mesma tarifa. |
| **Peça** | Identifica o material, a unidade de consumo e o preço atual. Uma inspeção pode dispensar peças. |

Os relacionamentos **OS–Serviço** e **OS–Peça** são muitos-para-muitos. Cada par registra quantidade e preço unitário aplicado. Assim, o mesmo filtro pode aparecer em várias ordens com preços diferentes.

O [dicionário de dados](./docs/dicionario-de-dados.md) descreve os atributos e o [registro de decisões](./docs/decisoes-de-modelagem.md) detalha as oito cardinalidades em ambos os sentidos.

---

## Regras de negócio e premissas

- **Autorização.** O vínculo Solicita identifica quem levou o veículo. Decide registra a resposta desse cliente e o instante da decisão. Uma ordem sem aprovação não pode entrar em execução.
- **Responsabilidade.** Uma única equipe fica vinculada à OS durante a avaliação e a execução.
- **Classificação.** Conserto e revisão são tipos de serviço. Uma única ordem pode combinar os dois.
- **Histórico.** O orçamento usa os preços aplicados na OS. Um reajuste no catálogo não altera o valor das ordens anteriores.

O ciclo proposto passa por avaliação, espera pela autorização, autorização, execução, conclusão e entrega. A oficina pode cancelar antes do início dos trabalhos. Essas transições e a abertura da OS com pelo menos um serviço são premissas documentadas nas [regras de negócio](./docs/regras-de-negocio.md).

### Exemplo de composição do valor

| Item fictício | Quantidade | Valor unitário | Subtotal |
| :--- | ---: | ---: | ---: |
| Serviço A | 1 | R$ 150,00 | R$ 150,00 |
| Serviço B | 1 | R$ 100,00 | R$ 100,00 |
| Peça A | 2 | R$ 80,00 | R$ 160,00 |
| Peça B | 1 | R$ 40,00 | R$ 40,00 |
| **Total da OS** | | | **R$ 450,00** |

---

## Metodologia e validação

O levantamento começou pelos objetos da narrativa. A revisão do primeiro esboço separou o catálogo das ocorrências em cada OS, distinguiu a solicitação da autorização e identificou os atributos derivados.

A [matriz de rastreabilidade](./docs/matriz-de-rastreabilidade.md) relaciona os requisitos às 19 regras e aos elementos do diagrama. O [relatório de validação](./docs/validacao.md) registra os dez cenários solicitados e três verificações adicionais. O trabalho é conceitual, sem implementação física ou testes em SGBD.

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Aplicação no projeto |
| :--- | :--- |
| **Modelo Entidade-Relacionamento** | Identificadores, participação, atributos de vínculos e valores derivados |
| **Draw.io (XML)** | Formato do diagrama editável com formas e conectores |
| **Python** | Construção do XML, conferência estrutural e simulação de regras |
| **PowerShell e System.Drawing** | Renderização local do PNG a partir do XML |
| **Markdown** | Documentação e navegação entre as evidências |

---

## Estrutura do repositório

```text
Construindo um Esquema Conceitual para Banco De dados/
├── diagrams/
│   ├── modelo-conceitual.drawio       # Modelo editável
│   └── modelo-conceitual.png          # Imagem para avaliação
├── docs/
│   ├── decisoes-de-modelagem.md       # Cardinalidades e premissas
│   ├── dicionario-de-dados.md         # Atributos e identificadores
│   ├── matriz-de-rastreabilidade.md    # Requisitos e evidências
│   ├── regras-de-negocio.md           # Restrições e ciclo da OS
│   ├── requisitos.md                  # Narrativa e escopo
│   └── validacao.md                   # Cenários e resultados
└── README.md                          # Apresentação do desafio
```

---

## Como visualizar

1. Abra o PNG na seção de diagramas e amplie a imagem para ler as cardinalidades.
2. Para editar, abra o arquivo `diagrams/modelo-conceitual.drawio` no diagrams.net.
3. Após mudanças no desenho, exporte o PNG novamente e confira a correspondência com os documentos em `docs/`.

---

## Referências

**Fontes consultadas.** Narrativa do desafio da Formação SQL Database Specialist da DIO e transcrição fornecida da aula [Modelando do Zero](https://youtu.be/S8yzx_jhL78).

**Referenciais metodológicos.** As obras abaixo orientam a abordagem e não foram consultadas diretamente nesta execução.

- Peter Chen — *The Entity-Relationship Model — Toward a Unified View of Data*. Entidades, relacionamentos e seus atributos.
- Edgar F. Codd — *A Relational Model of Data for Large Shared Data Banks*. Identidade e separação entre representação dos dados e armazenamento.
- Hector Garcia-Molina, Jeffrey D. Ullman e Jennifer Widom — *Database Systems: The Complete Book*. Dependências, integridade e redução de redundâncias.
- Ralph Kimball e Margy Ross — *The Data Warehouse Toolkit*. Definição da unidade de análise de cada ocorrência.
- William H. Inmon — *Building the Data Warehouse*. Consistência semântica entre cadastro, atendimento e orçamento.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
