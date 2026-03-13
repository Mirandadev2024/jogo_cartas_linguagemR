# TODO: escolher quem começa pedindo (computador ou jogador) para tornar o jogo mais imprevisível e desafiador
# TODO: melhorar a interfácie gráfica

# Vetores básicos
naipes <- c("Copas", "Ouros", "Espadas", "Paus")
valores <- c("A", "2", "3", "4", "5", "6", "7", 
             "8", "9", "10", "J", "Q", "K") 

# Criando o data frame com todas as combinações
baralho <- expand.grid(
  naipe = naipes,
  valor = valores,
  stringsAsFactors = FALSE
)

# Adicionando coluna de trunfo
baralho$trunfo <- FALSE

# Adicionando índice
baralho$id <- 1:nrow(baralho)
baralho <- baralho[, c("id", "naipe", "valor", "trunfo")]

ordem_valores <- c("2","3","4","5","6","7",
                   "8","9","10","J","Q","K","A")

baralho$valor <- factor(
  baralho$valor,
  levels = ordem_valores,
  ordered = TRUE
)

sequencia_rodadas <- c(2,3,4,5,6,7,8,9,10,9,8,7,6,5,4,3,2)

rodada_da_vez <- 1
rodadas <- 1

trunfos_na_mesa <- FALSE
trunfo <- FALSE
pontos_jogador <- 0
pontos_computador <- 0
cartada <- 1
quem_comeca <- NULL

# função principal da rodada
rodada <- function(baralho){
  
  cartada <<- 1
  trunfos_na_mesa <<- FALSE
  trunfo <<- FALSE
  
  cat("Pontos do jogador: ", pontos_jogador)
  cat("\n")
  cat("Pontos do computador", pontos_computador)
  
  terminou <- contabiliza_rodadas()
  if(terminou){
    return()
  }
  
  baralho$trunfo <- baralho$naipe == trunfo
  
  n_cartas <- sequencia_rodadas[rodada_da_vez]
  
  ids <- sample(baralho$id,n_cartas*2)
  
  cartas_jogador <<- baralho[baralho$id %in% ids[1:n_cartas],]
  cartas_computador <<- baralho[baralho$id %in% ids[(n_cartas+1):(2*n_cartas)],]
  
  repeat{
    
    pedido_jogador <- suppressWarnings(
      as.integer(
        readline(
          paste0("Peça um valor entre 0 e ",
                 sequencia_rodadas[rodada_da_vez], ": ")
        )
      )
    )
    
    if (!is.na(pedido_jogador) &&
        pedido_jogador >= 0 &&
        pedido_jogador <= sequencia_rodadas[rodada_da_vez]) {
      break
    }
    
    cat("Valor inválido! Digite um número entre 0 e ",
        sequencia_rodadas[rodada_da_vez], "\n")
  }
  
  if(pedido_jogador && pedido_jogador>2){
    pedido_computador <- sample(
      0:sequencia_rodadas[rodada_da_vez-pedido_jogador + 2], 1
    )
  }else{
    pedido_computador <- sample(
      0:sequencia_rodadas[rodada_da_vez], 1
    )
  }
  
  cat("Pedido do computador: ", pedido_computador)
  cat("\n")
  pontos_rodada_vez_jogador <- 0
  pontos_rodada_vez_computador <- 0
  
  for(i in 1:sequencia_rodadas[rodada_da_vez]){
    Sys.sleep(10)
    cat("\014")
    
    quem_comeca <<- sample(c("computador","jogador"),1)
    
    if(quem_comeca == "jogador"){
      
      cartada_j <- cartada_jogador(trunfo)
      cartada_c <- cartada_computador(trunfo)
      
    } else {
      
      cartada_c <- cartada_computador(trunfo)
      cartada_j <- cartada_jogador(trunfo)
    }
    
    if(cartada_c > cartada_j){
      pontos_rodada_vez_computador <- pontos_rodada_vez_computador + 1
    } else {
      pontos_rodada_vez_jogador <- pontos_rodada_vez_jogador + 1
    }
    cartada <<- cartada + 1
  }
  
  if(pontos_rodada_vez_jogador != pedido_jogador){
    pontos_jogador <<- pontos_jogador - pedido_jogador
  } else {
    pontos_jogador <<- pontos_jogador + pedido_jogador
  }
  
  if(pontos_rodada_vez_computador != pedido_computador){
    pontos_computador <<- pontos_computador - pedido_computador
  } else {
    pontos_computador <<- pontos_computador + pedido_computador
  }
  
  rodada_da_vez <<- rodada_da_vez + 1
  rodadas <<- rodadas + 1
}

contabiliza_rodadas <- function(){
  
  if(rodadas > length(sequencia_rodadas)){
    return(TRUE)
  }
  
  return(FALSE)
}

calcula_vencedor_jogo <- function(){
  
  terminou <- contabiliza_rodadas()
  
  if(terminou){
    
    if(pontos_jogador > pontos_computador){
      print("O vencedor é você")
      
    } else if(pontos_jogador < pontos_computador){
      print("Você perdeu, tente outra vez!")
      
    } else {
      print("Empate")
    }
  }
  
  cat("Jogador:", pontos_jogador,
      "| Computador:", pontos_computador, "\n")
}

cartada_jogador <- function(trunfo){
  
  
  cat("Cartas do jogador:\n")
  print(cartas_jogador)
  
  if(trunfos_na_mesa == FALSE && cartada == 1 && quem_comeca == "jogador"){
    repeat{
      bota_trunfo <- toupper(
        readline("Trunfos na mesa? (S/N): ")
      )
      
      if(bota_trunfo %in% c("S","N")){
        break
      }
      cat("Pedido inválido. Digite S ou N\n")
    }
    if(bota_trunfo == "S"){
      trunfos_na_mesa <<- TRUE
      repeat{
        id_trunfo <<- as.integer(readline("Escolha a carta e o trunfo pelo id:"))
        carta <- cartas_jogador[
          cartas_jogador$id == id_trunfo,
        ]
        if(id_trunfo %in% cartas_jogador$id){
          break
        }
        cat("Pedido inválido. Escolha uma carta válida")
      }
      cat("A carta é: ", carta$naipe, as.character(carta$valor), "\n")
      trunfo <<- cartas_jogador$naipe[cartas_jogador$id == id_trunfo]
      cat("Trunfos na mesa. O trunfo é: \n")
      print(trunfo)
      cartas_jogador$trunfo <<- cartas_jogador$naipe == trunfo
      cartas_computador$trunfo <<- cartas_computador$naipe == trunfo
      cartas_jogador <<- cartas_jogador[
        cartas_jogador$id != id_trunfo,
      ]
      return(valora_carta(id_trunfo))
    }
    repeat{
      id_jogado <<- as.integer(readline("Escolha a carta pelo id:"))
      carta <- cartas_jogador[
        cartas_jogador$id == id_jogado,
      ]
      if(id_jogado %in% cartas_jogador$id){
        break
      }
      cat("Pedido inválido. Escolha uma carta válida \n")
    }
    cat("A carta é: ", carta$naipe, as.character(carta$valor), "\n")
    cartas_jogador <<- cartas_jogador[
      cartas_jogador$id != id_jogado,
    ]
    return(valora_carta(id_jogado))
  }
  
  tem_trunfo <- any(cartas_jogador$trunfo)
  
  if(trunfos_na_mesa == TRUE && tem_trunfo && cartada == 1){
    cartas_validas <- cartas_jogador[
      cartas_jogador$trunfo == TRUE,
    ]
  } else {
    cartas_validas <- cartas_jogador
  }
  
  cat("Cartas válidas:\n")
  print(cartas_validas)
  
  repeat{
    
    jogada_jogador <- as.integer(
      readline("Escolha o id de uma carta: ")
    )
    
    if(jogada_jogador %in% cartas_validas$id){
      break
    }
    
    cat("Carta inválida.\n")
  }
  
  id_jogado <- jogada_jogador
  
  carta <- cartas_jogador[
    cartas_jogador$id == id_jogado,
  ]
  
  cat("Carta jogada:", carta$naipe,
      as.character(carta$valor), "\n")
  
  cartas_jogador <<- cartas_jogador[
    cartas_jogador$id != id_jogado,
  ]
  
  return(valora_carta(id_jogado))
}

cartada_computador <- function(trunfo){
  
  if(trunfos_na_mesa){
    tem_trunfo <- any(cartas_computador$trunfo)
    
    if(trunfos_na_mesa == TRUE && tem_trunfo){
      cartas_validas <- cartas_computador[
        cartas_computador$trunfo == TRUE,
      ]
    } else {
      cartas_validas <- cartas_computador
    }
    cartas_validas <- cartas_computador
    idx <- sample(nrow(cartas_validas),1)
    jogada_computador <- cartas_validas[idx,]
    id_jogado <- jogada_computador$id
    cat("Carta jogada pelo computador:",
        jogada_computador$naipe,
        as.character(jogada_computador$valor), "\n")
    
    cartas_computador <<- cartas_computador[
      cartas_computador$id != id_jogado,
    ]
    return(valora_carta(id_jogado))
  }
  if(trunfos_na_mesa == FALSE && cartada == 1 && quem_comeca == "computador"){
    bota_trunfo <- sample(c("S", "N"), 1)
    if(bota_trunfo == "S"){
      trunfos_na_mesa <<- TRUE
      cartas_validas <- cartas_computador
      idx <- sample(nrow(cartas_validas),1)
      jogada_computador <- cartas_validas[idx,]
      id_jogado <- jogada_computador$id
      cat("Carta jogada pelo computador:",
          jogada_computador$naipe,
          as.character(jogada_computador$valor), "\n")
      trunfo <<- cartas_computador$naipe[cartas_computador$id == jogada_computador$id]
      cartas_computador <<- cartas_computador[
        cartas_computador$id != id_jogado,
      ]
      cartas_jogador$trunfo <<- cartas_jogador$naipe == trunfo
      cartas_computador$trunfo <<- cartas_computador$naipe == trunfo
      print("Trunfos na mesa")
      return(valora_carta(id_jogado))
    }
    cartas_validas <- cartas_computador
    idx <- sample(nrow(cartas_validas),1)
    jogada_computador <- cartas_validas[idx,]
    id_jogado <- jogada_computador$id
    cat("Carta jogada pelo computador:",
        jogada_computador$naipe,
        as.character(jogada_computador$valor), "\n")
    
    cartas_computador <<- cartas_computador[
      cartas_computador$id != id_jogado,
    ]
  }
  return(valora_carta(id_jogado))
}

valora_carta <- function(carta){
  
  baralho_ordenado <- baralho[
    order(baralho$trunfo,
          baralho$valor,
          decreasing = TRUE),
  ]
  
  return(which(baralho_ordenado$id == carta))
}

for(i in seq_along(sequencia_rodadas)){
  rodada(baralho)
  Sys.sleep(10)
  cat("\014")
  Sys.sleep(10)
}

calcula_vencedor_jogo()