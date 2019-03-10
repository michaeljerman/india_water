library(tidyverse)
library(lfe)
library(readstata13)

df.stp <- read.csv("data/stp_station_pairs.csv")

dat_dir <- "WorldBank_WaterQualityData_India/"

df.cpcb <- read.dta13(paste0(dat_dir, "cpcb_data_all.dta"))
df.cwc <- read.dta13(paste0(dat_dir, "cwc_data_all.dta"))

summary(df.cpcb$bod_max)
summary(df.cwc$bodmgl)

df.cpcb.bod <- df.cpcb %>%
    select(stncode, year, bod_mean) %>%
    rename(bod = bod_mean)

df.cwc.bod <- df.cwc %>%
    select(stncode, year, bodmgl) %>%
    rename(bod = bodmgl)

df.bod <- rbind(df.cpcb.bod, df.cwc.bod) %>%
    left_join(df.stp) %>%
    filter(!is.na(stp_distance)) %>%
    group_by(stp_index, year) %>%
    mutate(obs = n()) %>%
    filter(obs == 2) 

    
    
