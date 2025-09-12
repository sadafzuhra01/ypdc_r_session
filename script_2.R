#to activate repositories----
setRepositories()
#to ploting using ggplot2----
install.packages("readxl", dependencies=TRUE)
library(readxl)
install.packages("tidyverse", dependencies = TRUE)
library(tidyverse)
install.packages("ggplot2", dependencies =TRUE)
library(ggplot2)

data("iris")
ggplot(data=iris, mapping = aes(x=Sepal.Length, y=Petal.Length ))+geom_point()
ggplot(data=iris, mapping = aes(x=Sepal.Length, y=Petal.Length, col= Species))+geom_point()
ggplot(data=iris, mapping = aes(x=Sepal.Length, y=Petal.Length, col= Species))+
  geom_point(size=4)+theme_classic()
ggplot(data=iris, mapping = aes(x=Sepal.Length, y=Petal.Length, col= Species))+
  geom_point(size=4)+theme_classic()+labs(title = "YPDC's second plot", x="Sepal length",y="Petal length" )+
  facet_wrap(~Species)

p <- ggplot(data=iris, mapping = aes(x=Sepal.Length, y=Petal.Length, col= Species))+
  geom_point(size=4)+theme_classic()+labs(title = "YPDC's second plot", x="Sepal length",y="Petal length" )+
  facet_wrap(~Species)+geom_line()

#pdf mein save krnyb ka trika 
ggsave("YPDC 4 plot.pdf", plot= p, width = 8, height = 11, unit= "in" )

#png mn save krny ka trika 
ggsave("YPDC 5 plot.png", plot= p, width = 8, height = 11, unit= "in", dpi = 300 )

m <- p







