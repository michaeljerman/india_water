library(tidyverse)
library(readstata13)

dat_dir <- "WorldBank_WaterQualityData_India/"

df.cpcb <- read.dta13(paste0(dat_dir, "cpcb_data_all.dta"))
df.cwc <- read.dta13(paste0(dat_dir, "cwc_data_all.dta"))

df.stp <- read.csv("data/stp_clean.csv") %>%
    dplyr::select(index, long, lat) %>%
    filter(!is.na(long), !is.na(lat)) %>%
    rename(stp_index = index)

df.stn_pairs <- read.csv("data/stn_pairs.csv")
df.stn_stp <- read.csv("data/stn_plants.csv")

