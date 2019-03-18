library(tidyverse)
library(readstata13)
library(pbapply)
library(lfe)
library(stargazer)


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

df.list <- pblapply(stp_vec, stp_obs, cl=8)

df <- do.call(rbind, df.list)

df.est <- df %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           post_stp = as.numeric(tau >= 0)*downstream,
           abod = asinh(bod),
           acod = asinh(cod),
           afcoli = asinh(fcoli),
           aec1 = asinh(ec1),
           aec2 = asinh(ec2),
           ano2no3 = asinh(no2no3),
           logbod = log(bod),
           logcod = log(cod),
           logfcoli = log(fcoli),
           logec1 = log(ec1),
           logec2 = log(ec2),
           logno2no3 = log(no2no3)           
           stp_distance = as.numeric(as.character(stp_distance))) %>%
    filter(stp_distance < 20000)

lm.bod.1 <- felm(abod ~ post_stp | stncode, data=df.est)

lm.bod.2 <- felm(abod ~ post_stp  + post_stp:tau + tau:factor(stp_index) | stncode,
    data=df.est)

stargazer(lm.bod.1, type="text")

lm.cod.1 <- felm(acod ~ post_stp | stncode, data=df.est)
summary(lm.cod.1)

lm.cod.2 <- felm(acod ~ post_stp + factor(stp_index):tau  | stncode,
    data=df.est)
summary(lm.cod.2)


lm.fcoli.1 <- felm(afcoli ~ post_stp | stncode, data=df.est)
summary(lm.fcoli.1)

lm.fcoli.2 <- felm(afcoli ~ post_stp | stncode + factor(stp_index):factor(tau),  
    data=df.est)
summary(lm.fcoli.2)


lm.ec1.1 <- felm(aec1 ~ post_stp | stncode, data=df.est)
summary(lm.ec1.1)

lm.ec1.2 <- felm(aec1 ~ post_stp | stncode + factor(stp_index):factor(tau),  
    data=df.est)
summary(lm.ec1.2)

lm.ec2.1 <- felm(aec2 ~ post_stp | stncode, data=df.est)
summary(lm.ec2.1)

lm.ec2.2 <- felm(aec2 ~ post_stp | stncode + factor(stp_index):factor(tau),  
    data=df.est)
summary(lm.ec2.2)

lm.no2no3.1 <- felm(ano2no3 ~ post_stp | stncode, data=df.est)
summary(lm.no2no3.1)

lm.no2no3.2 <- felm(ano2no3 ~ post_stp | stncode + factor(stp_index):factor(tau),  
    data=df.est)
summary(lm.no2no3.2)
