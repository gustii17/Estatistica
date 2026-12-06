# ==============================================================================
# HOMEWORK 2 - QUESTÃO 3
# mu = 62º C, sigma = 3.5 ºC, E[X] = 5.5
# ==============================================================================
M <- 578412
n_q1 <- 50
p_q1 <- 0.05 + (M %% 100) / 200 

m <- n_q1 * p_q1
nT <- round(100*m)

mu = 62
sigma = 3.5

set.seed(578412)

# ------------------------------------------------------------------------------
# Item 1 - Distribuição Normal Padrão com Box-Muller e Transformação Linear
# ------------------------------------------------------------------------------

box_muller <- function(n, mean = 0, sd = 1) {
  n_pares <- ceiling(n/2)
  
  U1 <- runif(n_pares)
  U2 <- runif(n_pares)
  
  Z1 <- sqrt(-2 * log(U1)) * cos(2 * pi * U2)
  Z2 <- sqrt(-2 * log(U1)) * sin(2 * pi * U2)
  
  Z <- c(Z1, Z2)[1:n]

  T <- mean + sd * Z
  
  return(T)
}

# ------------------------------------------------------------------------------
# Item 2 - Geração dos dois conjuntos de dados
# ------------------------------------------------------------------------------
# Conjunto 1: Algoritmo de Box-Muller
T_box_muller <- box_muller(nT, mean = mu, sd = sigma)

# Conjunto 2: Gerador nativo do R (rnorm)
T_rnorm <- rnorm(nT, mean = mu, sd = sigma)

cat("\n==================================================================\n")
cat(" ITEM 2: CONFIGURAÇÃO E GERAÇÃO DOS DADOS\n")
cat("==================================================================\n")
cat(sprintf(" Tamanho da Amostra (nT): %d\n", nT))
cat(sprintf(" Média Teórica (mu): %.2f ºC | Desvio Padrão Teórico (sigma): %.2f ºC\n", mu, sigma))

# ------------------------------------------------------------------------------
# Item 3 - T_crit, Estatísticas Descritivas e Probabilidades Empíricas vs Teóricas
# ------------------------------------------------------------------------------

# Cálculo de r = P(X >= m) da Questão 1
r <- pbinom(floor(m), size = n_q1, prob = p_q1, lower.tail = FALSE)

# Temperatura crítica teórica T_crit tal que P(T > T_crit) = r
T_crit <- qnorm(1 - r, mean = mu, sd = sigma)

# Probabilidades teóricas
p_teorica_gt68  <- 1 - pnorm(68, mean = mu, sd = sigma)
p_teorica_60_65 <- pnorm(65, mean = mu, sd = sigma) - pnorm(60, mean = mu, sd = sigma)
p_teorica_Tcrit <- r

cat("==================================================================\n")
cat(" ITEM 3: PARÂMETROS TEÓRICOS DE REFERÊNCIA\n")
cat("==================================================================\n")
cat(sprintf(" Probabilidade r = P(X >= %.1f): %.6f (%.2f%%)\n", m, r, r * 100))
cat(sprintf(" Temperatura Crítica T_crit:        %.4f ºC\n", T_crit))
cat(sprintf(" P(T > 68) [Teórica]:               %.6f (%.2f%%)\n", p_teorica_gt68, p_teorica_gt68 * 100))
cat(sprintf(" P(60 < T < 65) [Teórica]:          %.6f (%.2f%%)\n", p_teorica_60_65, p_teorica_60_65 * 100))
cat(sprintf(" P(T > T_crit) [Teórica]:           %.6f (%.2f%%)\n\n", p_teorica_Tcrit, p_teorica_Tcrit * 100))


analisar_dados <- function(dados, rotulo) {
  media_obs <- mean(dados)
  sd_obs    <- sd(dados)
  min_obs   <- min(dados)
  max_obs   <- max(dados)
  
  # Probabilidades empíricas
  p_emp_gt68  <- mean(dados > 68)
  p_emp_60_65 <- mean(dados > 60 & dados < 65)
  p_emp_Tcrit <- mean(dados > T_crit)
  
  cat("------------------------------------------------------------------\n")
  cat(sprintf(" RESULTADOS EMPÍRICOS: %s\n", rotulo))
  cat("------------------------------------------------------------------\n")
  cat(sprintf(" (a) Média Amostral:          %.4f ºC\n", media_obs))
  cat(sprintf(" (b) Desvio Padrão Amostral:   %.4f ºC\n", sd_obs))
  cat(sprintf(" (c) Mínimo Observado:        %.4f ºC | Máximo Observado: %.4f ºC\n", min_obs, max_obs))
  cat(sprintf(" (d) P(T > 68) [Empírica]:    %.6f (%.2f%%)\n", p_emp_gt68, p_emp_gt68 * 100))
  cat(sprintf("     P(60 < T < 65) [Emp.]:   %.6f (%.2f%%)\n", p_emp_60_65, p_emp_60_65 * 100))
  cat(sprintf(" (e) P(T > T_crit) [Empírica]:%.6f (%.2f%%)\n\n", p_emp_Tcrit, p_emp_Tcrit * 100))
}


analisar_dados(T_box_muller, "Box-Muller (Conjunto 1)")
analisar_dados(T_rnorm,      "rnorm nativo (Conjunto 2)")

# ------------------------------------------------------------------------------
# ITEM 4: VISUALIZAÇÃO GRÁFICA (HISTOGRAMAS E CURVA DE DENSIDADE TEÓRICA)
# ------------------------------------------------------------------------------
limite_x <- c(48, 76)

max_y_bm <- max(hist(T_box_muller, plot = FALSE)$density)
max_y_rn <- max(hist(T_rnorm, plot = FALSE)$density)
max_y_teorico <- max(dnorm(seq(limite_x[1], limite_x[2], length.out = 100), mean = mu, sd = sigma))

limite_y <- c(0, max(max_y_bm, max_y_rn, max_y_teorico) * 1.15)

pdf("Docs_Hw_2/assets/histogramas_temperatura.pdf", width = 12, height = 5.5)

par(mfrow = c(1, 2), mar = c(4.5, 4.5, 3, 1))

# --- Histograma 1: Box-Muller ---
hist(T_box_muller, prob = TRUE,
     main = "Simulação: Box-Muller",
     xlab = "Temperatura CPU (ºC)", ylab = "Densidade",
     xlim = limite_x,
     ylim = limite_y,
     col = "steelblue", border = "white", breaks = 18)
curve(dnorm(x, mean = mu, sd = sigma), add = TRUE, col = "red", lwd = 2)
legend("topright", legend = c("Empírico", "Teórico N(62, 3.5²)"),
       fill = c("steelblue", NA), border = c("white", NA),
       lty = c(NA, 1), col = c(NA, "red"), lwd = c(NA, 2), bty = "n", cex = 0.8)

# --- Histograma 2: rnorm nativo ---
hist(T_rnorm, prob = TRUE,
     main = "Simulação: rnorm() Nativo",
     xlab = "Temperatura CPU (ºC)", ylab = "Densidade",
     xlim = limite_x,
     ylim = limite_y,
     col = "darkseagreen", border = "white", breaks = 18)
curve(dnorm(x, mean = mu, sd = sigma), add = TRUE, col = "red", lwd = 2)
legend("topright", legend = c("Empírico", "Teórico N(62, 3.5²)"),
       fill = c("darkseagreen", NA), border = c("white", NA),
       lty = c(NA, 1), col = c(NA, "red"), lwd = c(NA, 2), bty = "n", cex = 0.8)

dev.off()
par(mfrow = c(1, 1))