#activating repositories----
setRepositories()
#installing pakages----
install.packages("readxl",dependencies =TRUE )
install.packages("tidyverse",dependencies = TRUE)
install.packages("writexl",dependencies = TRUE)
library(readxl)
library(tidyverse)
library(writexl)
#importing data from xl----
write_xlsx(iris,"iris_dataset.xlsx")
#data tranformation----
dplyr::tbl_df(iris)
tibble::as_tibble()
dplyr::glimpse(iris)
