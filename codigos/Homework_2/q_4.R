# ==============================================================================
# HOMEWORK 2 QUESTÃO 4
# Matrícula de referência (M): 578412
# ==============================================================================

library(ggplot2)

# Parâmetros das Questões 1 e 3
M <- 578412
n_lote <- 50
p_req <- 0.05 + (M %% 100) / 200   # 0.11
mu_X <- n_lote * p_req              # 5.5
sd_X <- sqrt(n_lote * p_req * (1 - p_req)) # 2.212465

mu_T <- 62
sd_T <- 3.5

# ITEM 1: GERAÇÃO DE n = 100 OBSERVAÇÕES EMPARELHADAS DE X E T

set.seed(578412)
n_pares <- 100

# Geração de X ~ Binomial(50, 0.11) conforme Questão 1
X_obs <- rbinom(n = n_pares, size = n_lote, prob = p_req)

# Para emparelhar T com X mantendo T ~ N(62, 3.5^2) (Questão 3) e introduzindo
# associação linear positiva entre carga de processamento (X) e temperatura (T):
# Definimos um coeficiente estrutural rho_alvo = 0.70 e geramos o ruído normal
# via Box-Muller (Questão 3) com desvio padrão ajustado para preservar Var(T) = 3.5^2.
rho_alvo <- 0.70
beta_1_teorico <- rho_alvo * (sd_T / sd_X)
sd_erro <- sd_T * sqrt(1 - rho_alvo^2)

# Geração do ruído normal N(0, sd_erro^2) via transformação de Box-Muller
U1 <- runif(n_pares / 2)
U2 <- runif(n_pares / 2)
Z_erro <- c(sqrt(-2 * log(U1)) * cos(2 * pi * U2),
            sqrt(-2 * log(U1)) * sin(2 * pi * U2))
erro <- sd_erro * Z_erro

T_obs <- mu_T + beta_1_teorico * (X_obs - mu_X) + erro

dados_q4 <- data.frame(X = X_obs, T_cpu = T_obs)

# ITEM 2: GRÁFICO DE DISPERSÃO E CORRELAÇÃO LINEAR DE PEARSON

cor_pearson <- cor(dados_q4$X, dados_q4$T_cpu, method = "pearson")
teste_cor   <- cor.test(dados_q4$X, dados_q4$T_cpu)

cat("--- QUESTÃO 4: ANÁLISE DE CORRELAÇÃO ---\n")
cat("Coeficiente de Correlação de Pearson (r):", round(cor_pearson, 4), "\n")
cat("p-valor do teste de correlação:          ", format.pval(teste_cor$p.value), "\n\n")

# ITEM 3: AJUSTE DE REGRESSÃO LINEAR SIMPLES (OLS) E GRÁFICO DA RETA

modelo_ols <- lm(T_cpu ~ X, data = dados_q4)
resumo_ols <- summary(modelo_ols)

beta_0 <- coef(modelo_ols)[1]
beta_1 <- coef(modelo_ols)[2]

cat("--- REGRESSÃO LINEAR SIMPLES (OLS) ---\n")
cat(sprintf("Equação ajustada: T_hat = %.4f + %.4f * X\n", beta_0, beta_1))
print(resumo_ols$coefficients)
cat("\n")

# Gráfico de dispersão com a reta de regressão OLS e intervalo de confiança
grafico_regressao <- ggplot(dados_q4, aes(x = X, y = T_cpu)) +
  geom_point(color = "steelblue", size = 2.2, alpha = 0.8) +
  geom_smooth(method = "lm", se = TRUE, color = "darkred", fill = "pink", alpha = 0.25) +
  labs(
    title = "Regressão Linear Simples: Temperatura da CPU (T) vs. Requisições Adicionais (X)",
    subtitle = sprintf("n = 100 | r = %.3f | R² = %.3f | T_hat = %.2f + %.2fX",
                       cor_pearson, resumo_ols$r.squared, beta_0, beta_1),
    x = "Requisições com processamento adicional (X)",
    y = "Temperatura da CPU (°C)"
  ) +
  theme_minimal()

print(grafico_regressao)

# ITEM 4: QUALIDADE DO AJUSTAMENTO (R² E ANÁLISE DE RESÍDUOS)

dados_q4$Ajustado <- fitted(modelo_ols)
dados_q4$Residuo  <- residuals(modelo_ols)

cat("--- QUALIDADE DO AJUSTAMENTO E RESÍDUOS ---\n")
cat("Coeficiente de Determinação (R²):         ", round(resumo_ols$r.squared, 4), "\n")
cat("R² Ajustado:                              ", round(resumo_ols$adj.r.squared, 4), "\n")
cat("Erro Padrão Residual (RSE):               ", round(resumo_ols$sigma, 4), "°C\n")
cat("Resumo dos Resíduos (Min, Q1, Med, Q3, Max):\n")
print(summary(dados_q4$Residuo))

# Gráfico diagnóstico de Resíduos vs. Valores Ajustados
grafico_residuos <- ggplot(dados_q4, aes(x = Ajustado, y = Residuo)) +
  geom_point(color = "darkblue", size = 2, alpha = 0.8) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "darkred", linewidth = 0.8) +
  labs(
    title = "Análise de Resíduos: Resíduos vs. Valores Ajustados",
    subtitle = "Verificação de linearidade e homocedasticidade",
    x = "Temperatura Ajustada pelo Modelo (°C)",
    y = "Resíduos (°C)"
  ) +
  theme_minimal()

print(grafico_residuos)
