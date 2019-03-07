library(tidyverse)
library(readstata13)
library(geosphere) # for haversine distance

dat_dir <- "WorldBank_WaterQualityData_India/"

df.cpcb <- read.dta13(paste0(dat_dir, "cpcb_data_all.dta"))
df.cwc <- read.dta13(paste0(dat_dir, "cwc_data_all.dta"))

df.stp <- read.csv("data/stp_clean.csv") %>%
    filter(!is.na(long), !is.na(lat), !is.na(year)) %>% 
    rename(stp_index = index)

df.cpcb.yr <- df.cpcb %>%
    dplyr::select(stncode, latitude_final, longitude_final, year) %>%
    filter(!is.na(latitude_final), !is.na(latitude_final), !is.na(stncode)) %>%
    distinct()

df.cwc.yr <- df.cwc %>%
    dplyr::select(stncode, latitude_final, longitude_final, year) %>%
    filter(!is.na(latitude_final), !is.na(latitude_final), !is.na(stncode)) %>%
    distinct()


df.stn.all <- rbind(df.cpcb.yr, df.cwc.yr) %>%
    mutate(stncode = gsub(" ", "_", stncode)) %>%
    group_by(stncode) %>%
    summarize(max_year = max(year),
              min_year = min(year),
              long = longitude_final[1],
              lat = latitude_final[1]) 

df.stn_pairs <- read.csv("data/stn_pairs.csv")
df.stn_stp <- read.csv("data/stn_plants.csv")




df.list <- list()
list_ind <- 1
for (i in 1:length(df.stp$stp_index)){

    stp <- df.stp$stp_index[i]

    stp_lat <- df.stp$lat[i]
    stp_long <- df.stp$long[i]

    stp_year <- df.stp$year[i]

    down_stations <- df.stn_stp$stncode[df.stn_stp$stp_index == stp]
    df.down_stations <- df.stn.all %>% filter(stncode %in% down_stations)

    ## Pull downstream stations with observations one year before and one year after construction
    df.down_stations.1 <- df.down_stations %>%
        filter(min_year <= (stp_year - 1),
               max_year >= stp_year + 1) %>%
        mutate(stp_long = stp_long,
               stp_lat = stp_lat,
               stp_index = stp,
               downstream = T,
               stp_year = stp_year)

    if (dim(df.down_stations.1)[1] > 0){
        
        ## calculate distances
        df.down_stations.1$stp_distance <- sapply(1:dim(df.down_stations.1)[1], function(k){
            long = df.down_stations.1$long[k]
            lat = df.down_stations.1$lat[k]
            stp_long = df.down_stations.1$stp_long[k]
            stp_lat = df.down_stations.1$stp_lat[k]
            return(distHaversine(c(long, lat), c(stp_long, stp_lat)))
        })

        ## pull row with min distance
        min_ind <- which(df.down_stations.1$stp_distance == min(df.down_stations.1$stp_distance))[1]
        df.down_stn <- df.down_stations.1[min_ind,]

        ## Find upstream station
        down_stn <- df.down_stn$stncode

        stn_up_stations <- df.stn_pairs$up_station[df.stn_pairs$down_station == down_stn]

        up_stations <- stn_up_stations[!(stn_up_stations %in% down_stations) & !is.na(stn_up_stations)]

        df.up_stations <- df.stn.all %>% filter(stncode %in% up_stations)

        ## Pull upstream stations with observations one year before and one year after construction
        df.up_stations.1 <- df.up_stations %>%
            filter(min_year <= (stp_year - 1),
               max_year >= stp_year + 1) %>%
            mutate(stp_long = stp_long,
               stp_lat = stp_lat,
               stp_index = stp,
               downstream = F,
               stp_year = stp_year)

        if (dim(df.up_stations.1)[1] > 0){

            ## calculate distances
            df.up_stations.1$stp_distance <- sapply(1:dim(df.up_stations.1)[1], function(k){
                long = df.up_stations.1$long[k]
                lat = df.up_stations.1$lat[k]
                stp_long = df.up_stations.1$stp_long[k]
                stp_lat = df.up_stations.1$stp_lat[k]
                return(distHaversine(c(long, lat), c(stp_long, stp_lat)))
            })

            ## pull row with min distance
            min_ind <- which(df.up_stations.1$stp_distance == min(df.up_stations.1$stp_distance))[1]
            df.up_stn <- df.up_stations.1[min_ind,]

            df.pair <- rbind(df.down_stn, df.up_stn)

            df.list[[list_ind]] <- df.pair

            list_ind <- list_ind + 1
        }
    }
}


df.up_down_pairs <- do.call(rbind, df.list)

write.csv(df.up_down_pairs, "data/stp_station_pairs.csv", row.names=F)

    
