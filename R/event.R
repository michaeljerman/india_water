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
              no2no3 = mean(nitratenitriten_mean),
              ec = mean(cond_mean),
              nh3 = mean(ammonitro_mean))


df.cwc <- read.dta13(paste0(dat_dir, "cwc_data_all.dta")) %>%
    mutate(stncode = gsub(" ", "_", stncode)) %>%
    group_by(stncode, year) %>% 
    summarize(bod = mean(bodmgl),
             cod = mean(codmgl),
             fcoli = mean(faecalmpn100ml),
             no2no3 = mean(no2no3mgnl),
             ec = mean(ec_genumhocm),
             nh3 = mean(nh3mgnl))

df.poll <- rbind(df.cpcb, df.cwc)



## Event studies

stp_vec <- unique(df.rad$stp_index)

stp_obs <- function(stp){
    min_year <- df.rad$stp_year[df.rad$stp_index == stp][1] - 6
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

dplot <- function(d, dat, poll){
    df.est <- dat %>% filter(stp_distance < d)
    lm.est <- felm(poll ~ factor(tau_d) |
                       stncode + factor(stp_index):factor(tau),
                   data=df.est)
    coef <- (lm.est$coefficients - lm.est$coefficients[5])[,1]
    df.gg <- data.frame(y = coef,
                        upper = coef + 1.96*lm.est$se,
                        lower = coef - 1.96*lm.est$se,
                        tau = seq(-5, 5))
    p <- ggplot(df.gg) +
        geom_point(aes(x = tau, y = coef)) +
        geom_errorbar(aes(x = tau, ymax = upper, ymin = lower)) +
        theme_classic() +
        labs(x="Years since construction",
             y="Log difference in downstream pollution \n relative to upstream pollution",
             title=paste0("Pollutant: ", poll),
             subtitle=paste0(d/1000, "km distance from STP")) +
        geom_hline(yintercept = 0, linetype = "dotted")

    return(p)
}

df.bod <- df %>%
    filter(!is.na(bod), bod > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(bod),
           stp_distance = as.numeric(as.character(stp_distance)))

p.bod.5 <- dplot(5000, df.bod, "BOD")
ggsave("bod_5km.png", p.bod.5, width=9.9, height=6, units="in")

p.bod.10 <- dplot(10000, df.bod, "BOD")
ggsave("bod_10km.png", p.bod.10, width=9.9, height=6, units="in")

p.bod.20 <- dplot(20000, df.bod, "BOD")
ggsave("bod_20km.png", p.bod.20, width=9.9, height=6, units="in")


df.cod <- df %>%
    filter(!is.na(cod), cod > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(cod),
           stp_distance = as.numeric(as.character(stp_distance)))

p.cod.5 <- dplot(5000, df.cod, "COD")
ggsave("cod_5km.png", p.cod.5, width=9.9, height=6, units="in")

p.cod.10 <- dplot(10000, df.cod, "COD")
ggsave("cod_10km.png", p.cod.10, width=9.9, height=6, units="in")

p.cod.20 <- dplot(20000, df.cod, "COD")
ggsave("cod_20km.png", p.cod.20, width=9.9, height=6, units="in")



df.fcoli <- df %>%
    filter(!is.na(fcoli), fcoli > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(fcoli),
           stp_distance = as.numeric(as.character(stp_distance)))

p.fcoli.5 <- dplot(5000, df.fcoli, "FCOLI")
ggsave("fcoli_5km.png", p.fcoli.5, width=9.9, height=6, units="in")

p.fcoli.10 <- dplot(10000, df.fcoli, "FCOLI")
ggsave("fcoli_10km.png", p.fcoli.10, width=9.9, height=6, units="in")

p.fcoli.20 <- dplot(20000, df.fcoli, "FCOLI")
ggsave("fcoli_20km.png", p.fcoli.20, width=9.9, height=6, units="in")



df.no2no3 <- df %>%
    filter(!is.na(no2no3), no2no3 > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(no2no3),
           stp_distance = as.numeric(as.character(stp_distance)))

p.no2no3.5 <- dplot(5000, df.no2no3, "NITRATE/NITRITE")
ggsave("no2no3_5km.png", p.no2no3.5, width=9.9, height=6, units="in")

p.no2no3.10 <- dplot(10000, df.no2no3, "NITRATE/NITRITE")
ggsave("no2no3_10km.png", p.no2no3.10, width=9.9, height=6, units="in")

p.no2no3.20 <- dplot(20000, df.no2no3, "NITRATE/NITRITE")
ggsave("no2no3_20km.png", p.no2no3.20, width=9.9, height=6, units="in")




df.ec <- df %>%
    filter(!is.na(ec), ec > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(ec),
           stp_distance = as.numeric(as.character(stp_distance)))

p.ec.5 <- dplot(5000, df.ec, "CONDUCTIVITY")
ggsave("ec_5km.png", p.ec.5, width=9.9, height=6, units="in")

p.ec.10 <- dplot(10000, df.ec, "CONDUCTIVITY")
ggsave("ec_10km.png", p.ec.10, width=9.9, height=6, units="in")

p.ec.20 <- dplot(20000, df.ec, "CONDUCTIVITY")
ggsave("ec_20km.png", p.ec.20, width=9.9, height=6, units="in")




df.nh3 <- df %>%
    filter(!is.na(nh3), nh3 > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(nh3),
           stp_distance = as.numeric(as.character(stp_distance)))

p.nh3.5 <- dplot(5000, df.nh3, "AMMONIA")
ggsave("nh3_5km.png", p.nh3.5, width=9.9, height=6, units="in")

p.nh3.10 <- dplot(10000, df.nh3, "AMMONIA")
ggsave("nh3_10km.png", p.nh3.10, width=9.9, height=6, units="in")

p.nh3.20 <- dplot(20000, df.nh3, "AMMONIA")
ggsave("nh3_20km.png", p.nh3.20, width=9.9, height=6, units="in")


## Time trends

ttplot <- function(d, dat, poll){
    df.est <- dat %>% filter(stp_distance < d)
    lm.est <- felm(poll ~ factor(tau_d) + tau:factor(stp_index) |
                       stncode,
                   data=df.est)
    coef <- lm.est$coefficients[1:11] - lm.est$coefficients[5]
    df.gg <- data.frame(y = coef,
                        upper = coef + 1.96*lm.est$se[1:11],
                        lower = coef - 1.96*lm.est$se[1:11],
                        tau = seq(-5, 5))
    p <- ggplot(df.gg) +
        geom_point(aes(x = tau, y = coef)) +
        geom_errorbar(aes(x = tau, ymax = upper, ymin = lower)) +
        theme_classic() +
        labs(x="Years since construction",
             y="Log difference in downstream pollution \n relative to upstream pollution",
             title=paste0("Pollutant: ", poll),
             subtitle=paste0(d/1000, "km distance from STP")) +
        geom_hline(yintercept = 0, linetype = "dotted")

    return(p)
}


df.bod <- df %>%
    filter(!is.na(bod), bod > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(bod),
           stp_distance = as.numeric(as.character(stp_distance)))

p.bod.5 <- ttplot(5000, df.bod, "BOD")
ggsave("bod_5km_tt.png", p.bod.5, width=9.9, height=6, units="in")

p.bod.10 <- ttplot(10000, df.bod, "BOD")
ggsave("bod_10km_tt.png", p.bod.10, width=9.9, height=6, units="in")

p.bod.20 <- ttplot(20000, df.bod, "BOD")
ggsave("bod_20km_tt.png", p.bod.20, width=9.9, height=6, units="in")


df.cod <- df %>%
    filter(!is.na(cod), cod > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(cod),
           stp_distance = as.numeric(as.character(stp_distance)))

p.cod.5 <- ttplot(5000, df.cod, "COD")
ggsave("cod_5km_tt.png", p.cod.5, width=9.9, height=6, units="in")

p.cod.10 <- ttplot(10000, df.cod, "COD")
ggsave("cod_10km_tt.png", p.cod.10, width=9.9, height=6, units="in")

p.cod.20 <- ttplot(20000, df.cod, "COD")
ggsave("cod_20km_tt.png", p.cod.20, width=9.9, height=6, units="in")



df.fcoli <- df %>%
    filter(!is.na(fcoli), fcoli > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(fcoli),
           stp_distance = as.numeric(as.character(stp_distance)))

p.fcoli.5 <- ttplot(5000, df.fcoli, "FCOLI")
ggsave("fcoli_5km_tt.png", p.fcoli.5, width=9.9, height=6, units="in")

p.fcoli.10 <- ttplot(10000, df.fcoli, "FCOLI")
ggsave("fcoli_10km_tt.png", p.fcoli.10, width=9.9, height=6, units="in")

p.fcoli.20 <- ttplot(20000, df.fcoli, "FCOLI")
ggsave("fcoli_20km_tt.png", p.fcoli.20, width=9.9, height=6, units="in")



df.no2no3 <- df %>%
    filter(!is.na(no2no3), no2no3 > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(no2no3),
           stp_distance = as.numeric(as.character(stp_distance)))

p.no2no3.5 <- ttplot(5000, df.no2no3, "NITRATE/NITRITE")
ggsave("no2no3_5km_tt.png", p.no2no3.5, width=9.9, height=6, units="in")

p.no2no3.10 <- ttplot(10000, df.no2no3, "NITRATE/NITRITE")
ggsave("no2no3_10km_tt.png", p.no2no3.10, width=9.9, height=6, units="in")

p.no2no3.20 <- ttplot(20000, df.no2no3, "NITRATE/NITRITE")
ggsave("no2no3_20km_tt.png", p.no2no3.20, width=9.9, height=6, units="in")




df.ec <- df %>%
    filter(!is.na(ec), ec > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(ec),
           stp_distance = as.numeric(as.character(stp_distance)))

p.ec.5 <- ttplot(5000, df.ec, "CONDUCTIVITY")
ggsave("ec_5km_tt.png", p.ec.5, width=9.9, height=6, units="in")

p.ec.10 <- ttplot(10000, df.ec, "CONDUCTIVITY")
ggsave("ec_10km_tt.png", p.ec.10, width=9.9, height=6, units="in")

p.ec.20 <- ttplot(20000, df.ec, "CONDUCTIVITY")
ggsave("ec_20km_tt.png", p.ec.20, width=9.9, height=6, units="in")




df.nh3 <- df %>%
    filter(!is.na(nh3), nh3 > 0) %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           tau_d = downstream*tau,
           poll = log(nh3),
           stp_distance = as.numeric(as.character(stp_distance)))

p.nh3.5 <- ttplot(5000, df.nh3, "AMMONIA")
ggsave("nh3_5km_tt.png", p.nh3.5, width=9.9, height=6, units="in")

p.nh3.10 <- ttplot(10000, df.nh3, "AMMONIA")
ggsave("nh3_10km_tt.png", p.nh3.10, width=9.9, height=6, units="in")

p.nh3.20 <- ttplot(20000, df.nh3, "AMMONIA")
ggsave("nh3_20km_tt.png", p.nh3.20, width=9.9, height=6, units="in")
