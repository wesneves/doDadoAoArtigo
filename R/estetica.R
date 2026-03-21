#' Tema Elegante para Publicacoes Cientificas
#'
#' Um tema minimalista e moderno baseado no theme_minimal, otimizado para
#' clareza em artigos cientificos e apresentacoes.
#'
#' @param base_size Tamanho base da fonte (padrao 12).
#' @param base_family Familia da fonte (padrao 'sans').
#'
#' @return Um objeto de tema do ggplot2.
#' @import ggplot2
#' @export
tema_artigo <- function(base_size = 12, base_family = "sans") {

  ggplot2::theme_minimal(base_size = base_size, base_family = base_family) %+replace%
    ggplot2::theme(
      # Titulos, Subtitulos e Legendas
      plot.title = ggplot2::element_text(
        face = "bold", size = 16, hjust = 0, margin = ggplot2::margin(b = 10)
      ),
      plot.subtitle = ggplot2::element_text(
        size = 11, color = "grey30", margin = ggplot2::margin(b = 15)
      ),
      plot.caption = ggplot2::element_text(
        size = 9, color = "grey50", face = "italic"
      ),

      # Painel e Grades (Grid lines)
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major.x = ggplot2::element_blank(), # Limpeza visual para series e barras
      panel.grid.major.y = ggplot2::element_line(color = "#e5e5e5", linewidth = 0.5),

      # Eixos e Linhas
      axis.line.x = ggplot2::element_line(color = "black", linewidth = 0.6),
      axis.title = ggplot2::element_text(face = "bold", size = 10),
      axis.text = ggplot2::element_text(color = "grey20"),

      # Legenda (Posicionamento estrategico)
      legend.position = "top",
      legend.justification = "left",
      legend.background = ggplot2::element_blank(),

      # Espacamento do Gráfico
      plot.margin = ggplot2::margin(20, 20, 20, 20)
    )
}
