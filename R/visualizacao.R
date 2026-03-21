#' Visualizacao Inteligente de Dados
#'
#' Esta funcao padroniza os dados para tibble, identifica a natureza das variaveis
#' e escolhe o melhor grafico para diagnostico inicial, aplicando automaticamente
#' o tema e a paleta de cores do pacote.
#'
#' @param dados Um data frame, matrix ou tibble.
#' @param x Nome da variavel principal (string).
#' @param y Nome da variavel secundaria ou de agrupamento (opcional).
#' @param estilo_cor O estilo da paleta a ser aplicada (padrao: 'oceano').
#'
#' @return Um objeto ggplot2 com o diagnostico visual e estetico aplicado.
#' @import ggplot2
#' @importFrom dplyr as_tibble
#' @importFrom stats shapiro.test
#' @export
olhar_dados <- function(dados, x, y = NULL, estilo_cor = "oceano") {

  # 1. Padronizacao para Tibble
  dados <- dplyr::as_tibble(dados)

  # Validacao de seguranca
  if (!x %in% names(dados)) stop(paste("Variavel", x, "nao encontrada."))

  # 2. Verificacao de Tipo de Variavel
  is_x_num <- is.numeric(dados[[x]])

  # --- CASO 1: Analise Univariada ---
  if (is.null(y)) {
    if (is_x_num) {
      # Grafico de Distribuicao para Numericos
      p <- ggplot(dados, aes(x = .data[[x]])) +
        geom_histogram(aes(y = after_stat(density)),
                       fill = paleta_artigo(1, estilo = estilo_cor, visualizar = FALSE),
                       alpha = 0.6) +
        geom_density(color = "black", linewidth = 1) +
        labs(title = paste("Distribuicao de", x),
             subtitle = "Diagnostico: Histograma e Densidade")

      if (nrow(dados) <= 5000) {
        shapiro <- stats::shapiro.test(dados[[x]])
        status_norm <- ifelse(shapiro$p.value > 0.05, "Provavel Normalidade", "Provavel Assimetria")
        p <- p + labs(caption = paste0("Shapiro-Wilk: p = ", round(shapiro$p.value, 4), " (", status_norm, ")"))
      }
    } else {
      # Grafico de Barras para Categoricos
      n_cores <- length(unique(dados[[x]]))
      p <- ggplot(dados, aes(x = .data[[x]], fill = .data[[x]])) +
        geom_bar() +
        scale_fill_manual(values = paleta_artigo(n_cores, estilo = estilo_cor, visualizar = FALSE)) +
        labs(title = paste("Frequencia de", x),
             subtitle = "Contagem por categoria") +
        theme(legend.position = "none")
    }
  }

  # --- CASO 2: Analise Bivariada ---
  else {
    if (!y %in% names(dados)) stop(paste("Variavel", y, "nao encontrada."))
    is_y_num <- is.numeric(dados[[y]])

    if (is_x_num && is_y_num) {
      p <- ggplot(dados, aes(x = .data[[x]], y = .data[[y]])) +
        geom_point(alpha = 0.6, color = paleta_artigo(1, estilo = estilo_cor, visualizar = FALSE)) +
        geom_smooth(method = "lm", color = "red", se = TRUE) +
        geom_smooth(method = "loess", color = "blue", linetype = "dashed", se = FALSE) +
        labs(title = paste("Relacao entre", x, "e", y),
             subtitle = "Linha Vermelha: Tendencia Linear | Azul: Suavizada (LOESS)")
    } else {
      var_cat <- if(is_x_num) y else x
      var_num <- if(is_x_num) x else y
      n_cores <- length(unique(dados[[var_cat]]))

      p <- ggplot(dados, aes(x = .data[[var_cat]], y = .data[[var_num]], fill = .data[[var_cat]])) +
        geom_boxplot(alpha = 0.7, outlier.shape = NA) +
        geom_jitter(width = 0.1, alpha = 0.3) +
        scale_fill_manual(values = paleta_artigo(n_cores, estilo = estilo_cor, visualizar = FALSE)) +
        labs(title = paste("Comparacao de", var_num, "por", var_cat),
             subtitle = "Distribuicao dos grupos com sobreposicao de pontos (jitter)")
    }
  }

  return(p + tema_artigo())
}
