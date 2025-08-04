#inladen export resultaten schouwtool & omschrijven naar een tabel die je in je slootplannen-document kunt plakken

#clean workspace
rm(list = ls())

#install packages
#install.packages("readxl")
library("readxl")
#install.packages("ggplot2")
library(ggplot2)
#install.packages("stringr")
library(stringr)
#install.packages("ggpubr")
library(ggpubr)
#install.packages("cowplot")
library(cowplot)
#install.packages("xlsx")
library("xlsx")

#invuldata
deelnemer = 'SPRUITHOEVE VOF'
file_path = "C:/Data/resultaten schouwtool/schouw-collectief-lopikerwaard-2025.xls"
#resultaten_folder = 'C:/Data/slootplannen/'
resultaten_folder = 'C:/Users/Gebruiker/ANV Lopikerwaard/Communication site - DocumentenSharepoint/Projecten/HDSR/Slootplannen/Deelnemers/2025/Schouwtool Resultaten/'

#laad data
data <- read_xlsx(path = file_path)

#slootschoon data
slootschonen = grepl("L12b", data$Beheerpakketcode, fixed=TRUE)
data_sloten_selectie = data[slootschonen,]

#select data van deelnemer
deelnemer_selectie = grepl(deelnemer[1],data_sloten_selectie$Deelnemer,fixed=TRUE)
data_sloten = data_sloten_selectie[deelnemer_selectie,]

#bijlage 1: inventarisatie baggeren
kolomnamen_baggeren <- c('BE nummer','breedte [m]','doorzicht [cm]','diepte [cm]','bagger [cm]','begroeiing onder water [%]','begroeiing boven water [%]','type sloot','bagger frequentie')

data_baggeren = data.frame(
  data_sloten[colnames(data_sloten) == 'BE nummer'], #BE nummer
  data_sloten[colnames(data_sloten) == '3. Antwoord'], #breedte
  data_sloten[colnames(data_sloten) == '4. Antwoord'], #doorzicht
  data_sloten[colnames(data_sloten) == '5. Antwoord'], #diepte
  data_sloten[colnames(data_sloten) == '6. Antwoord'], #bagger
  data_sloten[colnames(data_sloten) == '7. Antwoord'], #begroeiing onder water
  data_sloten[colnames(data_sloten) == '8. Antwoord'], #begroeiing boven water
  data_sloten[colnames(data_sloten) == '9. Antwoord'], #type sloot
  rep('',length(data_sloten$`BE nummer`))
)

colnames(data_baggeren) = kolomnamen_baggeren

#kort antwoorden in

#begroeiing
oorspronkelijke_antwoorden_begroeiing <- c('Geen (0-1%)','Weinig (1-15%)','Duidelijk aanwezig (15-40%)','Plaatselijk veel (40-70%)','Veel (70-100%)')
nieuwe_antwoorden_begroeiing <- c('Geen','Weinig','Duidelijk aanwezig','Plaatselijk veel','Veel')

for (i in 1:length(oorspronkelijke_antwoorden_begroeiing)){
  data_baggeren$`begroeiing onder water [%]`[data_baggeren$`begroeiing onder water [%]`==oorspronkelijke_antwoorden_begroeiing[i]] <- nieuwe_antwoorden_begroeiing[i]
  data_baggeren$`begroeiing boven water [%]`[data_baggeren$`begroeiing boven water [%]`==oorspronkelijke_antwoorden_begroeiing[i]] <- nieuwe_antwoorden_begroeiing[i]
  
}

#type sloot
oorspronkelijke_antwoorden_typesloot <- c("Type 1 Voedselarme tot matig voedselrijke sloot","Type 2 matig voedselrijke tot voedselrijke sloot","Type 3 voedselrijke tot zeer voedselrijke sloot","Type 4 dichtgegroeide sloot","Type 5 lege sloot zonder alg","Type 6 beschaduwde sloot","Type 7 sloot met steile afkalvende of holle oever")
nieuwe_antwoorden_typesloot <- c('1','2','3','4','5','6','7')

for (i in 1:length(oorspronkelijke_antwoorden_typesloot)){
  data_baggeren$`type sloot`[data_baggeren$`type sloot`==oorspronkelijke_antwoorden_typesloot[i]] <- nieuwe_antwoorden_typesloot[i]
  data_baggeren$`type sloot`[data_baggeren$`type sloot`==oorspronkelijke_antwoorden_typesloot[i]] <- nieuwe_antwoorden_typesloot[i]
  
}

#schrijf tabel naar excel
write.xlsx(data_baggeren, paste(resultaten_folder,deelnemer,'_baggeren.xlsx',sep=''), sheetName = "Sheet1", 
           col.names = TRUE, row.names = FALSE, append = FALSE)


#bijlage 2 inventarisatie slootschonen
kolomnamen_slootschonen <- c('BE nummer','botanische weiderand','beweiding','breedte droge oever [m]','breedte natte oever NVO [m]','begroeiing natte oever','frequentie sloot schonen')

data_slootschonen = data.frame(
  data_sloten[colnames(data_sloten) == 'BE nummer'], #BE nummer
  data_sloten[colnames(data_sloten) == '10. Antwoord'], #botanische weiderand
  data_sloten[colnames(data_sloten) == '11. Antwoord'], #beweiding
  data_sloten[colnames(data_sloten) == '12. Antwoord'], #breedte droge oever
  data_sloten[colnames(data_sloten) == '13. Antwoord'], #breedte natte oever
  data_sloten[colnames(data_sloten) == '14. Antwoord'], #kwaliteit begroeiing natte oever
  rep('',length(data_sloten$`BE nummer`)) #frequentie sloot schonen
)

colnames(data_slootschonen) = kolomnamen_slootschonen

#kort antwoorden in

#kwaliteitsniveau
oorspronkelijke_antwoorden_kwaliteitsniveau <- c("Kwaliteitsniveau laag","Kwaliteitsniveau basis","Kwaliteitsniveau hoog")
nieuwe_antwoorden_kwaliteitsniveau <- c("laag","basis","hoog")

for (i in 1:length(oorspronkelijke_antwoorden_kwaliteitsniveau)){
  data_slootschonen$`begroeiing natte oever`[data_slootschonen$`begroeiing natte oever`==oorspronkelijke_antwoorden_kwaliteitsniveau[i]] <- nieuwe_antwoorden_kwaliteitsniveau[i]
  data_slootschonen$`begroeiing natte oever`[data_slootschonen$`begroeiing natte oever`==oorspronkelijke_antwoorden_kwaliteitsniveau[i]] <- nieuwe_antwoorden_kwaliteitsniveau[i]
  
}

#schrijf tabel naar excel
write.xlsx(data_slootschonen, paste(resultaten_folder,deelnemer,'_slootschonen.xlsx',sep=''), sheetName = "Sheet1", 
           col.names = TRUE, row.names = FALSE, append = FALSE)

