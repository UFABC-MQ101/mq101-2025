# ============================================================
# MQ101 — Métodos Quantitativos para Políticas Públicas
# Lista de Exercícios #01 

# Nome: Maria Fernanda Vieira Guimarães
# Matrícula/RA: 21202520647
# Curso: Economia Política Mundial
# Data: 21/09/2025
# Descrição: Respostas da Lista #01 (HOPR Partes I–II, caps. 1–8)

# ===================== 0) PREPARAÇÃO =========================
# (Obrigatório, sem pontuação — verificação do ambiente)

# Versão do R
R.version.string
RStudio.Version()$mode

# Reprodutibilidade global para esta lista
set.seed(202501)

# Carregamento opcional do ggplot2 (apenas se desejar usar ggplot para gráficos)
if (requireNamespace("ggplot2", quietly = TRUE)) {
  library(ggplot2)
} else {
  message("Pacote 'ggplot2' não encontrado. Usando gráficos base R (hist).")
}

# Dica: escolha uma pasta de trabalho:
getwd()  # mostra o diretório atual
setwd("C:/Users/mafef/OneDrive/Documentos/mafezinha linda")

# ===================== EXERCÍCIO 1 (10 pts) =================
# R como calculadora — ordem das operações (HOPR cap. 1)
# Objetivo: executar expressões e entender a ordem das operações.
# ENTREGA: cole os resultados no PDF e escreva, em 3–5 linhas, como os parênteses afetam o resultado.

# TODO: Execute as linhas a seguir e observe os resultados.
10 + 2
(10 + 2) * 3
((10 + 2) * 3 - 6) / 3
#Ao usar os parênteses, podemos mudar a ordem de prioridade do cálculo a ser 
#realizado. O R utiliza a mesma lógica da matemática para a ordem das operações.


# ===================== EXERCÍCIO 2 (10 pts) =================
# Objetos e nomeação (HOPR cap. 1)
# ENTREGA: explique em 2–4 linhas a diferença entre 'Name' e 'name'.

# TODO: Execute e observe os resultados. R diferencia maiúsculas/minúsculas.
x <- 1:6
Name <- 1
name <- 0
Name + 1
name + 1
x + 1
# No exercício de referência, o X, Name e name são variáveis às quais foram 
# atribuídas os seguintes valores respectivamente: {2, 3, 4, 5, 6 e 7}; 1; 0. 
# A linguagem R é sensível à letras maiúsculas e minúsculas e, por isso, 
# as variáveis Name e name são duas variáveis diferentes.


# ===================== EXERCÍCIO 3 (10 pts) =================
# Sorteio (sample) e reprodutibilidade (HOPR cap. 1–2)
# ENTREGA: descreva o papel de set.seed() em 3–5 linhas.

# TODO: Compare com e sem set.seed()
set.seed(123)
die <- 1:6
sample(die, size = 2, replace = TRUE)

#A função set.seed() serve para “fixar” o sorteio. Isso significa que, se usarmos
#o mesmo número, o resultado do sorteio vai ser sempre igual toda vez que rodar 
#o código. Sem o set.seed(), o R sorteia de maneira diferente a cada execução, 
#impossibilitando o mesmo resultado de sair mais de uma vez.


# ===================== EXERCÍCIO 4 (10 pts) =================
# Sua primeira função (HOPR cap. 1)
# ENTREGA: explique o que faz cada linha da função em 4–6 linhas.
# BÔNUS: implemente 'soma3()' (sorteia 3 números entre 1 e 6 e retorna a soma).

# TODO: Defina a função e teste:
roll2 <- function(bones = 1:6) {
  dice <- sample(bones, size = 2, replace = TRUE) #sorteia 2 valores dentro de bones
  sum(dice) #soma os valores
}

# Testes sugeridos:
roll2()       # soma de 2 valores entre 1 e 6
roll2(1:20)   # soma de 2 valores entre 1 e 20


# TODO (BÔNUS): implementar soma3()
soma3 <- function(case = 1:6) {
  dice <- sample(case, size = 3, replace = TRUE)  # sorteia 3 valores do vetor
  sum(dice) #soma os valores
}
soma3()     #soma de 3 valores entre 1 e 6

#A primeira linha dentro da função roll2() usa sample() para escolher dois 
#valores de bones, que vai de 1 a 6. Esses valores ficam armazenados em dice 
#e em seguida, a função usa sum(dice) para calcular a soma dos números sorteados
#de maneira que, a cada vez que chamamos roll2(), recebemos a soma de dois números
#sorteados. Já a função bônus soma3() segue a mesma lógica, mas sorteia três 
#valores de case em vez de dois, retornando a soma deles. Vale dizer que se 
#tentarmos pedir o retorno de dice somente, não será possível uma vez que dice
#só tem valor atribuído dentro das funções roll2() e soma3().

# ===================== EXERCÍCIO 5 (10 pts) =================
# Ajuda e exemplos (HOPR cap. 2)
# ENTREGA: resuma argumentos de sample() e como consultar ajuda (4–6 linhas).

# TODO: Consulte a ajuda e rode exemplos
?sample
example(sample)

# Dica: leia os argumentos 'x', 'size', 'replace', 'prob', etc.
#A função sample() serve para sortear valores dentro de um objeto definido, 
#X é de onde sample busca os elementos para serem sorteados, size define 
#quantos números serão sorteados, replace define se os valores podem ser 
#repetidos ou não, prob define diferentes probabilidades de sorteio para os 
#elementos. Para consultar ajuda, utiliza-se “?” junto do nome da função sobre
#a qual se deseja compreender melhor.


# ===================== EXERCÍCIO 6 (15 pts) =================
# Simulação e histograma (HOPR cap. 1–2)
# ENTREGA: histograma, média, desvio-padrão; interpretação (4–6 linhas).
# Dica: você pode salvar o gráfico com png()... dev.off()

set.seed(42)
somas <- replicate(10000, roll2())
length(somas)
hist(somas, main = "Soma de dois dados (10.000 lançamentos)", xlab = "Soma")

mean(somas)
sd(somas)

# (Opcional) Salvar figura:
png("ex6_hist_somas.png", width = 900, height = 600)
hist(somas, main = "Soma de dois dados (10.000 lançamentos)", xlab = "Soma")
dev.off()
getwd()

#Nas 10.000 simulações da soma de dois números sorteados pela função roll2(),
#que utiliza valores de 1 a 6 com reposição, a média obtida com mean() foi 
#6.9532, aproximadamente 6,95 enquanto o desvio-padrão encontrado utilizando 
#a função sd() foi 2.4329. Isso significa que a maior parte dos valores 
#sorteados ficou próxima de 7, que é o número mais provável quando se somam 
#dois dados


# ===================== EXERCÍCIO 7 (10 pts) =================
# Tipos básicos (HOPR cap. 3)
# ENTREGA: explique o que 'str()' revela sobre cada tipo e cite um uso prático.

dbl <- c(1.5, 2.0, 2.5)            # numéricos (double)
int <- c(1L, 2L)              # inteiros
chr <- c("saude", "educacao") # texto
lgl <- c(TRUE, FALSE)         # lógico

str(list(dbl = dbl, int = int, chr = chr, lgl = lgl))
#A função str() retorna as principais características de um objeto ou conjunto
#de objetos. Ela mostra o tipo de dado (valor decimal, inteiro, texto ou lógico),
#a quantidade de elementos contidos e exibe alguns dos valores armazenados. 
#Isso permite uma visão rápida da estrutura sem precisar imprimir todo o conteúdo,
#sendo especialmente útil em bases de dados maiores.


# ===================== EXERCÍCIO 8 (10 pts) =================
# Data.frame (baralho) e mini-base municipal (HOPR cap. 3)
# ENTREGA: nº de linhas/colunas e breve interpretação do summary().

# Baralho
faces <- c("ace","two","three","four","five","six","seven",
           "eight","nine","ten","jack","queen","king")
suits <- c("spades","hearts","diamonds","clubs")
deck  <- data.frame(
  face  = rep(faces, times = 4),
  suit  = rep(suits, each = 13),
  value = rep(1:13, times = 4)
)
nrow(deck);
ncol(deck);
head(deck, 3)
#O data frame deck possui 52 linhas (todas as cartas de um baralho) e 3
#colunas (face, suit e value).



# Mini-base municipal (dados simulados)
set.seed(2025)
municipios <- paste0("Mun_", sprintf("%02d", 1:10))
dados_munic <- data.frame(
  municipio        = municipios,
  gasto_saude_pc   = round(runif(10, 200, 1200), 2),
  taxa_evasao      = round(runif(10, 0.00, 0.20), 3),
  taxa_desemprego  = round(rnorm(10, 0.12, 0.03), 3)
)
head(dados_munic, 3);
summary(dados_munic)

#Na base dados_munic, o comando summary() mostra estatísticas para cada 
#variável: mínimos, máximos, média e quartis. Por exemplo, é possível 
#verificar a variação dos gastos per capita em saúde, das taxas de evasão 
#escolar e da taxa de desemprego simulada, permitindo uma visão rápida dos 
#dados.

# ===================== EXERCÍCIO 9 (10 pts) =================
# Seleção e filtros (HOPR cap. 4)
# ENTREGA: descreva os retornos e quantos municípios têm taxa_evasao > 0.10.

deck[1, ] #O primeiro comando retorna a primeira linha do baralho
deck[c(1,3,5), c("face","suit")] #O segundo retorna as linhas 1, 3 e 5 apenas com as colunas face e suit
deck[-(1:48), ] #O terceiro retorna todas as cartas do baralho com todas as colunas exceto as cartas de 1;48.

subset_hearts <- deck[ deck$suit == "hearts", ]
nrow(subset_hearts) # O quarto comando cria um conjunto só com as cartas de 
#hearts e conta quantas são, o resultado é 13 


evaz_alta <- dados_munic[ dados_munic$taxa_evasao > 0.10, ]
evaz_alta
nrow(evaz_alta)
#Na base de municípios foi aplicado o filtro taxa_evasao > 0.10, que seleciona
#apenas os municípios com evasão escolar acima de 10%. Com o uso da função 
#nrow(), que conta o número de linhas do conjunto, verificamos que 4 municípios
#atendem a esse critério. 

# ===================== EXERCÍCIO 10 (10 pts) ================
# Modificando valores e NA (HOPR cap. 5)
# ENTREGA: explique o efeito de na.rm = TRUE e quando usá-lo.

# Modificando valores (ases = 14)
deck2 <- deck
deck2$value[c(13, 26, 39, 52)] <- 14
head(deck2, 13)

# Valores ausentes
vals <- c(NA, 1:5)
mean(vals)                 # retorna NA
mean(vals, na.rm = TRUE)   # ignora NA

dados_m2 <- dados_munic
dados_m2$taxa_evasao[3] <- NA
dados_m2$gasto_saude_pc[7] <- NA

mean(dados_m2$taxa_evasao)             # NA
mean(dados_m2$taxa_evasao, na.rm=TRUE) # média sem NA
#O comando na.rm = TRUE serve para indicar que valores ausentes devem ser 
#ignorados no cálculo. O uso desse argumento é necessário quando queremos 
#obter estatísticas apenas com os dados válidos, desconsiderando as observações
#incompletas.


# ================= EXERCÍCIO 12 (15 pts) ====================
# Mini-projeto integrador: Saúde
# ENTREGA: 2 histogramas, diferença de médias e interpretação (6–8 linhas).

set.seed(123)
pressao_saude <- function() {
  demanda <- sample(1:6, 1, TRUE)
  equipe  <- sample(1:6, 1, TRUE)
  insumos <- sample(1:6, 1, TRUE)
  demanda + equipe + insumos
}
prs <- replicate(10000, pressao_saude())
hist(prs, main = "Pressão no sistema de saúde (simulada)", xlab = "Índice")
mean(prs); 
sd(prs)

# Viés em demanda (favorece 6)
prob_demanda <- c(rep(1/8, 5), 3/8)
pressao_vies <- function() {
  demanda <- sample(1:6, 1, TRUE, prob = prob_demanda)
  equipe  <- sample(1:6, 1, TRUE)
  insumos <- sample(1:6, 1, TRUE)
  demanda + equipe + insumos
}
prs_bias <- replicate(10000, pressao_vies())
hist(prs_bias, main = "Pressão no sistema de saúde (com viés)", xlab = "Índice")
mean(prs_bias) - mean(prs)

# (Opcional) Salvar figuras:
png("ex12_hist_semvies.png", width = 900, height = 600); hist(prs); dev.off()
png("ex12_hist_comvies.png", width = 900, height = 600); hist(prs_bias); dev.off()

