# ============================================================
# MQ101 — Métodos Quantitativos para Políticas Públicas
# Lista de Exercícios #02 

# Nome: Maria Fernanda Vieira Guimarães
# Matrícula/RA: 21202520647
# Curso: Economia Política Mundial
# Data: 22/10/2025
# Descrição: Respostas da Lista #02

#1 Preparação do ambiente # ============================================================
install.packages(c("tidyverse", "readr"))
library(tidyverse)
options(scipen = 999) 

#2 Base de dados (contexto e dicionário) # ============================================================
dados <- read.csv(file.choose())  # Escolher o arquivo manualmente
glimpse(dados) #dá um sneak peak no dataframe
summary(dados) #dá um resumo das características de todas as colunas do dataframe, com nome da coluna e tipo de variável
nrow(dados) #retorna quantidade de linhas
ncol(dados) #retorna quantidade de colunas
sum(is.na(dados)) #confere se existem NAs no dataframe

# são 10.000 linhas e 13 colunas; não existem NAs no dataframe, as variáveis são de texto nas colunas: id, sexo,escolaridade, rede_escolar, municipio, UF, diagnostico e plano_saude; são de numeros inteiros nas colunas: anos_estudo, idade, faltas_esc, pressao_sistolica e dbl que são números com casas decimais somente a coluna tempo_estudo_h

#3 Classificação de variáveis # ============================================================
dados <- dados |>
   mutate(
     sexo = factor(sexo),
     rede_escolar = factor(rede_escolar),
     plano_saude = factor(plano_saude),
     diagnostico = factor(diagnostico),
     escolaridade = factor(escolaridade,
                             levels = c("Fundamental","Médio","Superior"),
                             ordered = TRUE)
     )
 str(dados)
#Registre a categoria de cada uma das variáveis:
 # id: identificador alfanumérico (nominal)
 # sexo: categórica nominal (sem ordem)
 # escolaridade: categórica ordinal (Fundamental < Médio < Superior)
 # anos_estudo: numérica discreta (contagem de anos)
 # rede_escolar: categórica nominal (pública/privada)
 # municipio: categórica nominal
 # UF: categórica nominal
 # idade: numérica discreta (anos completos)
 # faltas_esc: numérica discreta (contagem)
 # tempo_estudo_h: numérica contínua (horas)
 # pressao_sistolica: numérica discreta (mmHg)
 # diagnostico: categórica nominal
 # plano_saude: categórica nominal
 
 
#4 Variáveis qualitativas — frequências e gráficos # ============================================================
#4a
tab_plano <- table(dados$plano_saude)
tab_plano
prop_plano <- prop.table(tab_plano)
prop_plano
cbind(FA = tab_plano, FR = round(100 * prop_plano, 1))
# A moda é a categoria SUS, pois é a mais frequente; a proporção dominante corresponde à sua frequência relativa no total, de 50,2%.

#4b
dados |>
   count(plano_saude) |>
   ggplot(aes(x = plano_saude, y = n)) +
   geom_col(fill = "#2596be") +
   labs(x = "Plano de sade", y = "Frequência",
          title = "Distribuição de plano de saúde")
# 4b: O gráfico confirma a predominância do SUS, seguido pelos planos privados, enquanto as categorias "nenhum" e "ambos" apresentam menores frequências.


#4c
dados |>
   count(escolaridade) |>
   ggplot(aes(x = escolaridade, y = n)) +
   geom_col(fill = "#24bf46") +
   labs(x = "Escolaridade (ordem substantiva)", y = "Frequncia")

#Explique por que a ordem importa para interpretar a distribuição.
#A ordem da variável escolaridade é fundamental porque é uma variável categórica ordinal enquanto a disposição dos níveis reflete uma hierarquia substantiva (Fundamental < Médio < Superior), permitindo interpretar a progressão na distribuição.


#5 Variáveis quantitativas — medidas e distribuição # ============================================================
#5A
sumario_idade <- dados |> #resumo de dados de idade
   summarise(
     n = sum(!is.na(idade)),
     media = mean(idade, na.rm = TRUE),
     mediana= median(idade, na.rm = TRUE),
     min = min(idade, na.rm = TRUE),
     max = max(idade, na.rm = TRUE),
     dp = sd(idade, na.rm = TRUE)
   )
 sumario_idade

 sumario_pressao <- dados |> #resumo de dados de pressão sistolica
   summarise(
     n = sum(!is.na(pressao_sistolica)),
     media = mean(pressao_sistolica, na.rm = TRUE),
     mediana = median(pressao_sistolica, na.rm = TRUE),
     min = min(pressao_sistolica, na.rm = TRUE),
     max = max(pressao_sistolica, na.rm = TRUE),
     dp = sd(pressao_sistolica, na.rm = TRUE)
   )
 
 sumario_pressao
 
#Para idade, a média (40,39) é ligeiramente superior à mediana (40), indicando uma distribuição aproximada com leve assimetria à direita. Para a pressão sistólica, a média (122,19) é praticamente igual à mediana (122), sugerindo uma distribuição bastante simétrica, sem assimetria relevante.

#5B - IDADE
ggplot(dados, aes(x = idade)) +
  geom_histogram(bins = 20) +
  labs(title = "Histograma de Idade")

ggplot(dados, aes(y = idade)) +
 geom_boxplot() +
   labs(title = "Boxplot de Idade")

# O histograma de idade indica uma distribuição aproximadamente simétrica, com leve alongamento da cauda à direita. O boxplot sugere a presença de alguns valores extremos nas idades mais elevadas, coerentes com a faixa etária observada.

#5B - PRESSÃO
ggplot(dados, aes(x = pressao_sistolica)) +
  geom_histogram(bins = 20) +
  labs(title = "Histograma de Pressão Sistólica")

ggplot(dados, aes(y = pressao_sistolica)) +
  geom_boxplot() +
  labs(title = "Boxplot de Pressão Sistólica")

# A pressão sistólica apresenta distribuição aproximadamente simétrica, com concentração central em torno da mediana. As caudas são moderadas e o boxplot indica poucos outliers, associados a valores elevados de pressão.

#6 Tabelas cruzadas e resumos por grupo # ============================================================
#6A
tab_cross <- table(dados$diagnostico, dados$plano_saude)
tab_cross
round(100 * prop.table(tab_cross, margin = 2), 1)

# A análise por coluna indica o diagnóstico mais aparente dentro de cada tipo de plano. Em geral, é possível verificar maior prevalência de indivíduos sem diagnóstico em todos os planos, enquanto HAS aparece como o diagnóstico mais frequente entre os casos registrados.

#6B
dados |>
  group_by(sexo) |>
  summarise(
    n = n(),
    media_idade = mean(idade, na.rm = TRUE),
    dp_idade = sd(idade, na.rm = TRUE),
    mediana_idade = median(idade, na.rm = TRUE)
  )
# Por sexo, as idades média e mediana são praticamente idênticas entre mulheres e homens, indicando ausência de diferenças etárias relevantes entre os grupos.

dados |>
  group_by(escolaridade) |>
  summarise(
    n = n(),
    media_idade = mean(idade, na.rm = TRUE),
    dp_idade = sd(idade, na.rm = TRUE),
    mediana_idade = median(idade, na.rm = TRUE)
  )
# Por escolaridade, as idades média e mediana são muito semelhantes entre os níveis Fundamental, Médio e Superior, sugerindo que a distribuição etária é homogênea entre os grupos educacionais.

#7 Valores ausentes e outliers # ============================================================
#7A
colSums(is.na(dados))
mean(dados$idade)
mean(dados$idade, na.rm = TRUE)

#Não há valores ausentes no conjunto de dados, conforme indicado.Por isso, o uso de na.rm = TRUE não altera o resultado do cálculo da média, pois todas as observações disponíveis são válidas.

#7B
Q <- quantile(dados$tempo_estudo_h, probs = c(.25, .75), na.rm = TRUE)
IQRv <- IQR(dados$tempo_estudo_h, na.rm = TRUE)
lim_inf <- Q[1] - 1.5 * IQRv
lim_sup <- Q[2] + 1.5 * IQRv
subset_out <- dados |>
  filter(tempo_estudo_h < lim_inf | tempo_estudo_h > lim_sup)

nrow(subset_out)
head(subset_out)

# Foram identificados 348 outliers em tempo_estudo_h. Esses casos têm valores altos de horas de estudo, mas não apresentam inconsistências nas demais variáveis. Assim, os outliers parecem refletir comportamentos pouco frequentes, porém plausíveis, e não erros de registro.

#8 Exercícios Aplicados # 
# ============================================================
#EDUCAÇÃO
#8A Distribuição de rede_escolar (FA/FR).

tab_rede <- table(dados$rede_escolar)
cbind(
  FA = tab_rede,
  FR = round(100 * prop.table(tab_rede), 1)
)
# A rede pública concentra a maior parte dos indivíduos (72%), enquanto a rede privada representa 28% da amostra.

#8B Compare tempo_estudo_h por escolaridade com boxplots.
ggplot(dados, aes(x = escolaridade, y = tempo_estudo_h)) +
  geom_boxplot(fill = "#8e44ad") +
  labs(
    x = "Escolaridade",
    y = "Tempo de estudo (horas)",
    title = "Tempo de estudo por escolaridade"
  )
#8C Interprete: há padrão monotônico com a ordem da escolaridade? 
#Observa-se um aumento progressivo do tempo de estudo conforme o nível de escolaridade, indicando um padrão monotônico consistente com a ordem da variável.

#SAÚDE
#8A Histograma de pressao_sistolica e reporte média/mediana/DP. 
ggplot(dados, aes(x = pressao_sistolica)) +
  geom_histogram(bins = 20, fill = "#2596be") +
  labs(
    title = "Histograma da pressão sistólica",
    x = "Pressão sistólica",
    y = "Frequência"
  )

mean(dados$pressao_sistolica)
median(dados$pressao_sistolica)
sd(dados$pressao_sistolica)

# A pressão sistólica apresenta média (122,2) e mediana (122) muito próximas, indicando distribuição aproximadamente simétrica, com desvio-padrão de 14,1.

#8B Cruzamento diagnostico × plano_saude (% por coluna).
tab_diag_plano <- table(dados$diagnostico, dados$plano_saude)
round(100 * prop.table(tab_diag_plano, margin = 2), 1)


#8C Interprete: qual diagnóstico é mais prevalente em cada plano
# Em todos os tipos de plano de saúde, a categoria "sem" é a mais frequenta, representando cerca de 80% dos casos. Entre os diagnósticos registrados, a HAS é o mais frequente em todos os planos, com proporções muito semelhantes.
