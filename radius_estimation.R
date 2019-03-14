library(tidyverse)
library(readstata13)
library(pbapply)
library(lfe)

df.rad <- read.csv("data/stp_stn_radius.csv") %>%
    mutate(stp_index = as.numeric(as.character(stp_index)),
           stp_year = as.numeric(as.character(stp_year))) %>% 
    filter(!is.na(stp_index)) 

dat_dir <- "WorldBank_WaterQualityData_India/"

df.cpcb <- read.dta13(paste0(dat_dir, "cpcb_data_all.dta")) %>%
    group_by(stncode, year) %>% 
    summarize(bod = mean(bod_mean),
              cod = mean(cod_mean),
              fcoli = mean(fcoli_mean),
              n02 = mean(nitrite_mean),
              n03 = mean(nitrate_mean)) %>%
    mutate(no2no3 = NA, ec1 = NA, ec2 = NA)

df.cwc <- read.dta13(paste0(dat_dir, "cwc_data_all.dta")) %>%
    mutate(stncode = gsub(" ", "_", stncode)) %>%
    group_by(stncode, year) %>% 
    summarize(bod = mean(bodmgl),
             cod = mean(codmgl),
             fcoli = mean(faecalmpn100ml),
             no2no3 = mean(no2no3mgnl),
             ec1 = mean(ec_genumhocm),
             ec2 = mean(ec_fldumhocm)) %>%
    mutate(no2 = NA, n03 = NA)

df.poll <- rbind(df.cpcb, df.cwc)

stp_vec <- unique(df.rad$stp_index)

stp_obs <- function(stp){
    min_year <- df.rad$stp_year[df.rad$stp_index == stp][1] - 5
    max_year <- df.rad$stp_year[df.rad$stp_index == stp][1] + 5

    df.out <- df.rad %>%
        filter(stp_index == stp) %>%
        left_join(df.poll) %>%
        filter(year >= min_year, year <= max_year) %>%
        mutate(tau = year - stp_year)
    return(df.out)
}

df.list <- pblapply(stp_vec, stp_obs, cl=3)

df <- do.call(rbind, df.list)

df.est <- df %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           post_stp = as.numeric(tau >= 0)*downstream,
           logbod = log(bod)*(bod>0),
           logcod = log(cod)*(cod>0),
           logfcoli = log(fcoli)*(fcoli>0),
           logec1 = log(ec1)*(ec1>0),
           logec2 = log(ec2)*(ec2>0),
           logno2no3 = log(no2no3)*(no2no3>0),
           stp_distance = as.numeric(as.character(stp_distance))) %>%
    filter(stp_distance < 10000)

lm.bod.1 <- felm(logbod ~ post_stp | stncode, data=df.est)
summary(lm.bod.1)

lm.bod.2 <- felm(logbod ~ post_stp + factor(stncode):tau | stncode,
    data=df.est)
summary(lm.bod.2)


lm.cod.1 <- felm(logcod ~ post_stp | stncode, data=df.est)
summary(lm.cod.1)

lm.cod.2 <- felm(logcod ~ post_stp | stncode + factor(stp_index):factor(tau),  
    data=df.est)
summary(lm.cod.2)


lm.fcoli.1 <- felm(logfcoli ~ post_stp | stncode, data=df.est)
summary(lm.fcoli.1)

lm.fcoli.2 <- felm(logfcoli ~ post_stp | stncode + factor(stp_index):factor(tau),  
    data=df.est)
summary(lm.fcoli.2)


lm.ec1.1 <- felm(logec1 ~ post_stp | stncode, data=df.est)
summary(lm.ec1.1)

lm.ec1.2 <- felm(logec1 ~ post_stp | stncode + factor(stp_index):factor(tau),  
    data=df.est)
summary(lm.ec1.2)

lm.ec2.1 <- felm(logec2 ~ post_stp | stncode, data=df.est)
summary(lm.ec2.1)

lm.ec2.2 <- felm(logec2 ~ post_stp | stncode + factor(stp_index):factor(tau),  
    data=df.est)
summary(lm.ec2.2)

lm.no2no3.1 <- felm(logno2no3 ~ post_stp | stncode, data=df.est)
summary(lm.no2no3.1)

lm.no2no3.2 <- felm(logno2no3 ~ post_stp | stncode + factor(stp_index):factor(tau),  
    data=df.est)
summary(lm.no2no3.2)
