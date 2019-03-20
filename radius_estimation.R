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
           logbod = log(bod)*(bod>0),
           logcod = log(cod)*(cod>0),
           logfcoli = log(fcoli)*(fcoli>0),
           logec1 = log(ec1)*(ec1>0),
           logec2 = log(ec2)*(ec2>0),
           logno2no3 = log(no2no3)*(no2no3>0),           
           stp_distance = as.numeric(as.character(stp_distance))) %>%
    filter(stp_distance < 20000)

lm.bod.1 <- felm(logbod ~ post_stp | stncode, data=df.est)
lm.cod.1 <- felm(logcod ~ post_stp | stncode, data=df.est)
lm.fcoli.1 <- felm(logfcoli ~ post_stp | stncode, data=df.est)
lm.ec1.1 <- felm(logec1 ~ post_stp | stncode, data=df.est)
lm.no2no3.1 <- felm(logno2no3 ~ post_stp | stncode, data=df.est)



lm.bod.1a <- felm(logbod ~ post_stp + downstream:tau + post_stp:tau | stncode, data=df.est)
lm.cod.1a <- felm(logcod ~ post_stp + downstream:tau + post_stp:tau | stncode, data=df.est)
lm.fcoli.1a <- felm(logfcoli ~ post_stp + downstream:tau + post_stp:tau | stncode, data=df.est)
lm.ec1.1a <- felm(logec1 ~ post_stp + downstream:tau + post_stp:tau | stncode, data=df.est)
lm.no2no3.1a <- felm(logno2no3 ~ post_stp + downstream:tau + post_stp:tau | stncode, data=df.est)

lm.bod.2 <- felm(logbod ~ post_stp + factor(stp_index):tau | stncode, data=df.est)
lm.cod.2 <- felm(logcod ~ post_stp + factor(stp_index):tau | stncode, data=df.est)
lm.fcoli.2 <- felm(logfcoli ~ post_stp + factor(stp_index):tau | stncode, data=df.est)
lm.ec1.2 <- felm(logec1 ~ post_stp  + factor(stp_index):tau | stncode, data=df.est)
lm.no2no3.2 <- felm(logno2no3 ~ post_stp  + factor(stp_index):tau | stncode, data=df.est)


lm.bod.3 <- felm(logbod ~ post_stp  | stncode + factor(stp_index):factor(tau), data=df.est)
lm.cod.3 <- felm(logcod ~ post_stp | stncode+ factor(stp_index):factor(tau), data=df.est)
lm.fcoli.3 <- felm(logfcoli ~ post_stp | stncode+ factor(stp_index):factor(tau), data=df.est)

df.est.50 <- df %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           post_stp = as.numeric(tau >= 0)*downstream,
           abod = asinh(bod),
           acod = asinh(cod),
           afcoli = asinh(fcoli),
           aec1 = asinh(ec1),
           aec2 = asinh(ec2),
           ano2no3 = asinh(no2no3),
           logbod = log(bod)*(bod>0),
           logcod = log(cod)*(cod>0),
           logfcoli = log(fcoli)*(fcoli>0),
           logec1 = log(ec1)*(ec1>0),
           logec2 = log(ec2)*(ec2>0),
           logno2no3 = log(no2no3)*(no2no3>0),           
           stp_distance = as.numeric(as.character(stp_distance))) %>%
    filter(stp_distance < 40000)

lm.bod.4 <- felm(logbod ~ post_stp  | stncode + factor(stp_index):factor(tau), data=df.est.50)
lm.cod.4 <- felm(logcod ~ post_stp | stncode+ factor(stp_index):factor(tau), data=df.est.50)
lm.fcoli.4 <- felm(logfcoli ~ post_stp | stncode+ factor(stp_index):factor(tau), data=df.est.50)

lm.bod.5 <- felm(logbod ~ post_stp  | stncode + factor(stp_index):factor(tau), data=df.est.50[df.est.50$stp_distance<10000,])
lm.cod.5 <- felm(logcod ~ post_stp | stncode+ factor(stp_index):factor(tau), data=df.est.50[df.est.50$stp_distance<10000,])
lm.fcoli.5 <- felm(logfcoli ~ post_stp | stncode+ factor(stp_index):factor(tau), data=df.est.50[df.est.50$stp_distance<10000,])

df.est.6 <- df %>%
    mutate(downstream = ifelse(downstream == "TRUE", 1, 0),
           post_stp = as.numeric(tau >= 0)*downstream,
           abod = asinh(bod),
           acod = asinh(cod),
           afcoli = asinh(fcoli),
           aec1 = asinh(ec1),
           aec2 = asinh(ec2),
           ano2no3 = asinh(no2no3),
           logbod = log(bod)*(bod>0),
           logcod = log(cod)*(cod>0),
           logfcoli = log(fcoli)*(fcoli>0),
           logec1 = log(ec1)*(ec1>0),
           logec2 = log(ec2)*(ec2>0),
           logno2no3 = log(no2no3)*(no2no3>0),           
           stp_distance = as.numeric(as.character(stp_distance))) %>%
    filter(stp_distance < 20000, tau <= 5, tau >= -5)

lm.bod.6 <- felm(logbod ~ downstream:factor(tau) | stncode + factor(stp_index):factor(tau), data=df.est.6)
lm.cod.6 <- felm(logcod ~ downstream:factor(tau) | stncode+ factor(stp_index):factor(tau), data=df.est.6)
lm.fcoli.6 <- felm(logfcoli ~ downstream:factor(tau) | stncode+ factor(stp_index):factor(tau), data=df.est.6)

coef <- coefficients(lm.bod.6)-coefficients(lm.bod.6)[5]
df.gg.bod <- data.frame(y = coef,
                        upper = coef + 1.96*lm.bod.6$se,
                        lower = coef - 1.96*lm.bod.6$se,
                        tau = seq(-5, 5))

p.bod <- ggplot(df.gg.bod) +
    geom_point(aes(x = tau, y=y)) + 
    geom_errorbar(aes(x= tau, ymax=upper, ymin=lower))
ggsave("bod.png", p.bod)

coef <- coefficients(lm.cod.6)-coefficients(lm.cod.6)[5]
df.gg.cod <- data.frame(y = coef,
                        upper = coef + 1.96*lm.cod.6$se,
                        lower = coef - 1.96*lm.cod.6$se,
                        tau = seq(-5, 5))

p.cod <- ggplot(df.gg.cod) +
    geom_point(aes(x = tau, y=y)) + 
    geom_errorbar(aes(x= tau, ymax=upper, ymin=lower))
ggsave("cod.png", p.cod)

coef <- coefficients(lm.fcoli.6)-coefficients(lm.fcoli.6)[5]
df.gg.fcoli <- data.frame(y = coef,
                        upper = coef + 1.96*lm.fcoli.6$se,
                        lower = coef - 1.96*lm.fcoli.6$se,
                        tau = seq(-5, 5))

p.fcoli <- ggplot(df.gg.fcoli) +
    geom_point(aes(x = tau, y=y)) + 
    geom_errorbar(aes(x= tau, ymax=upper, ymin=lower))
ggsave("fcoli.png", p.fcoli)


lm.bod.2a <- felm(logbod ~ post_stp + post_stp:tau + tau + downstream:tau + factor(stp_index):tau | stncode, data=df.est)
lm.cod.2a <- felm(logcod ~ post_stp + post_stp:tau + tau + downstream:tau + factor(stp_index):tau | stncode, data=df.est)
lm.fcoli.2a <- felm(logfcoli ~ post_stp + factor(stp_index):tau | stncode, data=df.est)
lm.ec1.2a <- felm(logec1 ~ post_stp  + post_stp:tau + tau + downstream:tau + factor(stp_index):tau | stncode, data=df.est)
lm.no2no3.2a <- felm(logno2no3 ~ post_stp  + post_stp:tau + tau + downstream:tau + factor(stp_index):tau | stncode, data=df.est)




stargazer(lm.bod.1, lm.cod.1, lm.fcoli.1, lm.ec1.1, lm.no2no3.1,
          title="Difference in differences (d = 20km)",          
          type="html",
          covariate.labels=c("Post STP Construction"),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses. Stations within 20km of a sewage treatment plant are included. All regressions include STP fixed effects")

stargazer(lm.bod.2, lm.cod.2, lm.fcoli.2, lm.ec1.2, lm.no2no3.2,
          title="Difference in differences, STP-specific time trends (d = 20km)",          
          type="html",
          covariate.labels=c("Post STP Construction"),
          keep.stat=c("n", "rsq"),
          omit="tau",
          notes="Standard errors in parentheses. Stations within 20km of a sewage treatment plant are included. All regressions include monitoring station fixed effects and STP-specific time trends")

stargazer(lm.bod.3, lm.cod.3, lm.fcoli.3,
          title="Difference in differences, STP by time fixed effects (d = 20km)",
          type="html",
          covariate.labels=c("Post STP Construction"),
          keep.stat=c("n", "rsq"),
          omit="tau",
          notes="Standard errors in parentheses. Stations within 20km of a sewage treatment plant are included. All regressions include monitoring station fixed effects and STP by year fixed effects")




stargazer(lm.bod.4, lm.cod.4, lm.fcoli.4, 
          title="Difference in Differences, STP-specific time trends (d = 40km)",          
          type="html",
          covariate.labels=c("Post STP Construction"),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses. Stations within 40km of a sewage treatment plant are included. All regressions include STP fixed effects")


stargazer(lm.bod.5, lm.cod.5, lm.fcoli.5, 
          title="Difference in Differences, STP-specific time trends (d = 10km)",          
          type="html",
          covariate.labels=c("Post STP Construction"),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses. Stations within 10km of a sewage treatment plant are included. All regressions include STP fixed effects")

stargazer(lm.bod.6, lm.cod.6, lm.fcoli.6, 
          title="Downstream Pollution by Year Since STP Construction (d = 20km)",          
          type="html",
          covariate.labels=paste0("t=", seq(-5,5)),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses. Stations within 20km of a sewage treatment plant are included. STP constructed in time t=0. All regressions include STP fixed effects.")


stargazer(lm.bod.1a, lm.cod.1a, lm.fcoli.1a, lm.ec1.1a, lm.no2no3.1a,
          title="Difference in Differences, Linear Time Treands (d = 20km)",          
          type="html",
          covariate.labels=c("Post STP Construction", "Time trend, downstream station", "Post-STP time trend"),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses. Stations within 20km of a sewage treatment plant are included. All regressions include STP fixed effects")

## stargazer(lm.bod.2a, lm.cod.2a, lm.fcoli.2a, lm.ec1.2a, lm.no2no3.2a,
##           title="Difference in differences, STP-specific time trends (d = 20km)",          
##           type="text",
##           covariate.labels=c("Post STP Construction", "Post STP Construction x Time Trend", "Time Trend", "Pre-Treatment Time Trend"),
##           keep.stat=c("n", "rsq"),
##           omit="factor")

