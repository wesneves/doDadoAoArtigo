
# doDadoAoArtigo

![](man/figures/logo.png)

O pacote **doDadoAoArtigo** é o “canivete suíço” desenvolvido para o
curso *Dos Dados ao Artigo: Análise Quantitativa no R*. Ele foi
desenhado para facilitar o fluxo de trabalho científico, desde a limpeza
de dados brutos até a exportação de figuras em alta resolução para
manuscritos.

## 🚀 Instalação

Você pode instalar a versão de desenvolvimento do GitHub com:

``` r
# install.packages("remotes")
remotes::install_github("wesneves/doDadoAoArtigo")
```

## 🛠️ Funcionalidades Principais

O pacote organiza o fluxo de trabalho em 4 pilares:

1.  **Curadoria:** `limpar_dados()` para higienização de planilhas.

2.  **Visualização:** `olhar_dados()` para diagnóstico visual
    inteligente.

3.  **Estatística:** `tabela_resumo()` para gerar a “Tabela 1” do seu
    artigo.

4.  **Exportação:** `salvar_final()` para garantir 300 DPI e dimensões
    corretas.

## 📖 Exemplo de Uso

Veja como é simples sair de um dado bruto para um gráfico pronto para o
artigo:

``` r
library(doDadoAoArtigo)


# Criar o dataset de campo (Simulação de erro humano)
dados_campo <- iris

# Sujeira 1: Nomes com espaços e acentos (para testar a padronização)
names(dados_campo) <- c("Comprimento Sépala", "Largura Sépala", "Petal.Length", "Petal.Width", "Espécie")

# Sujeira 2: Criar duplicatas propositais
dados_campo[2, ] <- dados_campo[1, ]

# Sujeira 3: Adicionar Valores Ausentes (NAs)
# Vamos colocar NAs em 10 linhas aleatórias da primeira coluna
set.seed(123) # Para o exemplo ser replicável
linhas_na <- sample(1:nrow(dados_campo), 10)
dados_campo[linhas_na, 1] <- NA

# Sujeira 4: Adicionar um NA na coluna de Espécie (Fatorial)
dados_campo[50, 5] <- NA # Criando uma duplicata proposital

# Curadoria Interativa
# Escolha a opção '3' quando o R perguntar no console!
dados_v1 <- limpar_dados(dados_campo)

# Análise de Distribuição (Univariada)
# Usando a paleta 'cloro' para remeter a pigmentos
p1 <- olhar_dados(dados_v1, x = "comprimento_sepala", estilo_cor = "cloro")
print(p1)

# Comparação de Grupos (Bivariada)
# Usando a paleta 'abissal' para dar um tom oceânico sério
p2 <- olhar_dados(dados_v1, x = "especie", y = "petal_length", estilo_cor = "oceano")
print(p2)

# Bivariado Numérico vs Numérico (Correlação) ---
# Esperado: Pontos + Reta Vermelha (LM) + Linha Azul Tracejada (LOESS)
p3 <- olhar_dados(dados_v1, x = "comprimento_sepala", y = "petal_length")
print(p3)

# Tabela de Resumo para o Manuscrito
tabela_resultados <- tabela_resumo(dados_v1, "petal_length", especie)
print(tabela_resultados)

# Exportação Final (Pronto para a Revista)
salvar_final("Figura_01_Monografia.png", plot = p3, largura = 15, altura = 10)
```

## 🎓 Créditos

Desenvolvido por **Wesley de Oliveira Neves**
