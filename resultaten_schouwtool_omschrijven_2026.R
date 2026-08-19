#inladen export resultaten schouwtool & omschrijven naar een tabel die je in je slootplannen-document kunt plakken
#doel 2: monitoringsformulier maken voor input slootmodel - dit nog aanpassen zodat er mee info instaat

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
library(sf)

#invuldata
file_path = 'C:/Data/resultaten schouwtool/' 
file_name_UT = 'UT/schouw-collectief-lopikerwaard-2026.xlsx'
file_name_ZH = 'ZH/schouw-collectief-lopikerwaard-2026.xlsx'
resultaten_folder = 'C:/Users/Gebruiker/ANV Lopikerwaard/Communication site - DocumentenSharepoint/Projecten/HDSR/00012 Slootplannen/2026 en 2027/resultaten/'

#laad data
data_UT <- read_xlsx(path = paste0(file_path,file_name_UT))
data_ZH <- read_xlsx(path = paste0(file_path,file_name_ZH))
data <- rbind(data_UT,data_ZH)

#slootschoon data
baggeren = grepl("L12a", data$Beheerpakketcode, fixed=TRUE)
slootschonen = grepl("L12b", data$Beheerpakketcode, fixed=TRUE)
krabbescheer = grepl("L12c", data$Beheerpakketcode, fixed=TRUE)

data_sloten_selectie = data[slootschonen|krabbescheer,]
#data_sloten_selectie$'BEnummer' = as.numeric(data_sloten_selectie$`BE nummer`)

data_baggeren_selectie = data[baggeren,]
#data_baggeren_selectie$'BEnummer' = as.numeric(data_sloten_selectie$`BE nummer`)

#bijlage 1: inventarisatie baggeren
kolomnamen_baggeren <- c('ID','breedte [cm]','hoogte [cm]','doorzicht [cm]','diepte [cm]','bagger [cm]','verweekte bodem [cm]','startjaar','frequentie','opmerkingen')

data_baggeren = data.frame(
  data_baggeren_selectie[colnames(data_baggeren_selectie) == 'BE nummer'], #BE nummer
  data_baggeren_selectie[colnames(data_baggeren_selectie) == '2. Antwoord'], #breedte
  data_baggeren_selectie[colnames(data_baggeren_selectie) == '3. Antwoord'], #waterlijn-maaiveld
  data_baggeren_selectie[colnames(data_baggeren_selectie) == '4. Antwoord'], #doorzicht
  data_baggeren_selectie[colnames(data_baggeren_selectie) == '5. Antwoord'], #diepte waterkolom
  data_baggeren_selectie[colnames(data_baggeren_selectie) == '6. Antwoord'], #dikte baggerlaag
  data_baggeren_selectie[colnames(data_baggeren_selectie) == '7. Antwoord'], #dikte verweekte bodem
  data_baggeren_selectie[colnames(data_baggeren_selectie) == '8. Antwoord'], #startjaar
  data_baggeren_selectie[colnames(data_baggeren_selectie) == '9. Antwoord'], #frequentie
  data_baggeren_selectie[colnames(data_baggeren_selectie) == '10. Antwoord'] #opmerkingen
)

colnames(data_baggeren) = kolomnamen_baggeren

#bijlage 2: inventarisatie slootschonen -- check in schouwformulier welke vragen het zijn geworden
kolomnamen_slootschonen <- c('ID','grondsoort','moerasplanten [%]','drijvende planten [%]','onderwaterplanten [%]','FLAB/kroos [%]','talud','vertrapping','sloottype','kwaliteit oever','startjaar','frequentie','opmerkingen')

data_slootschonen = data.frame(
  data_sloten_selectie[colnames(data_sloten_selectie) == 'BE nummer'], #BE nummer
  data_sloten_selectie[colnames(data_sloten_selectie) == '1. Antwoord'], #grondsoort
  data_sloten_selectie[colnames(data_sloten_selectie) == '2. Antwoord'], #moerasplanten [%]
  data_sloten_selectie[colnames(data_sloten_selectie) == '3. Antwoord'], #drijvende planten [%]
  data_sloten_selectie[colnames(data_sloten_selectie) == '4. Antwoord'], #onderwaterplanten [%]
  data_sloten_selectie[colnames(data_sloten_selectie) == '5. Antwoord'], #FLAB/kroos [%]
  data_sloten_selectie[colnames(data_sloten_selectie) == '6. Antwoord'], #talud
  data_sloten_selectie[colnames(data_sloten_selectie) == '7. Antwoord'], #vertrapt
  data_sloten_selectie[colnames(data_sloten_selectie) == '8. Antwoord'], #sloottype
  data_sloten_selectie[colnames(data_sloten_selectie) == '9. Antwoord'], #kwaliteit oever
  data_sloten_selectie[colnames(data_sloten_selectie) == '10. Antwoord'], #startjaar
  data_sloten_selectie[colnames(data_sloten_selectie) == '11. Antwoord'], #frequentie
  data_sloten_selectie[colnames(data_sloten_selectie) == '12. Antwoord']  #opmerkingen
  
  
)

colnames(data_slootschonen) = kolomnamen_slootschonen

#schrijf tabel naar excel
write.csv(data_slootschonen, paste(resultaten_folder,'baggeren.xlsx',sep=''),  
           row.names = FALSE)

write.csv(data_baggeren, paste(resultaten_folder,'slootschonen.xlsx',sep=''),  
           row.names = FALSE)

#dataframe opschonen voor slotenplan
data_slootschonen = subset(data_slootschonen, select = -c(startjaar,frequentie,opmerkingen) )
data_baggeren = subset(data_baggeren, select = -c(startjaar,frequentie,opmerkingen) )

#select data van deelnemer
deelnemers = unique(data_sloten_selectie$Deelnemer)

for (deelnemer in deelnemers){
  
  #slootschonen
  deelnemer_slootschonen <- data_slootschonen$Deelnemer==deelnemer
  data_slootschonen_deelnemer = data_slootschonen[deelnemer_slootschonen,]
  
  #baggeren
  deelnemer_baggeren <- data_baggeren$Deelnemer==deelnemer
  data_baggeren_deelnemer = data_baggeren[deelnemer_baggeren,]
  
  
  
  #kort antwoorden in
  
  #begroeiing
  #oorspronkelijke_antwoorden_begroeiing <- c('Geen (0-1%)','Weinig (1-15%)','Duidelijk aanwezig (15-40%)','Plaatselijk veel (40-70%)','Veel (70-100%)')
  #nieuwe_antwoorden_begroeiing <- c('Geen','Weinig','Duidelijk aanwezig','Plaatselijk veel','Veel')
  
  #for (i in 1:length(oorspronkelijke_antwoorden_begroeiing)){
  #  data_baggeren$`begroeiing onder water [%]`[data_baggeren$`begroeiing onder water [%]`==oorspronkelijke_antwoorden_begroeiing[i]] <- nieuwe_antwoorden_begroeiing[i]
  #  data_baggeren$`begroeiing boven water [%]`[data_baggeren$`begroeiing boven water [%]`==oorspronkelijke_antwoorden_begroeiing[i]] <- nieuwe_antwoorden_begroeiing[i]
    
  #}
  
  #type sloot
  #oorspronkelijke_antwoorden_typesloot <- c("Type 1 Voedselarme tot matig voedselrijke sloot","Type 2 matig voedselrijke tot voedselrijke sloot","Type 3 voedselrijke tot zeer voedselrijke sloot","Type 4 dichtgegroeide sloot","Type 5 lege sloot zonder alg","Type 6 beschaduwde sloot","Type 7 sloot met steile afkalvende of holle oever")
  #nieuwe_antwoorden_typesloot <- c('1','2','3','4','5','6','7')
  
  #for (i in 1:length(oorspronkelijke_antwoorden_typesloot)){
  #  data_baggeren$`type sloot`[data_baggeren$`type sloot`==oorspronkelijke_antwoorden_typesloot[i]] <- nieuwe_antwoorden_typesloot[i]
  #  data_baggeren$`type sloot`[data_baggeren$`type sloot`==oorspronkelijke_antwoorden_typesloot[i]] <- nieuwe_antwoorden_typesloot[i]
    
  #}
  
  #schrijf tabel naar excel
   write.xlsx(data_slootschonen_deelnemer, paste(resultaten_folder,deelnemer,'.xlsx',sep=''), sheetName = "12b", 
             col.names = TRUE, row.names = FALSE, append = FALSE)
  
   write.xlsx(data_baggeren_deelnemer, paste(resultaten_folder,deelnemer,'.xlsx',sep=''), sheetName = "12a", 
             col.names = TRUE, row.names = FALSE, append = TRUE)
  

  
  
  #bijlage 2 inventarisatie slootschonen
  #kolomnamen_slootschonen <- c('BE nummer','botanische weiderand','breedte droge oever [m]','breedte natte oever NVO [m]','begroeiing natte oever','type natte oever')  #'beweiding',
  
  #data_slootschonen = data.frame(
  #  data_sloten[colnames(data_sloten) == 'BE nummer'], #BE nummer
  #  data_sloten[colnames(data_sloten) == '10. Antwoord'], #botanische weiderand
    #data_sloten[colnames(data_sloten) == '11. Antwoord'], #beweiding
  #  data_sloten[colnames(data_sloten) == '12. Antwoord'], #breedte droge oever
  #  data_sloten[colnames(data_sloten) == '13. Antwoord'], #breedte natte oever
  #  data_sloten[colnames(data_sloten) == '14. Antwoord'], #kwaliteit begroeiing natte oever
  #  data_sloten[colnames(data_sloten) == '15. Antwoord'] #type natte oever
    #rep('',length(data_sloten$`BE nummer`)) #frequentie sloot schonen
  #)
  
  #colnames(data_slootschonen) = kolomnamen_slootschonen
  
  
  #kwaliteitsniveau
  #oorspronkelijke_antwoorden_kwaliteitsniveau <- c("Kwaliteitsniveau laag","Kwaliteitsniveau basis","Kwaliteitsniveau hoog")
  #nieuwe_antwoorden_kwaliteitsniveau <- c("laag","basis","hoog")
  
  #for (i in 1:length(oorspronkelijke_antwoorden_kwaliteitsniveau)){
  #  data_slootschonen$`begroeiing natte oever`[data_slootschonen$`begroeiing natte oever`==oorspronkelijke_antwoorden_kwaliteitsniveau[i]] <- nieuwe_antwoorden_kwaliteitsniveau[i]
  #  data_slootschonen$`begroeiing natte oever`[data_slootschonen$`begroeiing natte oever`==oorspronkelijke_antwoorden_kwaliteitsniveau[i]] <- nieuwe_antwoorden_kwaliteitsniveau[i]
    
  #}
  
  #schrijf tabel naar excel
  #write.xlsx(data_slootschonen, paste(resultaten_folder,deelnemer,'.xlsx',sep=''), sheetName = "bijlage 2", 
  #           col.names = TRUE, row.names = FALSE, append = TRUE)
  
  
  #tabel 1: algemene kenmerken
  #kolomnamen_algemeen <- c('BE nummer','grondsoort','kwel','riooloverstort nabij','erfwater in sloot','beweiding','machine slootschonen','bijzonderheden') 
  
  #data_algemeen = data.frame(
  #  data_sloten[colnames(data_sloten) == 'BE nummer'], #BE nummer
  #  rep('',length(data_sloten$`BE nummer`)), #grondsoort
  #  rep('',length(data_sloten$`BE nummer`)), #kwel
  #  rep('',length(data_sloten$`BE nummer`)), #riooloverstort
   # rep('',length(data_sloten$`BE nummer`)), #afspoeling erfwater
  #  data_sloten[colnames(data_sloten) == '11. Antwoord'], #beweiding
   # rep('',length(data_sloten$`BE nummer`)), #machine slootschonen
  #  data_sloten[colnames(data_sloten) == '16. Antwoord'] #bijzonderheden
  #)
  
  #colnames(data_algemeen) = kolomnamen_algemeen
  
  #kort antwoorden in - beweiding
  #data_algemeen$`beweiding`[data_algemeen$`beweiding`=='Ja, zonder afrastering, maar met mobiele drinkbak'] <- 'Ja, met mobiele drinkbak'
  
  #schrijf tabel naar excel
  #write.xlsx(data_algemeen, paste(resultaten_folder,deelnemer,'.xlsx',sep=''), sheetName = "algemene kenmerken", 
  #           col.names = TRUE, row.names = FALSE, append = TRUE)
  
  
  print(deelnemer)
  
  
  
  #extra: notities
  
  
  #kolomnamen_opmerkingen <- c('BE nummer','breedte [m]','doorzicht [cm]','diepte [cm]','bagger [cm]','begroeiing onder water [%]','begroeiing boven water [%]','type sloot','botanische weiderand','beweiding','breedte droge oever','breedte natte oever','kwaliteit begroeiing natte oever','type natte oever')
  
  #data_opmerkingen = data.frame(
  #  data_sloten[colnames(data_sloten) == 'BE nummer'], #BE nummer
  #  data_sloten[colnames(data_sloten) == '3. Opmerking'], #breedte
  #  data_sloten[colnames(data_sloten) == '4. Opmerking'], #doorzicht
  #  data_sloten[colnames(data_sloten) == '5. Opmerking'], #diepte
  #  data_sloten[colnames(data_sloten) == '6. Opmerking'], #bagger
  #  data_sloten[colnames(data_sloten) == '7. Opmerking'], #begroeiing onder water
  #  data_sloten[colnames(data_sloten) == '8. Opmerking'], #begroeiing boven water
  #  data_sloten[colnames(data_sloten) == '9. Opmerking'], #type sloot
  #  data_sloten[colnames(data_sloten) == '10. Opmerking'], #botanische weiderand
  #  data_sloten[colnames(data_sloten) == '11. Opmerking'], #beweiding
  #  data_sloten[colnames(data_sloten) == '12. Opmerking'], #breedte droge oever
  #  data_sloten[colnames(data_sloten) == '13. Opmerking'], #breedte natte oever
  #  data_sloten[colnames(data_sloten) == '14. Opmerking'], #kwaliteit begroeiing natte oever
  #  data_sloten[colnames(data_sloten) == '15. Opmerking'] #type natte oever
  #)
  
  
  #colnames(data_opmerkingen) = kolomnamen_opmerkingen
  
  #schrijf tabel naar excel
#  write.xlsx(data_opmerkingen, paste(resultaten_folder,deelnemer,'.xlsx',sep=''), sheetName = "extra notities", 
#             col.names = TRUE, row.names = FALSE, append = TRUE)
  
  
}

