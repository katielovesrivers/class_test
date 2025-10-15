# setup script
packageLoad <-
  function(x) {
    for (i in 1:length(x)) {
      if (!x[i] %in% installed.packages()) {
        install.packages(x[i])
      }
      library(x[i], character.only = TRUE)
    }
  }

packages <- c("tidyverse", "palmerpenguins", "rmarkdown", "ggthemes", "RColorBrewer", "viridis", 
              "ggdark", "plotly", "patchwork", "lterdatasampler", "rstatix", "car", "dataRetrieval", "httr", "jsonlite")

# load in packages
packageLoad(packages)
