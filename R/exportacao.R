#' Salvar Grafico para Publicacao (Alta Resolucao)
#'
#' Um wrapper para ggsave que fixa a resolucao em 300 DPI e padroniza as
#' dimensoes em centimetros, ideal para manuscritos cientificos.
#'
#' @param nome_arquivo Nome do arquivo com extensao (ex: 'figura1.png', 'figura1.pdf').
#' @param plot O objeto de grafico (padrao e o último plot gerado).
#' @param largura Largura da imagem em cm (padrao 16, largura de uma pagina A4 com margens).
#' @param altura Altura da imagem em cm (padrao 12).
#' @param ... Outros argumentos passados para ggplot2::ggsave().
#'
#' @return O arquivo salvo no diretorio de trabalho.
#' @importFrom ggplot2 ggsave last_plot
#' @export
salvar_final <- function(nome_arquivo, plot = ggplot2::last_plot(), largura = 16, altura = 12, ...) {

  # Validacao da extensao
  if (!grepl("\\.(png|pdf|tiff|jpg|jpeg)$", nome_arquivo, ignore.case = TRUE)) {
    warning("Extensao de arquivo nao reconhecida. Use .png, .pdf ou .tiff para melhor qualidade.")
  }

  ggplot2::ggsave(
    filename = nome_arquivo,
    plot = plot,
    width = largura,
    height = altura,
    units = "cm",
    dpi = 300, # Padrao ouro para publicacao
    ...
  )

  cat("\n--- Sucesso! ---\n")
  cat("Arquivo salvo:", nome_arquivo, "\n")
  cat("Dimensoes:", largura, "x", altura, "cm a 300 DPI\n")
  cat("----------------\n")
}
