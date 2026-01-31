# ============================================================
# MQ101 — Métodos Quantitativos para Políticas Públicas
# Lista de Exercícios #03

# Nome: Maria Fernanda Vieira Guimarães
# Matrícula/RA: 21202520647
# Curso: Economia Política Mundial
# Data: 05/11/2025
# Descrição: Respostas da Lista #03

install.packages(c("tidyverse","readr","ggplot2","scales","viridis","
electionsBR","rlang", "vctrs"))
set.seed(101)
library(tidyverse)


# 1 Aquecimento – Tabela vs. Gráfico (dados internos)  # ============================================================

data(cars) #puxa dataset próprio do R
head(cars,10) #mostra as primeiras 10 linhas do dataset

library(ggplot2)

ggplot(cars, aes(x = speed, y = dist)) +
  geom_point(color = "#2596be", size = 3, alpha = 0.7) +
  labs(
    title = "Relação entre velocidade e distância de frenagem",
    x = "Velocidade (mph)",
    y = "Distância de frenagem (pés)"
  ) +
  theme_linedraw()

# O gráfico mostra que, conforme a velocidade do carro aumenta, a distância necessária para frear também aumenta. Em velocidades mais baixas, a distância de frenagem é menor e mais parecida entre os casos. Já em velocidades mais altas, a distância varia mais, mas continua seguindo a tendência de crescimento. De forma geral, o gráfico indica que carros mais rápidos precisam de mais espaço para parar.

# 2 - Distribuições univariadas e grupo  # ============================================================
data(mtcars)

library(dplyr)

mtcars <- mtcars |>
  mutate(cyl = as.factor(cyl))

                         
# 3 - Série temporal simples   ============================================================
aq <- airquality |>
  as_tibble() |>
  drop_na(Ozone) |>
  mutate(Month = factor(Month),
     Day = as.integer(Day))

library(ggplot2)

ggplot(aq, aes(x = Day, y = Ozone)) +
  geom_point(alpha = 0.6) +
  geom_smooth(se = FALSE) +
  labs(
    title = "Evolução do nível de ozônio ao longo do tempo",
    x = "Dia",
    y = "Ozônio"
  )

# Os níveis de ozônio variam ao longo do tempo, apresentando uma tendência geral de aumento seguida de queda.

# 4 Relações bivariadas e transformações  # ============================================================

library(ggplot2)

ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  labs(
    title = "Relação entre peso do carro e consumo",
    x = "Peso (wt)",
    y = "Milhas por galão (mpg)"
  )

#Observa-se uma relação negativa: quanto maior o peso do carro, menor o valor de mpg, indicando maior consumo de combustível.

# testando lm
ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Tendência linear entre peso e consumo",
    x = "Peso (wt)",
    y = "Milhas por galão (mpg)"
  )

#testando loess
ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  geom_smooth(se = FALSE) +
  labs(
    title = "Tendência suavizada entre peso e consumo",
    x = "Peso (wt)",
    y = "Milhas por galão (mpg)"
  )

# 5 Facetas  # ============================================================
library(dplyr)
mtcars <- mtcars |>
   mutate(am = factor(am, labels = c("Automtico","Manual")))

library(ggplot2)

ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  facet_wrap(~ am) +
  labs(
    title = "Relação entre peso e consumo por tipo de transmissão",
    x = "Peso (wt)",
    y = "Milhas por galão (mpg)"
  )


# 6  - Simulação I – Correlação controlada  # ============================================================
library(purrr)
library(tibble)

n <- 1000; 
rhos <- c(0.2, 0.6, 0.9)

sim <- purrr::map_dfr(rhos, \(rho) {
  x <- rnorm(n)
  e <- rnorm(n)
  y <- rho * x + sqrt(1 - rho^2) * e
  tibble(rho = rho, x = x, y = y)
})


ggplot(sim, aes(x = x, y = y)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  geom_smooth(method = "lm", se = FALSE, color = "darkred") +
  facet_wrap(~ rho, scales = "free") +
  labs (
    title = "Comparação de dados simulador com diferentes correlações",
    x = "Variável X",
    Y = "Variável Y"
  ) +
  theme_classic()

# 7 Simulação II Diferença entre grupos # ============================================================
n <- 1000
 df_grupos <- tibble(
   grupo = rep(c("A","B"), each = n),
   valor = c(rnorm(n, 0, 1), rnorm(n, 1, 1.8))
)

 #Histograma  # ============================================================
 ggplot(df_grupos, aes(x = valor, fill = grupo)) +
   geom_histogram(aes(y = after_stat(density)),
                  binwidth = 0.4, alpha = 0.5, position = "identity") +
   labs (
     title = "Comparação de Distribuições",
     x = "Valor",
     y = "Densidade",
     fill = "Grupo") +
   theme_minimal()
 
 #Densidade  # ============================================================
 ggplot(df_grupos, aes(x = valor, fill = grupo)) +
   geom_density(aes(y = after_stat(density)),
                  alpha = 0.5, position = "identity") +
   labs (
     title = "Comparação de Distribuições",
     x = "Valor",
     y = "Densidade",
     fill = "Grupo") +
   theme_minimal()
 
 # Boxplot ============================================================
 ggplot(df_grupos, aes(x = grupo, y = valor, fill = grupo)) +
   geom_boxplot(alpha = 0.5, position = "identity") +
   labs(
     title = "Comparação de Distribuições",
     x = "Grupo",
     y = "Valor",
     fill = "Grupo"
   ) +
   theme_minimal()
 

 # Violin ============================================================
 ggplot(df_grupos, aes(x = grupo, y = valor, fill = grupo)) +
   geom_violin(alpha = 0.5) +
   labs(
     title = "Comparação de Distribuições",
     x = "Grupo",
     y = "Valor",
     fill = "Grupo"
   ) +
   theme_minimal()


# 8 educ_saude.csv – exploração e gráficos ============================================================
 #Importe; explore; escolha variáveis; faça histogramas/densidades/boxplots/dispersões/facetas; interprete.
 library(readr)
 educ <- read_csv("educ_saude.csv")
 glimpse(educ) 
 
#HISTOGRAMA REDE ESCOLAR E PLANO DE SAÚDE ============================================================
 ggplot(educ, aes(x = rede_escolar, fill = plano_saude)) +
   geom_histogram(stat = "count", position = "dodge", alpha = 0.8, color = "white") +
   labs(
     title = "Relação entre rede escolar e plano de saúde",
     x = "Rede escolar",
     y = "Frequência",
     fill = "Plano de saúde"
   ) +
   scale_fill_brewer(palette = "Blues") +
   theme_minimal(base_size = 14) +
   theme(
     plot.title = element_text(hjust = 0.5, face = "bold"),
     axis.text = element_text(color = "gray20"),
     legend.position = "top",
     panel.grid.major.x = element_blank()
   )
 # INTERPRETAÇÃO - Tanto na rede pública quanto na rede privada, a prevalência do uso do Sistema único de Saúde brasileiro se mantém sobre o cadastro em planos de saúde privados.
 
#DENSIDADE PRESSÃO SISTÓLICA E PLANO DE SAÚDE  ============================================================
ggplot(educ, aes(x = pressao_sistolica, fill = plano_saude)) +
  geom_density(alpha = 0.5) +
  facet_wrap(~ rede_escolar) +
  labs(
    title = "Distribuição da pressão sistólica por plano de saúde e rede escolar",
    x = "Pressão sistólica",
    y = "Densidade",
    fill = "Plano de saúde"
  ) +
  theme_minimal()

  
#BOXPLOT ANOS DE ESTUDO E SEXO BIOLÓGICO ============================================================
  str(educ$sexo)
  table(educ$sexo)
  
  educ %>%
    group_by(sexo) %>%
    summarise(
      media = mean(anos_estudo, na.rm = TRUE),
      mediana = median(anos_estudo, na.rm = TRUE),
      desvio_padrao = sd(anos_estudo, na.rm = TRUE),
      n = n()
    )
  
  t.test(anos_estudo ~ sexo, data = educ)
  
  ggplot(educ, aes(x = sexo, y = anos_estudo, fill = sexo)) +
    geom_boxplot(alpha = 0.5) +
    stat_summary(fun = mean, geom = "point", shape = 20, size = 4, color = "black") +
    labs(
      title = "Relação entre anos de estudo e sexo biológico",
      x = "Anos de estudo",
      y = "Sexo biológico",
    ) +
    theme_minimal()
  

#DISPERSÃO
  ggplot(educ, aes(x = tempo_estudo_h, y = idade)) +
    geom_point(size = 1, alpha = 1, color = "steelblue") +
    geom_smooth(method = "lm", se = FALSE, color = "darkred")+
    labs(
      title = "Relação entre anos de estudo e idade",
      x = "Tempo de estudo",
      y = "Idade",
    ) +
    theme_minimal()

