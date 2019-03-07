library(tidyverse)
library(lfe)

df.stp <- read.csv("data/stp_station_pairs.csv")

dat_dir <- "WorldBank_WaterQualityData_India/"

df.cpcb <- read.dta13(paste0(dat_dir, "cpcb_data_all.dta"))
df.cwc <- read.dta13(paste0(dat_dir, "cwc_data_all.dta"))
