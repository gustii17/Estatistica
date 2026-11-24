# ==============================================================================
# HOMEWORK 2 - QUESTÃO 1
# Matrícula de referência (M): 578412
# ==============================================================================

library(ggplot2)

# ITEM 1: PARÂMETROS DO MODELO E FUNÇÃO DE MASSA DE PROBABILIDADE (PMF)

M <- 578412
n <- 50

# Cálculo da probabilidade p conforme a Equação (1)
p <- 0.05 + (M %% 100) / 200

# Definição do suporte de X: S_X = {0, 1, ..., 50}
suporte_X <- 0:n

# Cálculo da PMF e da CDF para todo o suporte
pmf_X <- dbinom(x = suporte_X, size = n, prob = p)
cdf_X <- pbinom(q = suporte_X, size = n, prob = p)

cat("--- ITEM 1: PARÂMETROS E VERIFICAÇÃO DA PMF ---\n")
cat("Matrícula (M):", M, "\n")
cat("Tamanho do lote (n):", n, "\n")
cat("Probabilidade teórica (p):", p, "\n")
cat("Soma total da PMF (deve ser 1):", sum(pmf_X), "\n\n")

# Tabela resumo das primeiras probabilidades (k = 0 a 10)
tabela_dist <- data.frame(
  k = suporte_X,
  PMF = pmf_X,
  CDF = cdf_X
)
print(head(tabela_dist, 11), row.names = FALSE)
cat("\n")

# ITEM 2: GRÁFICOS DA PMF E DA CDF

# Gráfico da Função de Massa de Probabilidade (PMF)
grafico_pmf <- ggplot(tabela_dist, aes(x = k, y = PMF)) +
  geom_segment(aes(x = k, xend = k, y = 0, yend = PMF), color = "steelblue", linewidth = 0.7) +
  geom_point(color = "darkblue", size = 1.8) +
  labs(
    title = "Função de Massa de Probabilidade (PMF)",
    subtitle = paste0("Distribuição Binomial(n = ", n, ", p = ", p, ")"),
    x = "Número de requisições com processamento adicional (k)",
    y = "Probabilidade P(X = k)"
  ) +
  theme_minimal()

# Gráfico da Função de Distribuição Acumulada (CDF)
grafico_cdf <- ggplot(tabela_dist, aes(x = k, y = CDF)) +
  geom_step(color = "darkred", linewidth = 0.9) +
  geom_point(color = "darkred", size = 1.5) +
  labs(
    title = "Função de Distribuição Acumulada (CDF)",
    subtitle = paste0("Distribuição Binomial(n = ", n, ", p = ", p, ")"),
    x = "Número de requisições com processamento adicional (x)",
    y = "Probabilidade Acumulada P(X <= x)"
  ) +
  theme_minimal()

# Exibição dos gráficos
print(grafico_pmf)
print(grafico_cdf)

# ITEM 3: VALOR ESPERADO, VARIÂNCIA E DESVIO PADRÃO

esperanca_X <- n * p
variancia_X <- n * p * (1 - p)
desvio_padrao_X <- sqrt(variancia_X)

cat("--- ITEM 3: MEDIDAS DE POSIÇÃO E DISPERSÃO ---\n")
cat("Valor Esperado E[X]:", esperanca_X, "\n")
cat("Variância Var(X):", variancia_X, "\n")
cat("Desvio Padrão SD(X):", round(desvio_padrao_X, 6), "\n\n")

# ITEM 4: CÁLCULO DE PROBABILIDADES ESPECÍFICAS

# (a) P(X >= 20) = 1 - P(X <= 19)
prob_a <- pbinom(q = 19, size = n, prob = p, lower.tail = FALSE)

# (b) P(30 < X < 43) = P(31 <= X <= 42)
prob_b <- sum(dbinom(x = 31:42, size = n, prob = p))

# (c) P(X = 31)
prob_c <- dbinom(x = 31, size = n, prob = p)

cat("--- ITEM 4: PROBABILIDADES CALCULADAS ---\n")
cat(sprintf("(a) P(X >= 20)     = %.6e\n", prob_a))
cat(sprintf("(b) P(30 < X < 43) = %.6e\n", prob_b))
cat(sprintf("(c) P(X = 31)      = %.6e\n\n", prob_c))

# ITEM 5: SIMULAÇÃO DE BERNOULLI E ESTIMAÇÃO DE MÁXIMA VEROSSIMILHANÇA (MLE)

# Fixação da semente para reprodutibilidade dos resultados
set.seed(578412)

# Geração de n = 50 observações i.i.d. de Bernoulli(p = 0.11)
amostra_bernoulli <- rbinom(n = n, size = 1, prob = p)

# Cálculo do número de sucessos observados (k) e da estimativa MLE (p_hat)
k_observado <- sum(amostra_bernoulli)
p_hat_mle <- mean(amostra_bernoulli)

# Erro absoluto entre a estimativa amostral e o parâmetro teórico
erro_absoluto <- abs(p_hat_mle - p)

cat("--- ITEM 5: ESTIMAÇÃO DE MÁXIMA VEROSSIMILHANÇA (MLE) ---\n")
cat("Amostra gerada (50 observações de Bernoulli):\n")
print(amostra_bernoulli)
cat("\nSucessos observados (k):", k_observado, "\n")
cat("Estimativa MLE (p_hat):", p_hat_mle, "\n")
cat("Parâmetro teórico (p):", p, "\n")
cat("Diferença absoluta |p_hat - p|:", erro_absoluto, "\n")