#' Gerador de Paletas de Cores Cientificas
#'
#' Fornece paletas de cores de alto contraste, otimizadas para daltonismo
#' e prontas para publicacao, com visualizacao automatica no visor (estilo swatch).
#'
#' @encoding UTF-8
#' @param n Numero de cores desejadas.
#' @param estilo O estilo da paleta: 'oceano' (padrao), 'vibrante', 'suave', 'abissal', 'cloro', 'anomalia', 'universal' ou 'qualitativa'.
#' @param visualizar Logico. Se TRUE (padrao), plota as cores no visor do RStudio.
#' @param ... Outros argumentos passados para as funcoes de escala do ggplot2 (como name, breaks, labels).
#'
#' @return Um vetor de cores em hexadecimal (invisivel se visualizar = TRUE).
#' @importFrom grDevices colorRampPalette
#' @importFrom scales show_col
#' @import ggplot2
#' @export
paleta_artigo <- function(n, estilo = "oceano", visualizar = TRUE) {

  # Definicao de sementes de cores
  paletas <- list(
    # Estilos Originais
    oceano    = c("#08306B", "#008B8B", "#228B22", "#FFD700", "#CD5C5C"),
    vibrante  = c("#E41A1C", "#377EB8", "#4DAF4A", "#984EA3", "#FF7F00"),
    suave     = c("#A6CEE3", "#1F78B4", "#B2DF8A", "#33A02C", "#FB9A99"),

    # Novos Estilos Cientificos/Oceanograficos
    abissal   = c("#000814", "#001D3D", "#003566", "#00ABBD", "#80ED99"),
    cloro     = c("#F7FCF5", "#A1D99B", "#41AB5D", "#006D2C", "#00441B"),
    anomalia  = c("#053061", "#4393C3", "#F7F7F7", "#D6604D", "#67001D"),
    universal = c("#E69F00", "#56B4E9", "#009E73", "#F0E442", "#0072B2", "#D55E00", "#CC79A7"),
    qualitativa = c("#A6CEE3", "#1F78B4", "#B2DF8A", "#33A02C", "#FB9A99", "#E31A1C",
                    "#FDBF6F", "#FF7F00", "#CAB2D6", "#6A3D9A", "#FFFF99", "#B15928")
  )

  # Seleciona a paleta base
  cores_base <- paletas[[estilo]]
  if (is.null(cores_base)) {
    warning("Estilo nao encontrado. Usando estilo 'oceano'.")
    cores_base <- paletas[["oceano"]]
  }

  # Logica de Interpolacao
  if (n <= length(cores_base) && n > 0) {
    cores_finais <- cores_base[1:n]
  } else {
    cores_finais <- grDevices::colorRampPalette(cores_base)(n)
  }

  # Visualizacao no Visor
  if (visualizar) {
    scales::show_col(cores_finais, labels = TRUE, borders = "white")
  }

  return(invisible(cores_finais))
}

#' Escalas de Cores para ggplot2
#' @rdname paleta_artigo
#' @export
scale_color_artigo <- function(estilo = "oceano", ...) {
  ggplot2::discrete_scale("colour", "artigo", function(n) paleta_artigo(n, estilo, visualizar = FALSE), ...)
}

#' @rdname paleta_artigo
#' @export
scale_fill_artigo <- function(estilo = "oceano", ...) {
  ggplot2::discrete_scale("fill", "artigo", function(n) paleta_artigo(n, estilo, visualizar = FALSE), ...)
}

#' @rdname paleta_artigo
#' @export
cores_artigo <- paleta_artigo
