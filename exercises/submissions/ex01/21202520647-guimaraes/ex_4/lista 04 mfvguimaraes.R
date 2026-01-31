# ============================================================
# MQ101 — Métodos Quantitativos para Políticas Públicas
# Lista de Exercícios #04

# Nome: Maria Fernanda Vieira Guimarães
# Matrícula/RA: 21202520647
# Curso: Economia Política Mundial
# Data: 15/12/2025
# Descrição: Respostas da Lista #04

# Exercício 1 – Probabilidade como frequência de longo prazo (moeda viesada)

set.seed(123) #garantindo a reprodutibilidade
p_cara <- 0.3 #probabilidade de cara
n_vec  <- c(1, 10, 100, 1000, 10000) #tamanhos de amostra

# Data frame para armazenar os resultados
result <- data.frame(
  n      = n_vec,
  p_cara = NA_real_
)

# simulação dos lançamentos e cálculo da proporção de caras
for (i in seq_along(n_vec)) {
  x <- rbinom(n_vec[i], 1, p_cara)
  result$p_cara[i] <- mean(x)
}

print(result)

#gráfico de proporção observada de caras em relação ao N - escala log p/ melhorar visualização
plot(
  result$n,
  result$p_cara,
  type = "b",
  pch = 19,
  log = "x",  # escala logarítmica no eixo x
  xlab = "Número de lançamentos (escala log)",
  ylab = "Proporção observada de caras",
  main = "Convergência da frequência relativa"
)

# Linha da probabilidade teórica
abline(h = p_cara, lty = 2, col = "red")

# o gráfico demonstra que à medida que o número de lançamentos aumenta, a proporção observada de caras tende a se aproximar da probabilidade teórica fixada em 0,3.


# Exercício 2 – Bernoulli, Binomial e probabilidades exatas (satisfação em saúde)
set.seed(123)

# Parâmetros
p <- 0.65
n <- 20

# (1) Simulação de uma amostra de satisfação
y <- rbinom(n, size = 1, prob = p)

# (2) Contar o número de satisfeitos
num_satisfeitos <- sum(y)

# (3a) Probabilidade P(S = 12) pela Binomial
prob_12 <- dbinom(12, size = n, prob = p)

# (3b) Probabilidade P(S >= 12)
prob_12_ou_mais <- 1 - pbinom(11, size = n, prob = p)

# Resultados
num_satisfeitos #12
prob_12 #0.161351
prob_12_ou_mais #0.7623776

# Exercício 3 – Probabilidade condicional e independência (base saúde)
set.seed(123)

N <- 5000

dados_saude <- data.frame(
  sexo       = sample(c("F", "M"), size = N, replace = TRUE, prob = c(0.55, 0.45)),
  fumante    = rbinom(N, 1, 0.22),
  hipertenso = rbinom(N, 1, 0.30)
)
# (2) Estimar as probabilidades
P_fumante <- mean(dados_saude$fumante == 1)
P_fumante_F <- mean(dados_saude$fumante[dados_saude$sexo == "F"] == 1)
P_fumante_M <- mean(dados_saude$fumante[dados_saude$sexo == "M"] == 1)

P_fumante #0.2112
P_fumante_F #0.2178506
P_fumante_M #0.2031042

# (4) Gráfico de barras da proporção de fumantes por sexo
library(dplyr)
library(ggplot2)

tab_fumo <- dados_saude |>
  dplyr::group_by(sexo) |>
  dplyr::summarise(prop_fumante = mean(fumante)) |>
  dplyr::mutate(
    sexo = ifelse(sexo == "F", "Feminino", "Masculino"),
    prop_pct = prop_fumante * 100
  )

ggplot(tab_fumo, aes(x = sexo, y = prop_fumante)) +
  geom_col(width = 0.5, fill = "steelblue") + 
  geom_text(
    aes(label = paste0(round(prop_pct, 1), "%")),
    vjust = -0.5,
    size = 4
  ) +
  scale_y_continuous(
    labels = scales::percent_format(accuracy = 1),
    limits = c(0, max(tab_fumo$prop_fumante) + 0.05)
  ) +
  labs(
    title = "Proporção de fumantes por sexo",
    x = "Sexo",
    y = "Proporção de fumantes"
  ) +
  theme_minimal()

# Exercício  4 – Probabilidade conjunta e regra do produto (saúde)

# (1) Probabilidades marginais e conjunta
P_hipertenso <- mean(dados_saude$hipertenso == 1)
P_fumante    <- mean(dados_saude$fumante == 1)
P_hip_e_fum  <- mean(dados_saude$hipertenso == 1 & dados_saude$fumante == 1)

P_hipertenso #0.3014
P_fumante #0.2112
P_hip_e_fum #0.0658

# (2) Probabilidade condicional
P_hip_dado_fum <- mean(dados_saude$hipertenso[dados_saude$fumante == 1] == 1)
P_hip_dado_fum #0.311553

# (3) Regra do produto
P_produto <- P_hip_dado_fum * P_fumante
P_produto #0.0658

# Exercício 5 – Bayes “de bolso” em triagem de benefícios

set.seed(123)

P_F         <- 0.02
P_T_dado_F  <- 0.9
P_T_dado_Fc <- 0.05
P_Fc        <- 1 - P_F

# (1) Cálculo analítico de P(F | Alerta)
P_F_dado_T <- (P_T_dado_F * P_F) /
  (P_T_dado_F * P_F + P_T_dado_Fc * P_Fc)
P_F_dado_T #0.2686567

# (2) Simulação
N <- 100000
fraude <- rbinom(N, 1, P_F)

alerta <- ifelse(
  fraude == 1,
  rbinom(N, 1, P_T_dado_F),
  rbinom(N, 1, P_T_dado_Fc)
)

# (3) Estimar empiricamente de P(F | Alerta)
P_empirico <- mean(fraude[alerta == 1] == 1)
P_empirico #0.2637992

# Exercício 6 - Teorema Central do Limite com renda

set.seed(123)

N <- 100000
renda_pop <- rgamma(N, shape = 2, rate = 1/2500)

# Função auxiliar para simular médias amostrais
simular_medias <- function(n, n_rep = 5000) {
  medias <- numeric(n_rep)
  for (i in seq_len(n_rep)) {
    amostra <- sample(renda_pop, n, replace = TRUE)
    medias[i] <- mean(amostra)
  }
  medias
}

# Médias amostrais para diferentes tamanhos de amostra
medias_n30  <- simular_medias(30)
medias_n200 <- simular_medias(200)

# Histogramas das distribuições das médias
par(mar = c(4, 4, 2, 1))

hist(
  medias_n30,
  main = "Distribuição das médias amostrais de renda (n = 30)",
  xlab = "Média amostral da renda",
  col = "deeppink",
  border = "black"
)

hist(
  medias_n200,
  main = "Distribuição das médias amostrais de renda (n = 200)",
  xlab = "Média amostral da renda",
  col = "deeppink",
  border = "black"
)

par(mfrow = c(1, 1))

# Exercício 7 – Intervalo de confiança para proporção (saúde)

set.seed(123)
n <- 400

# (1) Amostra aleatória simples
amostra_saude <- dados_saude[sample(1:nrow(dados_saude), n), ]

# (2) Proporção amostral e intervalo de confiança
p_hat <- mean(amostra_saude$hipertenso)
SE_p <- sqrt(p_hat * (1 - p_hat) / n)
IC_95 <- c(
  inferior = p_hat - 1.96 * SE_p,
  superior = p_hat + 1.96 * SE_p
)

# (3) Proporção verdadeira na população
p_verdadeiro <- mean(dados_saude$hipertenso)

# Resultados
p_hat #0.285
SE_p #0.02257072
IC_95 #inferior - 0.2407614;  superior - 0.3292386
p_verdadeiro #0.3014

# Exercício 8 – Correlação, regressão simples e inferência (educação)

set.seed(123)
N <- 2000

dados_educacao <- data.frame(
  ideb        = rnorm(N, mean = 5.5, sd = 0.7),
  gasto_aluno = rnorm(N, mean = 6000, sd = 1500)
)

# Introduzir correlação positiva leve
dados_educacao$ideb <- dados_educacao$ideb +
  0.0002 * (dados_educacao$gasto_aluno - 6000)

# (1) Correlação de Pearson
cor_ideb_gasto <- cor(dados_educacao$ideb, dados_educacao$gasto_aluno)

# (2) Regressão simples
modelo <- lm(ideb ~ gasto_aluno, data = dados_educacao)

summary(modelo)
confint(modelo)

# Ver resultados principais
cor_ideb_gasto

# Exercício 9 – Margem de erro e tamanho amostral (TSE)

prop_partido <- rbeta(N, shape1 = 10, shape2 = 15)
set.seed(123)
N <- 5000

dados_tse <- data.frame(
  id_mun       = 1:N,
  prop_partido = rbeta(N, shape1 = 10, shape2 = 15)
)

n_amostra <- 600
n_rep     <- 1000

# vetor para guardar as proporções amostrais
p_hat_vec <- numeric(n_rep)

for (r in 1:n_rep) {
  # (3) sortear um município
  id_escolhido <- sample(dados_tse$id_mun, 1)
  p_mun <- dados_tse$prop_partido[dados_tse$id_mun == id_escolhido]
  
  # sortear 600 eleitores (Bernoulli)
  votos <- rbinom(n_amostra, size = 1, prob = p_mun)
  p_hat_vec[r] <- mean(votos)
}

# (4) margem de erro (pior caso)
ME <- 1.96 * sqrt(0.25 / n_amostra)
ME

library(ggplot2)

ggplot(data.frame(p_hat = p_hat_vec), aes(x = p_hat)) +
  geom_histogram(binwidth = 0.01, fill = "#2596be", color = "white", alpha = 0.8) +
  labs(
    title = "Distribuição das proporções amostrais de votos no partido X",
    x = "Proporção amostral (p̂)",
    y = "Frequência"
  ) +
  theme_minimal()

# Exercício 10 – Regressão e distribuição amostral do coeficiente (TSE)

set.seed(123)

N <- 5000

dados_tse <- data.frame(
  id_mun      = 1:N,
  renda_media = rnorm(N, mean = 2500, sd = 600)
)

dados_tse$prop_partido <- plogis(
  -1 + 0.0006 * dados_tse$renda_media + rnorm(N, 0, 0.3)
)

n_mun_amostra <- 300
n_eleitores   <- 400
n_rep         <- 500

coef_angular <- numeric(n_rep)

for (r in 1:n_rep) {
  
  # Sortear municípios
  mun_sorteados <- sample(dados_tse$id_mun, n_mun_amostra)
  base_pesq <- dados_tse[dados_tse$id_mun %in% mun_sorteados, ]
  
  # Simular votos e calcular p_hat
  p_hat <- numeric(n_mun_amostra)
  
  for (i in seq_len(n_mun_amostra)) {
    p_true <- base_pesq$prop_partido[i]
    votos  <- rbinom(n_eleitores, size = 1, prob = p_true)
    p_hat[i] <- mean(votos)
  }
  
  base_pesq$p_hat <- p_hat
  
  # Ajustar regressão
  modelo <- lm(p_hat ~ renda_media, data = base_pesq)
  coef_angular[r] <- coef(modelo)[2]
}

# Histograma da distribuição amostral do coeficiente
hist(
  coef_angular,
  breaks = 30,
  main = "Distribuição amostral do coeficiente angular",
  xlab = "Coeficiente de renda_media",
  col = "lightblue",
  border = "white"
)

