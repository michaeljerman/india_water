library(tidyverse)
library(lfe)
library(readstata13)

df.stp <- read.csv("data/stp_station_pairs.csv")

dat_dir <- "WorldBank_WaterQualityData_India/"

df.cpcb <- read.dta13(paste0(dat_dir, "cpcb_data_all.dta"))
df.cwc <- read.dta13(paste0(dat_dir, "cwc_data_all.dta"))

df.cpcb.bod <- df.cpcb %>%
    select(stncode, year, bod_mean) %>%
    mutate(stncode = gsub(" ", "_", stncode)) %>%
    rename(bod = bod_mean)

df.cwc.bod <- df.cwc %>%
    select(stncode, year, bodmgl) %>%
    mutate(stncode = gsub(" ", "_", stncode)) %>%
    rename(bod = bodmgl)

df.bod <- rbind(df.cpcb.bod, df.cwc.bod) %>%
    left_join(df.stp) %>%
    filter(!is.na(bod), !is.na(stp_distance)) %>%
    group_by(stncode, year) %>%
    summarize(bod = mean(bod),
              stp_index = stp_index[1],
              downstream = downstream[1],
              stp_distance = stp_distance[1],
              stp_year = stp_year[1]) %>%
    ungroup() %>%
    group_by(stp_index) %>%
    mutate(max_distance = max(stp_distance)) %>%
    filter(max_distance < 50000) %>%
    group_by(stp_index, year) %>%
    mutate(obs = n()) %>%
    filter(obs == 2) %>%
    mutate(downstream_bod = bod[downstream == T],
           upstream_bod = bod[downstream == F],
           bod_diff = downstream_bod - upstream_bod,
           log_diff = log(downstream_bod) - log(upstream_bod)) %>%
    ungroup() %>%
    select(year, stp_year, bod_diff, log_diff, stp_index) %>%
    unique() %>%
    mutate(post_stp = year >= stp_year,
           tau = year - stp_year)


lm1 <- felm(log_diff ~ post_stp | stp_index, data=df.bod)
summary(lm1)

lm2 <- felm(log_diff ~ post_stp + tau | stp_index, data=df.bod)
summary(lm2)

lm3 <- felm(log_diff ~ post_stp + tau + tau:post_stp | stp_index, data=df.bod)
summary(lm3)

lm5 <- felm(log_diff ~ factor(tau) | stp_index + year, data=df.bod)
summary(lm5)




#### COD
df.cpcb.cod <- df.cpcb %>%
    select(stncode, year, cod_mean) %>%
    mutate(stncode = gsub(" ", "_", stncode)) %>%
    rename(cod = cod_mean)

df.cwc.cod <- df.cwc %>%
    select(stncode, year, codmgl) %>%
    mutate(stncode = gsub(" ", "_", stncode)) %>%
    rename(cod = codmgl)

df.cod <- rbind(df.cpcb.cod, df.cwc.cod) %>%
    left_join(df.stp) %>%
    filter(!is.na(cod), !is.na(stp_distance)) %>%
    group_by(stncode, year) %>%
    summarize(cod = mean(cod),
              stp_index = stp_index[1],
              downstream = downstream[1],
              stp_distance = stp_distance[1],
              stp_year = stp_year[1]) %>%
    ungroup() %>%
    group_by(stp_index) %>%
    mutate(max_distance = max(stp_distance)) %>%
    filter(max_distance < 50000) %>%
    group_by(stp_index, year) %>%
    mutate(obs = n()) %>%
    filter(obs == 2) %>%
    mutate(downstream_cod = cod[downstream == T],
           upstream_cod = cod[downstream == F],
           cod_diff = downstream_cod - upstream_cod,
           log_diff = log(downstream_cod) - log(upstream_cod)) %>%
    ungroup() %>%
    select(year, stp_year, cod_diff, log_diff, stp_index) %>%
    unique() %>%
    mutate(post_stp = year >= stp_year,
           tau = year - stp_year)


lm1 <- felm(log_diff ~ post_stp | stp_index, data=df.cod)
summary(lm1)

lm2 <- felm(log_diff ~ post_stp + tau | stp_index, data=df.cod)
summary(lm2)

lm3 <- felm(log_diff ~ post_stp + tau + tau:post_stp | stp_index, data=df.cod)
summary(lm3)

lm5 <- felm(log_diff ~ factor(tau) | year, data=df.cod)
summary(lm5)




#### fcoli
df.cpcb.fcoli <- df.cpcb %>%
    mutate(fcoli = log(fcoli_mean)) %>%    
    select(stncode, year, fcoli) %>%
    mutate(stncode = gsub(" ", "_", stncode))


df.cwc.fcoli <- df.cwc %>%
    mutate(fcoli = log(faecalmpn100ml)) %>%
    select(stncode, year, fcoli) %>%
    mutate(stncode = gsub(" ", "_", stncode)) 

df.fcoli <- rbind(df.cpcb.fcoli, df.cwc.fcoli) %>%
    left_join(df.stp) %>%
    filter(!is.na(fcoli), fcoli != -Inf, !is.na(stp_distance)) %>%
    group_by(stncode, year) %>%
    summarize(fcoli = mean(fcoli),
              stp_index = stp_index[1],
              downstream = downstream[1],
              stp_distance = stp_distance[1],
              stp_year = stp_year[1]) %>%
    ungroup() %>%
    group_by(stp_index) %>%
    mutate(max_distance = max(stp_distance)) %>%
    filter(max_distance < 50000) %>%
    group_by(stp_index, year) %>%
    mutate(obs = n()) %>%
    filter(obs == 2) %>%
    mutate(downstream_fcoli = fcoli[downstream == T],
           upstream_fcoli = fcoli[downstream == F],
           fcoli_diff = downstream_fcoli - upstream_fcoli) %>%
    ungroup() %>%
    select(year, stp_year, fcoli_diff, stp_index) %>%
    unique() %>%
    mutate(post_stp = year >= stp_year,
           tau = year - stp_year)


lm1 <- felm(fcoli_diff ~ post_stp | stp_index, data=df.fcoli)
summary(lm1)

lm2 <- felm(fcoli_diff ~ post_stp + tau | stp_index, data=df.fcoli)
summary(lm2)

lm3 <- felm(fcoli_diff ~ post_stp + tau + tau:post_stp | stp_index, data=df.fcoli)
summary(lm3)

lm5 <- felm(fcoli_diff ~ factor(tau) | year, data=df.fcoli)
summary(lm5)
