# to activate repositories----
setRepositories()
# to install packages----
install.packages("readxl", dependencies=TRUE)
install.packages("tidyverse", dependencies =TRUE)
install.packages("ggplot2", dependencies =TRUE)
# to activate package----
library(ggplot2)
library(readxl)
library(tidyverse)
# basic practices
----
data("iris")
ggplot(data=iris, mapping = aes(x=Sepal.Length, y=Sepal.Width))+geom_point()

ggplot(data=iris, mapping = aes(x=Sepal.Length, y=Sepal.Width, col= Species))+geom_point()

#shughal mela
ggplot(data=iris, mapping = aes(x=Sepal.Length,
        y=Sepal.Width, shape = Species))+geom_point()

ggplot(data=iris, mapping = aes(x=Sepal.Length,
            y=Sepal.Width, col= Species))+geom_point(size=5)

ggplot(data=iris, mapping = aes(x=Sepal.Length,
    y=Sepal.Width, col= Species))+geom_point(size=5)+theme_classic()

ggplot(data=iris, mapping = aes(x=Sepal.Length,
   y=Sepal.Width, col= Species))+geom_point(size=5)+theme_classic()+ labs(title = "YPDC first plot",
           subtitle ="under mentorship programme", x= "Sepal Length", y="Sepal Width")

ggplot(data=iris, mapping = aes(x=Sepal.Length, y=Sepal.Width,
    col= Species))+geom_point(size=5)+theme_classic()+ labs(title = "YPDC first plot",
      subtitle ="under mentorship programme",
        x= "Sepal Length", y="Sepal Width")+facet_wrap(~Species)

ggplot(data=iris, mapping = aes(x=Sepal.Length, y=Sepal.Width,
  col= Species))+geom_point(size=5)+theme_classic()+ labs(title = "YPDC first plot",
     subtitle ="under mentorship programme",
       x= "Sepal Length", y="Sepal Width")+facet_wrap(~Species)+geom_line()+stat_ellipse(col="red")



