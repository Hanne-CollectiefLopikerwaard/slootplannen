# -*- coding: utf-8 -*-
"""
Created on Mon Jul 21 08:09:55 2025

@author: Hanne
"""

#script om tabel met alle deelnemers op te knippen per deelnemer

#import packages
import pandas
import os

#invullen
jaar = "2025"

#
bestandslocatie = r"C:\Users\Gebruiker\ANV Lopikerwaard\Communication site - DocumentenSharepoint\zGIS\Slootplannen"
bestandslocatie_schonen = bestandslocatie+'/export_slootschonen_20250721.csv'
bestandslocatie_baggeren = bestandslocatie+'/export_baggeren_20250721.csv'

compleet_schonen = pandas.read_csv(bestandslocatie_schonen)
compleet_baggeren = pandas.read_csv(bestandslocatie_baggeren) 

compleet_schonen = compleet_schonen.dropna(subset=['DEELN_NAAM'])
compleet_baggeren = compleet_baggeren.dropna(subset=['DEELN_NAAM'])

headerlist_schonen = ['code','DEELN_NAAM','PAKKETNAAM','2025','2026','2027','2028','2029','2030']
headerlist_baggeren = ['ID','DEELN_NAAM','PAKKETNAAM','2025','2026','2027','2028','2029','2030']

selectie_schonen = compleet_schonen.reindex(columns = headerlist_schonen)
selectie_baggeren = compleet_baggeren.reindex(columns = headerlist_baggeren) 

selectie_schonen.reset_index(drop=True)
selectie_baggeren.reset_index(drop=True)

outputfolder = r"C:\Users\Gebruiker\ANV Lopikerwaard\Communication site - DocumentenSharepoint\Projecten\HDSR\Slootplannen\Deelnemers"
deelnemer_mappen = next(os.walk(outputfolder+"/"+jaar), (None, None, []))[1]
deelnemer_mappen = ['J.C. SMIT MAATSCHAP'] #tijdeljk

for deelnemer_map in deelnemer_mappen:
    print(deelnemer_map)
    deelnemer_df_schonen = selectie_schonen[selectie_schonen['DEELN_NAAM'].str.contains(deelnemer_map)]
    #deelnemer_df_schonen.to_excel(outputfolder+'\\'+deelnemer_map+'\\'+'invulformulier_slootschonen.xlsx',index=False)
    deelnemer_df_schonen.to_excel('C:\\Data\\tijdelijk\\'+'invulformulier_slootschonen.xlsx',index=False)
    
    
    #deelnemer_df_baggeren = selectie_baggeren[selectie_baggeren['DEELN_NAAM'].str.contains(deelnemer_map)]
    #deelnemer_df_baggeren.to_excel(outputfolder+'\\'+deelnemer_map+'\\'+'invulformulier_baggeren.xlsx',index=False)
    
    
    
    


