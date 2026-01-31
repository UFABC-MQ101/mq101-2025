# ============================================================
# MQ101 — Métodos Quantitativos para Políticas Públicas
# Lista de Exercícios #05

# Nome: Maria Fernanda Vieira Guimarães
# Matrícula/RA: 21202520647
# Curso: Economia Política Mundial
# Data: 18/01/2025
# Descrição: Respostas da Lista #05
# ============================================================
# SETUP GERAL
# ============================================================

knitr::opts_chunk$set(
  echo = TRUE,
  message = FALSE,
  warning = FALSE,
  dpi = 96
)
library(tidyverse)
library(broom)
library(scales)
library(ggplot2)
library(scales)

set.seed(123)

#Geração da base de dados fictícia

n <- 400

dados <- tibble(
  id        = 1:n,
  idade     = round(rnorm(n, mean = 40, sd = 12)),
  sexo      = sample(c("F", "M"), n, replace = TRUE, prob = c(0.55, 0.45)),
  renda     = round(rlnorm(n, meanlog = log(2500), sdlog = 0.5), 0),
  escolarid = sample(c("fundamental", "medio", "superior"),
                     n, replace = TRUE, prob = c(0.30, 0.40, 0.30)),
  ideologia = round(runif(n, 0, 10), 0),   # 0 = esquerda, 10 = direita
  apoio_gov = rbinom(n, 1, plogis(-1 + 0.015*(idade - 40) +
                                    0.4*(sexo == "F") +
                                    0.5*(renda > 3000))),
  satisf_gov = pmin(pmax(
    round(3 + 2*apoio_gov + 0.001*(renda - 2500) +
            rnorm(n, 0, 2), 0), 0), 10),
  
  # 0 = não participou, 1 = participou de protestos
  
  protesto = rbinom(n, 1, plogis(-2 + 0.3*(ideologia <= 4) - 0.2*apoio_gov))
)

glimpse(dados)

# Exercício 1 – Exploração descritiva e gráficos básicos
# 1.1 Calcular média, mediana, desvio-padrão e quartis de idade, renda e satisfação com o governo

dados %>%
  summarise(
    idade_media   = mean(idade), #40.2
    idade_mediana = median(idade), #40
    idade_sd      = sd(idade), #11.6
    idade_q1      = quantile(idade, 0.25),#33
    idade_q3      = quantile(idade, 0.75), #48
    renda_media   = mean(renda), #2867
    renda_mediana = median(renda), #2504
    renda_sd      = sd(renda), #1589
    renda_q1      = quantile(renda, 0.25), #1772
    renda_q3      = quantile(renda, 0.75),#3466
    satisf_media   = mean(satisf_gov),#4.26
    satisf_mediana = median(satisf_gov),#4
    satisf_sd      = sd(satisf_gov),#2.72
    satisf_q1      = quantile(satisf_gov, 0.25), #2
    satisf_q3      = quantile(satisf_gov, 0.75) #6
  ) %>%

print(width = Inf)

# Proporções por sexo
dados %>%
  count(sexo) %>%
  mutate(proporcao = n / sum(n))
#A proporção de respondentes por sexo é de 54,2% do sexo feminino para 45,8% do sexo masculino

# Proporções por escolaridade
dados %>%
  count(escolarid) %>%
  mutate(proporcao = n / sum(n))
#A proporção de respondentes por escolaridade corresponde aos seguintes valores: fundamental 29,8%, médio 40,5% e superior 29,8%

# Proporção de apoio ao governo
dados %>%
  summarise(proporcao_apoio_gov = mean(apoio_gov))
#A proporção de respondentes que apoiam o govern é de 37,5%

#1.2 Histograma de renda
ggplot(dados, aes(x = renda)) +
  geom_histogram(bins = 20) +
  labs(
    title = "Distribuição da renda",
    x = "Renda",
    y = "Frequência"
  ) +
  theme_classic()


#1.2 Gráfico de barras representando a satisfação com o governo
ggplot(dados, aes(x = satisf_gov)) +
  geom_bar() +
  labs(
    title = "Distribuição da satisfação com o governo",
    x = "Satisfação com o governo",
    y = "Frequência"
  ) +
  theme_classic()

#1.2 Gráfico de barras com a distribuição da escolaridade
ggplot(dados, aes(x = escolarid)) +
  geom_bar() +
  labs(
    title = "Distribuição da escolaridade",
    x = "Escolaridade",
    y = "Frequência"
  ) +
  theme_classic()

# Exercício 3 - Teste qui-quadrado: sexo e apoio ao governo
tab_sexo_apoio <- table(dados$sexo, dados$apoio_gov)
tab_sexo_apoio
prop.table(tab_sexo_apoio, margin = 2)

# 3.2 -Hipóteses:
#H0 - não há associação entre sexo e apoio_gov na população;
#H1 - há associação entre sexo e apoio_gov.

# 3.3 Teste qui-quadrado

teste_qc <- chisq.test(tab_sexo_apoio)
teste_qc

ggplot(dados, aes(x = sexo, fill = factor(apoio_gov))) +
  geom_bar(position = "fill") +
  scale_y_continuous(labels = percent) +
  labs(
    x = "Sexo",
    y = "Proporção",
    fill = "Apoio ao governo",
    title = "Distribuição do apoio ao governo por sexo"
  ) +
  theme_minimal()

#Exercício 4 – Diferença de médias: renda entre apoiadores e não apoiadores

dados %>%
  group_by(apoio_gov) %>%
  summarise(
    media_renda = mean(renda),
    sd_renda    = sd(renda),
    n           = n()
  )

#4.2 Hipóteses 
#H0: a renda média dos apoiadores é igual à renda média dos não apoiadores
#H1: a renda média dos apoiadores é diferente da renda média dos não apoiadores

#4.3 - Teste T
t.test(renda ~ apoio_gov, data = dados)

#4.5 Boxplot de renda por apoio_gov

ggplot(dados, aes(x = factor(apoio_gov), y = renda)) +
  geom_boxplot() +
  labs(
    x = "Apoio ao governo",
    y = "Renda",
    title = "Distribuição da renda por apoio ao governo"
  ) +
  theme_minimal()

# Exercício 5 - Correlação: renda, ideologia e satisfação com o governo

#5.1. Calcule a matriz de correlações de Pearson entre renda, ideologia e satisf_gov:
  
dados %>%
select(renda, ideologia, satisf_gov) %>%
cor(use = "complete.obs")

#5.3 Gráfico de dispersão de renda

ggplot(dados, aes(x = renda, y = satisf_gov)) +
  geom_point(alpha = 0.4) +
  geom_smooth(method = "lm", se = TRUE) +
  labs(
    x = "Renda",
    y = "Satisfação com o governo",
    title = "Relação entre renda e satisfação com o governo"
  ) +
  theme_minimal()

#Exercício 6 – Regressão linear simples: satisfação e renda
#6.1
mod1 <- lm(satisf_gov ~ renda, data = dados)
summary(mod1)

#6.3
library(broom)

tidy(mod1)

#6.4 Gráfico de dispersão
ggplot(dados, aes(x = renda, y = satisf_gov)) +
  geom_point(alpha = 0.4) +
  geom_smooth(method = "lm", se = TRUE) +
  labs(
    x = "Renda",
    y = "Satisfação com o governo",
    title = "Relação entre renda e satisfação com o governo"
  ) +
  theme_minimal()

#Exercício 7 - Diagnóstico simples do modelo

dados_diag <- augment(mod1)
glimpse(dados_diag)

#7.2 Gráfico de resíduos vs. valores ajustados
ggplot(dados_diag, aes(x = .fitted, y = .resid)) +
  geom_point(alpha = 0.4) +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(
    x = "Valores ajustados",
    y = "Resíduos",
    title = "Resíduos vs valores ajustados"
  ) +
  theme_minimal()

#7.2 QQplot
ggplot(dados_diag, aes(sample = .std.resid)) +
  stat_qq(alpha = 0.4) +
  stat_qq_line() +
  labs(
    x = "Quantis teóricos",
    y = "Quantis observados",
    title = "QQ-plot dos resíduos padronizados"
  ) +
  theme_minimal()

# Exercício 8 – Regressão com variável dummy e diferença de médias
mod2 <- lm(satisf_gov ~ apoio_gov, data = dados)
summary(mod2)

#8.2 - Calcule as médias e compare
tapply(dados$satisf_gov, dados$apoio_gov, mean)

#8.4
t.test(satisf_gov ~ apoio_gov, data = dados)

#Exercício 9 – Desafio final

# 9.1 - Exploração inicial com gráficos
library(ggplot2)

ggplot(dados, aes(x = ideologia, y = satisf_gov, color = factor(apoio_gov))) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    x = "Ideologia",
    y = "Satisfação com o governo",
    color = "Apoio ao governo"
  ) +
  scale_color_manual(
    values = c("0" = "darkred", "1" = "darkblue"),
    labels = c("Não apoia", "Apoia")
  ) +
  theme_minimal()

# 9.2. Modelos de regressão
# Modelo A: simples
modA <- lm(satisf_gov ~ ideologia, data = dados)
summary(modA)

# Modelo B: com mais estrutura
modB <- lm(satisf_gov ~ ideologia + apoio_gov + renda, data = dados)
summary(modB)

#9.3. Diagnóstico básico do Modelo B
#Resíduos e valores ajustados
residuos <- resid(modB)
ajustados <- fitted(modB)

# 1. Resíduos vs valores ajustados
plot(ajustados, residuos,
     xlab = "Valores ajustados",
     ylab = "Resíduos",
     main = "Resíduos vs Valores Ajustados")
abline(h = 0, lty = 2)

# 2. QQ-plot dos resíduos
qqnorm(residuos)
qqline(residuos)

# 3. Valores observados vs valores previstos
plot(dados$satisf_gov, ajustados,
     xlab = "Satisfação observada",
     ylab = "Satisfação prevista",
     main = "Valores observados vs previstos")
abline(0, 1, lty = 2)
