# ==============================================================================
# HOMEWORK 2 - QUESTÃO 2
# Matrícula de referência (M): 578412

#O serviço web também registra alertas críticos associados às requisições recebidas.
#Considere m = E[X] e c = DP(X), em que X é definido na Questão 1. Suponha que o serviço
#recebe N = round(m × 106) requisições por dia e que cada requisição gera, 
#independentemente das restantes, um alerta crítico com probabilidade palerta = c/N∗.
#Denote por Y o número de alertas críticos gerados por dia
# ==============================================================================


rm(list = ls()) #Cleaning environment
cat("\014")
library(ggplot2)

# Enunciado, obtendo os parametros da questão 1.
#ESPERANÇA de x
m = 5.5
#DESVIO PADRÂO de x
c = 2.212465
#numero de amostras
n <- 25

#-------------------------------------------------------------------------------
# item 1: Poisson

#Calcule N e palerta. Obtenha uma aproximação de Poisson para a distribuição de
#Y e escreva a respectiva PMF. Comente a adequação da aproximação
#-------------------------------------------------------------------------------
#requisições por dia
N =  round(m * 1000000)
#probabilidade de alerta critico de cada requisição
P_alerta = c/N

# Definição do suporte de X: S_X = {0, 1, ..., 50}
suporte_Y <- 0:n

# Cálculo da PMF e da CDF para todo o suporte
# ~binom(N,P_alerta)
pmf_Y_bin <- dbinom(x = suporte_Y, size = N, prob = P_alerta)
cdf_Y_bin <- pbinom(q = suporte_Y, size = N, prob = P_alerta)

# Cálculo da PMF e da CDF para todo o suporte
# como é relacionado aos alertas criticos, uso a media de alertas criticos
# ~poisson(c)  -> Py(k) = exp(-c)*c^k / k!
pmf_Y_poison <- dpois(x = suporte_Y, lambda = c)
cdf_Y_poison <- ppois(q = suporte_Y, lambda = c, lower.tail = TRUE)

#a aproximação bate com o esperado



#-------------------------------------------------------------------------------
# item 2: Poison

#Calcule E[Y ] e Var(Y ) utilizando a distribuição exata e a aproximação de Poisson.
#Compare os resultados
#-------------------------------------------------------------------------------

#encontrando a esperança e a variancia pela formula
#Binomial
#E[Y] = n*p
#Var[Y] = n*p*(1-p)
E_Y_bin = N*P_alerta
VAR_Y_bin = N*P_alerta*(1-P_alerta)

#poisson
#E[Y] = lambda
#Var[Y] =lambda
E_Y_poison = c
VAR_Y_poison = c

cat("Probabilidades das aproximações \n\n")
cat("Binomial, distribuição exata:\n")
cat("Esperança: ", E_Y_bin, "\n")
cat("Variancia: ", VAR_Y_bin, "\n\n")
cat("Aproximação de Poisson:\n")
cat("Esperança: ", E_Y_poison, "\n")
cat("Variancia: ", VAR_Y_poison, "\n\n")


#-------------------------------------------------------------------------------
# item 3: Poisson

#Utilizando R, simule pelo menos 10.000 dias de operação a partir da distribuição
#Binomial exata. Construa um gráfico comparando as frequências relativas observadas
#do número diário de alertas com a PMF da distribuição de Poisson e avalie a qualidade
#da aproximação
#-------------------------------------------------------------------------------
# Fixação da semente para reprodutibilidade dos resultados
set.seed(578412)

#calculando as 10000 amostras aleatórias segundo a distribuição binomial
quant_amostras = 10000
#tirando 10000 amostras aleatórias
randon_bin <- rbinom(n = quant_amostras, size = N, prob = P_alerta)
#contando quantos de cada numero há
cont_bin <- table(randon_bin)
#obtendo a frequencia relativa
freq_relat <- cont_bin / quant_amostras


# Completa com zeros à direita
freq_relat <- c(freq_relat, rep(0, max(0, n - length(freq_relat)+1)))
#plotando as duas distribuições
barplot(rbind(freq_relat, pmf_Y_poison),
        beside = TRUE,
        names.arg = suporte_Y,
        col = c("blue", "red"),
        xlab = "Número de alertas",
        ylab = "Probabilidade",
        main = "Comparação entre Binomial e Poisson",
        legend.text = c("Binomial", "Poisson"))



