# Relatório Financeiro com Foco em Experiência do Usuário (UX) — Formação Power BI Analyst (DIO)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![UX Design](https://img.shields.io/badge/UX_Design-7B2CBF?style=for-the-badge&logo=figma&logoColor=white)
![Data Visualization](https://img.shields.io/badge/Data_Visualization-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto — Atualizando Relatório Financeiro com Foco na Experiência do Usuário**, da **Formação Power BI Analyst da DIO (Digital Innovation One)**. O objetivo é reformular um relatório financeiro aplicando fundamentos de **UI/UX Design**, hierarquia visual, navegação interativa e padronização entre páginas para facilitar a tomada de decisões gerenciais.

---

## Índice

1. [Pilares de UX e design aplicados](#pilares-de-ux-e-design-aplicados)
2. [Arquitetura do relatório](#arquitetura-do-relatório)
3. [Navegabilidade e interatividade](#navegabilidade-e-interatividade)
4. [Capturas de tela](#capturas-de-tela)
5. [Tecnologias utilizadas](#tecnologias-utilizadas)
6. [Estrutura do repositório](#estrutura-do-repositório)
7. [Como visualizar](#como-visualizar)
8. [Autor](#autor)

---

## Pilares de UX e design aplicados

A reformulação do relatório foi guiada pelos quatro pilares propostos no desafio, equilibrando boas práticas de visualização com consistência no layout:

- **Posicionamento:** organização dos visuais seguindo o fluxo natural de leitura (em "Z" / topo para base), concentrando KPIs e filtros no cabeçalho e reservando o centro da tela para análises de maior densidade.
- **Contraste:** plano de fundo escuro em degradê roxo combinado com cabeçalho branco sólido, contêineres lilás translúcidos e tipografia de alto contraste para legibilidade imediata.
- **Proporção Áurea:** distribuição equilibrada do espaço útil nas páginas analíticas, destacando visuais protagonistas sem sobrecarregar a tela e mantendo respiro entre elementos.
- **Segmentação dos dados:** filtros de período e dimensões posicionados de forma intuitiva e sincronizados entre páginas, permitindo análises dinâmicas sem perda de contexto.

---

## Arquitetura do relatório

O relatório foi estruturado em **3 páginas integradas** em resolução `1280x720` (16:9):

1. **`Home page` (Capa):** tela de boas-vindas com identidade visual do projeto e botão de ação configurado para direcionar o usuário ao painel analítico.
2. **`Principal` (Visão Executiva):**
   - **Cabeçalho de KPIs:** cartões com os principais indicadores financeiros (`Total de Vendas`, `Lucro`, `Unidades Vendidas`, `Descontos` e `COGS`) e segmentador de data com botão de limpeza de filtros.
   - **Gráfico de Área (*Vendas por Período*):** evolução temporal das vendas com foco na tendência.
   - **Análises segmentadas:** *Vendas x Segmento* (com alternância entre *Bar Chart* e *Pie Chart* via *bookmarks*), *Vendas por Produto* e distribuição geográfica (*Treemap* / *Map Chart*).
3. **`Descrição de Vendas` (Detalhamento):** visão aprofundada dedicada ao detalhamento operacional das vendas, mantendo a barra lateral fixa e os filtros sincronizados.

---

## Navegabilidade e interatividade

Para proporcionar uma experiência próxima à de um aplicativo web, foram implementados recursos dedicados de navegação em todas as páginas:

- **Menus de navegabilidade:** barra lateral fixa replicada nas páginas analíticas para alternância rápida entre as visões e acesso a informações do relatório.
- **Estados de interação dos botões:** estilização personalizada para os estados **Padrão**, **Ao focalizar (Hover)** e **Ao pressionar / Selecionar**, oferecendo feedback visual imediato.
- **Indicadores (*Bookmarks*):** alternância de tipos de gráficos no mesmo espaço visual (*Bar Chart / Pie Chart* e *Treemap / Map Chart*), otimizando a área útil da página.

---

## Capturas de tela

### Página Principal — Visão Executiva
![Página Principal](./imagens/01.png)

### Página de Detalhamento — Descrição de Vendas
![Página Detalhamento](./imagens/02.png)

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Aplicação no projeto |
| :--- | :--- |
| **Microsoft Power BI Desktop** | Visuais nativos e customizados, formatação condicional, sincronização de segmentações e *bookmarks* |
| **UI/UX para Business Intelligence** | Hierarquia visual, contraste, proporção áurea, padronização de layout e microinterações em botões |
| **DAX (Data Analysis Expressions)** | Medidas financeiras de apoio para indicadores de vendas, lucro, metas e margens |

---

## Estrutura do repositório

```text
dio-dashboard-gerencial/
├── imagens/
│   ├── 01.png                                         # Página Principal (Visão Executiva)
│   └── 02.png                                         # Página de Detalhamento de Vendas
├── Dashboard Gerencial para Tomada de Decisões.pbix   # Arquivo do relatório no Power BI Desktop
└── README.md                                          # Documentação do projeto
```

---

## Como visualizar

1. Abra `Dashboard Gerencial para Tomada de Decisões.pbix` no **Microsoft Power BI Desktop**.
2. Utilize `Ctrl + Clique` nos botões do menu lateral e nos alternadores de gráfico para navegar pelas páginas e testar os *bookmarks*.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
