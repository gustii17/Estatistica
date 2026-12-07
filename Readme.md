# Estatística para Engenharia — TI0111 (UFC 2026.2)

Repositório dos trabalhos práticos, scripts em R e relatórios técnicos desenvolvidos para a disciplina **TI0111 — Estatística para Engenharia** do Departamento de Engenharia de Teleinformática da **Universidade Federal do Ceará (UFC)** (Semestre 2026.2).

---

## ⭐ Em Destaque: Homework 2 — Variáveis Aleatórias, Estimação de Parâmetros e Regressão Linear

O **Homework 2** concentra a modelagem probabilística (discreta e contínua), inferência paramétrica e análise bivariada aplicadas ao monitoramento operacional de um servidor web, utilizando simulação estocástica reproduzível em R (`set.seed(578412)`, derivada da matrícula de referência `M = 578412`).

* 📄 **Relatório completo (35 páginas, padrão ABNT):** [`Docs_Hw_2/hw2-report.pdf`](Docs_Hw_2/hw2-report.pdf)
* 📋 **Enunciado oficial:** [`Docs_Hw_2/TI0111_HW2_assignment.pdf`](Docs_Hw_2/TI0111_HW2_assignment.pdf)
* 💻 **Código-fonte em R:** [`codigos/Homework_2/`](codigos/Homework_2/)

### Resumo das Questões e Scripts (HW2)

| Questão | Tema e Modelagem | Principais Resultados | Script |
| :--- | :--- | :--- | :--- |
| **Q1** | Modelagem discreta de requisições (`X ~ Binomial(50; 0,11)`), PMF/CDF, momentos e Máxima Verossimilhança (MLE) | `E[X] = 5,5`, `DP(X) ≈ 2,2125`, `p̂_MLE = 0,12` (`n = 50` ensaios Bernoulli) | [`q_1.R`](codigos/Homework_2/q_1.R) |
| **Q2** | Alertas críticos diários (`N = 5.500.000`), comparação Binomial exata vs. aproximação de Poisson e simulação de 10.000 dias | Aproximação `Poisson(λ = 2,2125)` aderente à distribuição Binomial exata | [`Q_2.R`](codigos/Homework_2/Q_2.R) |
| **Q3** | Simulação da temperatura da CPU `T ~ N(62; 3,5²)` (`n_T = 550`) via Transformação de Box-Muller vs. `rnorm()` | Temperatura crítica `T_crit = 62,2900 °C` e histogramas sobrepostos à PDF | [`q3.R`](codigos/Homework_2/q3.R) |
| **Q4** | Amostra emparelhada (`n = 100`, correlação alvo `ρ = 0,70`), correlação de Pearson, Regressão Linear Simples (OLS) e análise de resíduos | `r = 0,6307`, `T̂ = 56,6650 + 0,9700X`, `R² = 0,3978`, `RSE = 2,7173 °C` e diagnóstico homocedástico | [`q_4.R`](codigos/Homework_2/q_4.R) |

> Todos os códigos-fonte completos da entrega estão integrados automaticamente ao Apêndice A de [`hw2-report.tex`](Docs_Hw_2/hw2-report.tex) via `minted`, com referências bibliográficas alinhadas ao material da disciplina em [`refs.bib`](Docs_Hw_2/refs.bib).

---

## 📊 Homework 1 — Estatística Descritiva (Bike Sharing Dataset)

Análise exploratória e descritiva do comportamento de usuários do sistema de compartilhamento de bicicletas a partir da base [`HW1_bike_sharing.csv`](codigos/Homework_1/HW1_bike_sharing.csv), contemplando métricas de tendência central, dispersão, séries temporais e visualização gráfica.

* 📄 **Relatório final:** [`Docs_Hw_1/hw1-report.pdf`](Docs_Hw_1/hw1-report.pdf)
* 📋 **Enunciado oficial:** [`Docs_Hw_1/TI0111_HW1_assignment.pdf`](Docs_Hw_1/TI0111_HW1_assignment.pdf)
* 💻 **Scripts em R:** [`main.R`](codigos/Homework_1/main.R), [`question3.R`](codigos/Homework_1/question3.R) e [`question4.R`](codigos/Homework_1/question4.R)

---

## 📚 Exemplos e Materiais Auxiliares

A pasta [`codigos/exemplos/`](codigos/exemplos/) reúne scripts de apoio e práticas introdutórias das aulas da disciplina (`TI0111_L02_intro_R/`, `L04_wrap_descriptive_stats/` e exercícios em `R/`).

---

## 📂 Estrutura do Repositório

```text
Estatistica/
├── Docs_Hw_2/                      # Relatório do Homework 2 (destaque atual)
│   ├── assets/                     # Gráficos vetoriais (.pdf) e brasão UFC
│   ├── frontpage.tex               # Capa padronizada do HW2
│   ├── hw2-report.tex              # Código-fonte LaTeX do relatório HW2
│   ├── hw2-report.pdf              # Relatório compilado (35 páginas)
│   ├── refs.bib                    # Referências ABNT (livros, enunciado e slides L10–L23)
│   └── TI0111_HW2_assignment.pdf   # Enunciado do Homework 2
├── codigos/
│   ├── Homework_2/                 # Scripts em R das questões do HW2
│   │   ├── q_1.R
│   │   ├── Q_2.R
│   │   ├── q3.R
│   │   └── q_4.R
│   ├── Homework_1/                 # Scripts e datasets do HW1 (Bike Sharing)
│   │   ├── HW1_bike_sharing.csv
│   │   ├── data_group.csv
│   │   ├── data_group.RData
│   │   ├── main.R
│   │   ├── question3.R
│   │   └── question4.R
│   └── exemplos/                   # Códigos de exemplo das aulas
├── Docs_Hw_1/                      # Fonte LaTeX, gráficos e PDF do Homework 1
│   ├── assets/
│   ├── frontpage.tex
│   ├── hw1-report.tex
│   ├── hw1-report.pdf
│   ├── refs.bib
│   └── TI0111_HW1_assignment.pdf
└── Readme.md
```

---

## 👥 Equipe

* **Davi Sousa Trevia Magalhães** (`554934`)
* **Giovanni Gabriel Remedy Milan** (`578412`)
* **Gustavo Oliveira Seabra** (`567464`)

---

## 🛠️ Tecnologias, Dependências e Compilação

O fluxo de desenvolvimento combina **R** para modelagem/gráficos e **LaTeX** para geração dos relatórios técnicos no **Visual Studio Code**:

### 1. Linguagem R
* **Homework 2:** utiliza R base (`stats`, `graphics`) nos cálculos e gráficos da Q2/Q3, e `ggplot2` nas visualizações da Q1 e Q4 (`q_1.R`, `Q_2.R` e `q_4.R` carregam `ggplot2`).
* **Homework 1:** utiliza `rstudioapi` e `fpp3`.
* **Extensão VS Code:** [R (REditorSupport)](https://marketplace.visualstudio.com/items?itemName=REditorSupport.r).

### 2. LaTeX e Compilação dos Relatórios
* **Pacotes principais:** `abntex2cite` (citações ABNT), `cleveref`, `minted` (Pygments para exibição direta dos arquivos `.R`), `booktabs`, `amsmath`, `geometry`.
* **Extensão VS Code:** [LaTeX Workshop (James Yu)](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop).
* **Compilação do Homework 2** (requer `-shell-escape` para o `minted` e passagem do `bibtex` para o `refs.bib`):

```bash
cd Docs_Hw_2
pdflatex -shell-escape hw2-report.tex
bibtex hw2-report
pdflatex -shell-escape hw2-report.tex
pdflatex -shell-escape hw2-report.tex
```
