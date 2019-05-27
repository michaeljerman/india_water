library(tidyverse)
library(readstata13)
library(geosphere)
library(pbapply)
library(lfe)

cities <- read.csv("~/india_water/data/cities_capacity.csv")

dat_dir <- "WorldBank_WaterQualityData_India/"

df.cpcb <- read.dta13(paste0(dat_dir, "cpcb_data_all.dta"))
df.cwc <- read.dta13(paste0(dat_dir, "cwc_data_all.dta"))

df.cpcb.coord <- df.cpcb %>%
    dplyr::select(stncode, latitude_final, longitude_final) %>%
    filter(!is.na(latitude_final), !is.na(latitude_final), !is.na(stncode)) %>%
    distinct()

df.cwc.coord <- df.cwc %>%
    dplyr::select(stncode, latitude_final, longitude_final) %>%
    filter(!is.na(latitude_final), !is.na(latitude_final), !is.na(stncode)) %>%
    distinct()

df.stn.all <- rbind(df.cpcb.coord, df.cwc.coord) %>%
    mutate(stncode = gsub(" ", "_", stncode)) %>%
    group_by(stncode) %>%
    summarize(long = longitude_final[1],
              lat = latitude_final[1])

stn.mat <- as.matrix(df.stn.all[,2:3])

city_vec <- unique(cities$city)

city_radius <- function(city){
    city_longlat <- cities[cities$city==city, c("long", "lat")]
    city_coord <- c(city_longlat$long, city_longlat$lat)

    distances <- distHaversine(city_coord, stn.mat)

    city.radius <- df.stn.all$stncode[which(distances < d)]

    dist_vec <- distances[which(distances < d)]

    if (length(dist_vec) > 0){
        city_df <- data.frame(stncode = city.radius,
                              city_index = city,
                              city_distance = dist_vec)
    } else {
        city_df <- data.frame(stncode = NA,
                              city_index = city,
                              city_distance = NA)
    }
    return(city_df)
}

d <- 50000 # radius
radius.list <- pblapply(city_vec, city_radius, cl = 1)
df.radius <- do.call(rbind, radius.list)

## write.csv(df.radius, "data/city_stn_radius.csv", row.names=F)

df.cpcb.dat <- df.cpcb %>%
    group_by(stncode, year) %>% 
    summarize(bod = mean(bod_mean),
              cod = mean(cod_mean),
              fcoli = mean(fcoli_mean),
              no2no3 = mean(nitratenitriten_mean),
              ec = mean(cond_mean),
              nh3 = mean(ammonitro_mean))

df.cwc.dat <- df.cwc %>%
    mutate(stncode = gsub(" ", "_", stncode)) %>%
    group_by(stncode, year) %>% 
    summarize(bod = mean(bodmgl),
             cod = mean(codmgl),
             fcoli = mean(faecalmpn100ml),
             no2no3 = mean(no2no3mgnl),
             ec = mean(ec_genumhocm),
             nh3 = mean(nh3mgnl))

df.poll <- rbind(df.cpcb.dat, df.cwc.dat)

city_vec <- unique(df.radius$city_index)

city_obs <- function(city){
    city_gen <- cities$generation[cities$city == city]
    cap_85 <- cities$gap1_cap[cities$city == city]
    cap_93 <- cities$yap1_cap[cities$city == city]
    cap_95 <- cities$nrcp_cap[cities$city == city]
    cap_04 <- cities$yap2_cap[cities$city == city]
    treat_85 <- cap_85/city_gen
    treat_93 <- cap_93/city_gen + treat_85
    treat_95 <- cap_95/city_gen + treat_93
    treat_04 <- cap_04/city_gen + treat_95
    df.out <- df.radius %>%
        filter(city_index == city) %>%
        left_join(df.poll) %>%
        mutate(treat_pct = 0)
    df.out$treat_pct[df.out$year >= 1985] <- treat_85
    df.out$treat_pct[df.out$year >= 1993] <- treat_93
    df.out$treat_pct[df.out$year >= 1995] <- treat_95
    df.out$treat_pct[df.out$year >= 2004] <- treat_04
    return(df.out)
}

df.list <- pblapply(city_vec, city_obs, cl=1)

df <- do.call(rbind, df.list)

lm1 <- felm(log(bod) ~ treat_pct + year:stncode  |
                stncode, data=df[df$bod > 0 & df$city_distance < 10000,])
summary(lm1)

ggplot(df[df$city_index == "Asansol",]) + 
    geom_line(aes(x = year, y = log(fcoli), color=stncode))

codes <- df[df$city_index == "Asansol","stncode"] %>%
    unique()

df.cpcb$pop_urban[df.cpcb$stncode %in% codes]

