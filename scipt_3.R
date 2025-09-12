#activating repositories----
setRepositories()
#installing packages----
install.packages("readxl", dependencies = TRUE)
library(readxl)
install.packages("tidyverse", dependencies = TRUE)
library("tidyverse")
install.packages("writexl", dependencies = TRUE) #already covered
library("writexl")
#importing data from xl----
write_xlsx(iris, "iris_dataset.xlsx")
#data transformation----
dplyr::tbl_df(iris) %>% print(n=20) 
tibble::as_tibble(iris)
dplyr::glimpse(iris)
#pipe operator = ctrl+shift+m #short key for pipe operator
summary(iris)
avg <- mean
iris%>%
  group_by(Species)%>%
  summarise(avg= mean(Sepal.Width))%>%
  arrange(avg)
iris%>%
  group_by(Species)%>%
  summarise(avg= mean(Sepal.Width))%>%
  arrange(desc(avg)) #to arrange averages in desc order 
#using nycflights13 data----
install.packages("nycflights13", dependencies = TRUE)
library("nycflights13")
nycflights13::flights
df <- flights
View(df)
write_xlsx(nycflights13::flights,"nycflights13.xlsx")
summary(df)
glimpse(df)



