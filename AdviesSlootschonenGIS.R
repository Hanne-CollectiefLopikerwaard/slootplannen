##Advies slootschonen samenvoegen met beheershapefile, zodat er plaatjes van gemaakt kunnen worden in GIS

#maak werkomgeving schoon
rm(list=ls())

#laad packages
#install.packages("dplyr") 
#library(dplyr)
#install.packages("sf")
library(sf)
#install.packages('lubridate')
#library(lubridate)
#install.packages('ggplot2')
#library(ggplot2)
#install.packages('gridExtra')
#library(gridExtra)
#install.packages('stringr')
#library(stringr)


#invuldata
folder = "C:/Data/slootplannen/verwerking resultaten"
shapefile_naam = 'ecologisch_slootschonen_71'
invulformulier_naam = 'invulformulier_slootschonen_gaikhorst.csv'

#1. lees shapefile met alle slootplannen in
shapefile <- st_read(dsn = folder, layer = shapefile_naam)

#2. lees ingevuld formulier in
invulformulier = read.csv(paste0(folder,'/',invulformulier_naam),sep=";")

#gooi overlappende kolommen weg
# exclude variables v1, v2, v3
overlap <- names(invulformulier) %in% c("DEELN_NAAM", "PAKKETNAAM")
invulformulier <- invulformulier[!overlap]

#3. voeg formulier samen met shapefile, alleen voor waardes van het formulier
shapefile_metadvies <-merge(shapefile,invulformulier, by="code") #

#4. schrijf weg als shapefile
st_write(shapefile_metadvies, paste0(folder,'/slootschonen_advies2.shp'),append=FALSE) #misschien append op TRUE zetten?




