library(tidyverse)
library(readstata13)

dat_dir <- "WorldBank_WaterQualityData_India/"

df.cpcb <- read.dta13(paste0(dat_dir, "cpcb_data_all.dta"))
df.cwc <- read.dta13(paste0(dat_dir, "cwc_data_all.dta"))

df.stp <- read.csv("data/stp_clean.csv") %>%
    filter(!is.na(long), !is.na(lat), !is.na(year)) %>% 
    rename(stp_index = index)


df.stn.all <- rbind(df.cpcb.stn, df.cwc.stn) %>%
    mutate(stncode = gsub(" ", "_", stncode))

df.stn <- read.csv("data/stations_latlong")

df.stn_pairs <- read.csv("data/stn_pairs.csv")
df.stn_stp <- read.csv("data/stn_plants.csv")




i <- 1

stp <- df.stp$stp_index[i]

stp_lat <- df.stp$lat[i]
stp_long <- df.stp$long[i]

year <- df.stp$year[i]

down_stations <- df.stn_stp$stncode[df.stn_stp$stp_index == stp]

down_dists <- sapply(down_stations, function(stn){
    stn_lat <- df.stn
