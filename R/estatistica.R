#' Tabela de Resumo Estatistico para Artigos
#'
#' Gera uma tabela com N, Media, Desvio Padrao, Erro Padrao e IC (95%)
#' agrupada por uma ou mais variaveis.
#'
#' @param dados Um data frame ou tibble.
#' @param variavel Nome da variavel numerica para resumir (string).
#' @param ... Variaveis de agrupamento (sem aspas, estilo tidyverse).
#' @param na.rm Logico. Remover NAs no calculo? Padrao TRUE.
#'
#' @return Um tibble formatado com o resumo estatistico.
#' @importFrom dplyr group_by summarise n mutate ungroup
#' @importFrom stats sd qt
#' @export
#'
tabela_resumo <- function(dados, variavel, ..., na.rm = TRUE) {

  # 1. Garantir que e um tibble
  df <- dplyr::as_tibble(dados)

  # 2. Agrupamento e Calculos
  resumo <- df |>
    dplyr::group_by(...) |>
    dplyr::summarise(
      n = dplyr::n(),
      media = mean(.data[[variavel]], na.rm = na.rm),
      desvio_padrao = stats::sd(.data[[variavel]], na.rm = na.rm),
      .groups = "drop"
    ) |>
    dplyr::mutate(
      erro_padrao = desvio_padrao / sqrt(n),
      # Calculo do IC 95% usando a distribuicao t de Student
      ic_95 = stats::qt(0.975, df = n - 1) * erro_padrao
    ) |>
    dplyr::ungroup()

  # --- RELATORIO NO CONSOLE ---
  cat("\n--- Tabela Gerada (doDadoAoArtigo) ---\n")
  cat("Variavel analisada:", variavel, "\n")
  cat("--------------------------------------\n\n")

  return(resumo)
}
