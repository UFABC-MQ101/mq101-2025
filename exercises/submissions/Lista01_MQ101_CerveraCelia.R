# ============================================================
# MQ101- Metodos Quantitativos para Politicas Publicas
# Lista de Exercicios #01 - TEMPLATE DE SCRIPT (R)
# ------------------------------------------------------------
# Nome: CELIA CERVERA CALLACNA
# RA: 21202521058
# Data: 01/10/2025
# Respostas da Lista #01 

# ===================== 0) PREPARACAO =========================
# Vers??o do R
R.version.string

# Reprodutibilidade global para esta lista (voce pode mudar, mas mantenha constante)
set.seed(202501)

# Dica: escolha uma pasta de trabalho, se necessario (descomente e ajuste):
setwd("C:\Users\Celia\Documents\MESTRADO\II Quadrimestre\METODOS QUANTITATIVOS")

# ============================================================
# ===================== EXERCICIO 1 (10 pts) =================
# R como calculadora ordem das opera????es (HOPR cap. 1)
# Objetivo: executar express??es e entender a ordem das opera????es.
# ENTREGA: cole os resultados no PDF e escreva, em 3-5 linhas, como os parenteses afetam o resultado.

# TODO: Execute as linhas a seguir e observe os resultados.
10 + 2
(10 + 2) * 3
((10 + 2) * 3 - 6) / 3

# ============================================================
# ===================== EXERCICIO 2 (10 pts) =================
# Objetos e nomea????????o (HOPR cap. 1)

x <- 1:6
Name <- 1
name <- 0
Name + 1
name + 1

# ============================================================
# ===================== EXERCICIO 3 (10 pts) =================
# Sorteio (sample) e reprodutibilidade (HOPR cap. 1-2)

# TODO: Compare com e sem set.seed()
set.seed(123)
die <- 1:6
sample(die, size = 2, replace = TRUE)

# ============================================================
# ===================== EXERCICIO 4 (10 pts) =================
# Sua primeira fun????????o (HOPR cap. 1)
# ENTREGA: explique o que faz cada linha da fun????o em 4-6 linhas.
# B?????NUS: implemente 'soma3()' (sorteia 3 numeros entre 1 e 6 e retorna a soma).

# TODO: Defina a fun????o e teste:
roll2 <- function(bones = 1:6) {
  # Sorteia dois valores do vetor 'bones' com reposi????o e soma.
  # 'bones' por padr????o ???? 1:6 (um dado comum).
  dice <- sample(bones, size = 2, replace = TRUE)
  sum(dice)
}

# Testes sugeridos:
roll2()
roll2(1:20)

# TODO (BONUS): implementar soma3()
soma3 <- function(bones = 1:6) { 
dice3 <- sample(bones, size = 3, replace = TRUE)
sum(dice3) 
}

soma3()
# ============================================================
# ===================== EXERCICIO 5 (10 pts) =================
# Ajuda e exemplos (HOPR cap. 2)

?sample
example(sample)

#Os argumentos da amostra s??o x (vetor a partir do qual os valores ser??o selecionados), 
#size (n??mero de dados a serem selecionados), replace (TRUE significa com reposi????o)
#e prob (vetor de probabilidade de pesos).

# ============================================================
# ===================== EXERCICIO 6 (15 pts) =================
# Simula??ao e histograma (HOPR cap. 1????????2)
# ENTREGA: histograma, media, desvio-padrao; interpreta??o (4-6 linhas).

set.seed(42)
somas <- replicate(10000, roll2())
length(somas)
hist(somas, main = "Soma de dois dados (10.000 lan??amentos)", xlab = "Soma")

mean(somas)
sd(somas)

#(Opcional) Salvar figura:
png("ex6_hist_somas.png", width = 900, height = 600)
hist(somas, main = "Soma de dois dados (10.000 lan??amentos)", xlab = "Soma")
dev.off()

# Extens??o (opcional, sem pontos extras): dado viciado favorecendo o 6
prob_vies <- c(rep(1/8, 5), 3/8)
somas_vies <- replicate(10000, sum(sample(1:6, size = 2, replace = TRUE, prob = prob_vies)))
hist(somas_vies, main = "Dado viciado (6 favorecido)", xlab = "Soma")

# ============================================================
# ===================== EXERCICIO 7 (10 pts) =================
# Tipos b????sicos (HOPR cap. 3)
# ENTREGA: explique o que 'str()' revela sobre cada tipo e cite um uso pratico.

dbl <- c(1.5, 2.0)            # numericos (double)
int <- c(1L, 2L)              # inteiros
chr <- c("saude", "educacao") # texto
lgl <- c(TRUE, FALSE)         # logico

str(list(dbl = dbl, int = int, chr = chr, lgl = lgl))

# ============================================================
# ===================== EXERCICIO 8 (10 pts) =================
# Data.frame (baralho) e mini-base municipal (HOPR cap. 3)
# ENTREGA: n???? de linhas/colunas e breve interpretaco do summary().

# Baralho
faces <- c("ace","two","three","four","five","six","seven",
           "eight","nine","ten","jack","queen","king")
suits <- c("spades","hearts","diamonds","clubs")
deck  <- data.frame(
  face  = rep(faces, times = 4),
  suit  = rep(suits, each = 13),
  value = rep(1:13, times = 4)
)

nrow(deck); ncol(deck) # sirve para mostrar o numero de fileiras e colunas.
head(deck, 10) #o comando sirve para mostrar as primeras 10 fileiras.

# Mini-base municipal (dados simulados)
set.seed(2025)
municipios <- paste0("Mun_", sprintf("%02d", 1:10))
dados_munic <- data.frame(
  municipio        = municipios,
  gasto_saude_pc   = round(runif(10, 200, 1200), 2),
  taxa_evasao      = round(runif(10, 0.00, 0.20), 3),
  taxa_desemprego  = round(rnorm(10, 0.12, 0.03), 3)
)

#runif - todos tienen la posibilidad de ser elegidos 
#rnorm - dist normal media 0,12 y desvio padrao 0,03

head(dados_munic)
summary(dados_munic)

# ============================================================
# ===================== EXERCICIO 9 (10 pts) =================
# Selecao e filtros (HOPR cap. 4)
# ENTREGA: descreva os retornos e quantos municipios tem taxa_evasao > 0.10.

deck[1, ]
deck[c(1,3,5), c("face","suit")]
deck[-(1:48), ]

subset_hearts <- deck[ deck$suit == "hearts", ]    
nrow(subset_hearts)

evaz_alta <- dados_munic[ dados_munic$taxa_evasao > 0.10, ]
evaz_alta
nrow(evaz_alta)

# ============================================================
# ===================== EXERCICIO 10 (10 pts) ================
# Modificando valores e NA (HOPR cap. 5)
# ENTREGA: explique o efeito de na.rm = TRUE e quando usa-lo.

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
mean(dados_m2$taxa_evasao, na.rm=TRUE) # m????dia sem NA

# ============================================================
# ========== EXERCICIO 11 (OPCIONAL, at 10 pts) ============
# Fun????????es que \"guardam estado\" (HOPR cap. 6)
# ENTREGA: explique o conceito e de exemplo analogo em PP/CS.

setup <- function(deck_init) {
  DECK <- deck_init  # c????pia interna (estado)

  DEAL <- function() {
    # Devolve a primeira carta e atualiza o baralho interno removendo-a.
    card <- DECK[1, , drop = FALSE]
    DECK <<- DECK[-1, , drop = FALSE]
    return(card)
  }

  SHUFFLE <- function() {
    # Reembaralha o baralho interno
    idx <- sample(seq_len(nrow(deck_init)), size = nrow(deck_init))
    DECK <<- deck_init[idx, , drop = FALSE]
    invisible(NULL)
  }

  list(deal = DEAL, shuffle = SHUFFLE)
}

cards <- setup(deck)
cards$deal(); cards$deal(); cards$shuffle(); cards$deal()

# ============================================================
# ================= EXERCICIO 12 (15 pts) ====================
# Mini-projeto integrador: Sa??de
# ENTREGA: 2 histogramas, diferen??a de medias e interpreta????o (6-8 linhas).

set.seed(123)
pressao_saude <- function() {
  demanda <- sample(1:6, 1, TRUE)
  equipe  <- sample(1:6, 1, TRUE)
  insumos <- sample(1:6, 1, TRUE)
  demanda + equipe + insumos
}
prs <- replicate(10000, pressao_saude())
hist(prs, main = "Press??o no sistema de sa??de (simulada)", xlab = "??ndice")
mean(prs); sd(prs)

# Vi??s em demanda (favorece 6)
prob_demanda <- c(rep(1/8, 5), 3/8)
pressao_vies <- function() {
  demanda <- sample(1:6, 1, TRUE, prob = prob_demanda)
  equipe  <- sample(1:6, 1, TRUE)
  insumos <- sample(1:6, 1, TRUE)
  demanda + equipe + insumos
}
prs_bias <- replicate(10000, pressao_vies())
hist(prs_bias, main = "Press??o no sistema de sa??de (com vi??s)", xlab = "??ndice")
mean(prs_bias) - mean(prs)

# (Opcional) Salvar figuras:
# png(\"ex12_hist_semvies.png\", width = 900, height = 600); hist(prs); dev.off()
# png(\"ex12_hist_comvies.png\", width = 900, height = 600); hist(prs_bias); dev.off()

sessionInfo()
# ====================== FIM DO SCRIPT =======================