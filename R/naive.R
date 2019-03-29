library(tidyverse)
library(readstata13)
library(geosphere) # for haversine distance
library(pbapply)
library(lfe)
library(stargazer)


dat_dir <- "WorldBank_WaterQualityData_India/"

df.cpcb <- read.dta13(paste0(dat_dir, "cpcb_data_all.dta")) %>%
    group_by(stncode, year) %>% 
    summarize(bod = mean(bod_mean),
              cod = mean(cod_mean),
              fcoli = mean(fcoli_mean),
              no2no3 = mean(nitratenitriten_mean),
              ec = mean(cond_mean),
              nh3 = mean(ammonitro_mean),
              lat = latitude_final[1],
              long = longitude_final[1])


df.cwc <- read.dta13(paste0(dat_dir, "cwc_data_all.dta")) %>%
    mutate(stncode = gsub(" ", "_", stncode)) %>%
    group_by(stncode, year) %>% 
    summarize(bod = mean(bodmgl),
             cod = mean(codmgl),
             fcoli = mean(faecalmpn100ml),
             no2no3 = mean(no2no3mgnl),
             ec = mean(ec_genumhocm),
             nh3 = mean(nh3mgnl),
             lat = latitude_final[1],
             long = longitude_final[1])

df.poll <- rbind(df.cpcb, df.cwc) %>%
    mutate(treated_5k = 0,
           upSTP_5k = 0,
           treated_10k = 0,
           upSTP_10k = 0,
           treated_20k = 0,
           upSTP_20k = 0)
           
   

df.stp <- read.csv("data/stp_clean.csv") %>%
    filter(!is.na(long), !is.na(lat), !is.na(year)) %>% 
    rename(stp_index = index) %>%
    group_by(stp_index) %>%
    summarize(year = year[1],
              lat = lat[1],
              long = long[1])
              

df.stn_stp <- read.csv("data/stn_plants.csv")

for (i in 1:length(df.stp$stp_index)){
    stp <- df.stp$stp_index[i]
    stp_longlat <- df.stp[df.stp$stp_index==stp, c("long", "lat")]
    year <- df.stp$year[i]
    down_stns <- df.stn_stp$stncode[df.stn_stp$stp_index == stp]

    df.downstream <- df.poll %>%
        filter(stncode %in% down_stns) %>%
        group_by(stncode) %>%
        summarize(lat = lat[1], long = long[1]) 
    
    if (dim(df.downstream)[1] > 0){
        df.downstream$distance <- distHaversine(stp_longlat,
                                                df.downstream[,c(3,2)])
        df.downstream$stp_year <- year

        for (k in 1:length(df.downstream$stncode)){
            stn <- df.downstream$stncode[k]
            y <- df.downstream$stp_year
            if (df.downstream$distance[k] < 5000){
                df.poll$treated_5k[df.poll$stncode == stn] <- 1
                df.poll$upSTP_5k[df.poll$stncode == stn & df.poll$year >= y] <- 1
            }
            if (df.downstream$distance[k] < 10000){
                df.poll$treated_10k[df.poll$stncode == stn] <- 1
                df.poll$upSTP_10k[df.poll$stncode == stn & df.poll$year >= y] <- 1
            }
            if (df.downstream$distance[k] < 20000){
                df.poll$treated_20k[df.poll$stncode == stn] <- 1
                df.poll$upSTP_20k[df.poll$stncode == stn & df.poll$year >= y] <- 1
            }
        }
    }
    print(paste0(i, " of ", length(df.stp$stp_index)))
}

write.csv(df.poll, "data/naive.csv", row.names=F)



