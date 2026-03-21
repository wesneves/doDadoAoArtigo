#' Curadoria Interativa de Dados Cientificos
#'
#' Esta funcao identifica duplicatas e valores ausentes (NAs), apresenta um
#' diagnostico detalhado e pergunta ao usuario como proceder com a limpeza.
#'
#' @param dados Um data frame ou tibble.
#'
#' @return Um tibble limpo conforme as escolhas do usuario.
#' @importFrom dplyr as_tibble select filter if_any everything distinct where
#' @importFrom tidyr drop_na
#' @export
limpar_dados <- function(dados) {

  # 1. Garantir que o formato seja um tibble moderno
  df <- dplyr::as_tibble(dados)
  n_inicial <- nrow(df)

  # 2. Padronizar Nomes
  names(df) <- names(df) |>
    iconv(from = "UTF-8", to = "ASCII//TRANSLIT") |>
    tolower() |>
    gsub(pattern = "[[:punct:] ]+", replacement = "_")

  # 3. Diagnostico Previo
  linhas_duplicadas <- which(duplicated(df) | duplicated(df, fromLast = TRUE))
  n_duplicados <- sum(duplicated(df))

  total_nas <- sum(is.na(df))
  resumo_na <- colSums(is.na(df))
  colunas_com_na <- resumo_na[resumo_na > 0]

  # --- APRESENTACAO DO DIAGNOSTICO ---
  cat("\n--- DIAGNOSTICO DE CURADORIA (doDadoAoArtigo) ---\n")
  cat("Linhas totais analisadas:", n_inicial, "\n")

  cat("\n[ DUPLICATAS ]\n")
  if(n_duplicados > 0) {
    cat("-> Encontradas", n_duplicados, "linhas duplicadas.\n")
    cat("-> Localizadas nos indices:", paste(linhas_duplicadas, collapse = ", "), "\n")
  } else {
    cat("-> Nenhuma duplicata encontrada.\n")
  }

  cat("\n[ VALORES AUSENTES (NAs) ]\n")
  if(total_nas > 0) {
    cat("-> Total de NAs no dataset:", total_nas, "\n")
    cat("-> Distribuicao por coluna:\n")
    print(colunas_com_na)
  } else {
    cat("-> Nenhum valor ausente encontrado.\n")
  }
  cat("------------------------------------------------------\n")

  # 4. INTERACAO LOGICA
  if(n_duplicados == 0 && total_nas == 0) {
    message("Seus dados ja estao limpos! Apenas os nomes das colunas foram padronizados.")
    return(df)
  }

  cat("\nComo voce deseja proceder com a limpeza?\n")
  cat("1. Remover apenas DUPLICADOS\n")
  cat("2. Remover apenas linhas com NAs\n")
  cat("3. Remover TUDO (Duplicados + NAs)\n")
  cat("4. Nao remover nada (Apenas padronizar nomes)\n")

  opcao <- readline(prompt = "Digite o numero da sua escolha: ")

  # 5. EXECUCAO DA ESCOLHA
  df_final <- df

  if (opcao == "1") {
    df_final <- dplyr::distinct(df)
    cat("\nSucesso: Duplicatas removidas.\n")
  } else if (opcao == "2") {
    df_final <- tidyr::drop_na(df)
    cat("\nSucesso: Linhas com NAs removidas.\n")
  } else if (opcao == "3") {
    df_final <- df |> dplyr::distinct() |> tidyr::drop_na()
    cat("\nSucesso: Limpeza total realizada.\n")
  } else {
    cat("\nNenhum registro foi excluido.\n")
  }

  cat("Linhas finais disponiveis:", nrow(df_final), "\n")
  cat("------------------------------------------------------\n\n")

  return(df_final)
}
