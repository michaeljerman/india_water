library(tidyverse)
library(lfe)
library(stargazer)

df <- read.csv("data/naive.csv")

df.bod.5 <- df %>%
    filter(!is.na(bod), bod > 0, treated_5k == 1) %>%
    mutate(poll = log(bod),
           treat = upSTP_5k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.bod.10 <- df %>%
    filter(!is.na(bod), bod > 0, treated_10k == 1) %>%
    mutate(poll = log(bod),
           treat = upSTP_10k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.bod.20 <- df %>%
    filter(!is.na(bod), bod > 0, treated_20k == 1) %>%
    mutate(poll = log(bod),
           treat = upSTP_20k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

lm.bod.5 <- felm(poll ~ treat | stncode, data = df.bod.5)

lm.bod.10 <- felm(poll ~ treat | stncode, data = df.bod.10)

lm.bod.20 <- felm(poll ~ treat | stncode, data = df.bod.20)


lm.bod.5t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                      stncode, data = df.bod.5)

lm.bod.10t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.bod.10)

lm.bod.20t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.bod.20)

stargazer(lm.bod.5, lm.bod.10, lm.bod.20, lm.bod.5t, lm.bod.10t, lm.bod.20t,
          title="Effect of STP Construction on log(BOD)",                    
          type="text",
          omit="factor",
          covariate.labels=c("Post STP Construction", "Post STP Time Trend"),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses.",
          dep.var.labels = "log(BOD)",
          add.lines = list(c("Downstream Distance",
                             rep(c("5km", "10km", "20km"),2))))


# COD


df.cod.5 <- df %>%
    filter(!is.na(cod), cod > 0, treated_5k == 1) %>%
    mutate(poll = log(cod),
           treat = upSTP_5k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.cod.10 <- df %>%
    filter(!is.na(cod), cod > 0, treated_10k == 1) %>%
    mutate(poll = log(cod),
           treat = upSTP_10k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.cod.20 <- df %>%
    filter(!is.na(cod), cod > 0, treated_20k == 1) %>%
    mutate(poll = log(cod),
           treat = upSTP_20k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

lm.cod.5 <- felm(poll ~ treat | stncode, data = df.cod.5)

lm.cod.10 <- felm(poll ~ treat | stncode, data = df.cod.10)

lm.cod.20 <- felm(poll ~ treat | stncode, data = df.cod.20)


lm.cod.5t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                      stncode, data = df.cod.5)

lm.cod.10t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.cod.10)

lm.cod.20t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.cod.20)

stargazer(lm.cod.5, lm.cod.10, lm.cod.20, lm.cod.5t, lm.cod.10t, lm.cod.20t,
          title="Effect of STP Construction on log(COD)",                    
          type="text",
          omit="factor",
          covariate.labels=c("Post STP Construction", "Post STP Time Trend"),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses.",
          dep.var.labels = "log(COD)",
          add.lines = list(c("Downstream Distance",
                             rep(c("5km", "10km", "20km"),2))))


## FCOLI


df.fcoli.5 <- df %>%
    filter(!is.na(fcoli), fcoli > 0, treated_5k == 1) %>%
    mutate(poll = log(fcoli),
           treat = upSTP_5k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.fcoli.10 <- df %>%
    filter(!is.na(fcoli), fcoli > 0, treated_10k == 1) %>%
    mutate(poll = log(fcoli),
           treat = upSTP_10k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.fcoli.20 <- df %>%
    filter(!is.na(fcoli), fcoli > 0, treated_20k == 1) %>%
    mutate(poll = log(fcoli),
           treat = upSTP_20k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

lm.fcoli.5 <- felm(poll ~ treat | stncode, data = df.fcoli.5)

lm.fcoli.10 <- felm(poll ~ treat | stncode, data = df.fcoli.10)

lm.fcoli.20 <- felm(poll ~ treat | stncode, data = df.fcoli.20)


lm.fcoli.5t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                      stncode, data = df.fcoli.5)

lm.fcoli.10t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.fcoli.10)

lm.fcoli.20t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.fcoli.20)

stargazer(lm.fcoli.5, lm.fcoli.10, lm.fcoli.20, lm.fcoli.5t, lm.fcoli.10t, lm.fcoli.20t,
          title="Effect of STP Construction on FColi",                    
          type="text",
          omit="factor",
          covariate.labels=c("Post STP Construction", "Post STP Time Trend"),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses.",
          dep.var.labels = "log(FCOLI)",
          add.lines = list(c("Downstream Distance",
                             rep(c("5km", "10km", "20km"),2))))


## NO2NO3


df.no2no3.5 <- df %>%
    filter(!is.na(no2no3), no2no3 > 0, treated_5k == 1) %>%
    mutate(poll = log(no2no3),
           treat = upSTP_5k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.no2no3.10 <- df %>%
    filter(!is.na(no2no3), no2no3 > 0, treated_10k == 1) %>%
    mutate(poll = log(no2no3),
           treat = upSTP_10k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.no2no3.20 <- df %>%
    filter(!is.na(no2no3), no2no3 > 0, treated_20k == 1) %>%
    mutate(poll = log(no2no3),
           treat = upSTP_20k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

lm.no2no3.5 <- felm(poll ~ treat | stncode, data = df.no2no3.5)

lm.no2no3.10 <- felm(poll ~ treat | stncode, data = df.no2no3.10)

lm.no2no3.20 <- felm(poll ~ treat | stncode, data = df.no2no3.20)


lm.no2no3.5t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                      stncode, data = df.no2no3.5)

lm.no2no3.10t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.no2no3.10)

lm.no2no3.20t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.no2no3.20)

stargazer(lm.no2no3.5, lm.no2no3.10, lm.no2no3.20, lm.no2no3.5t, lm.no2no3.10t, lm.no2no3.20t,
          title="Effect of STP Construction on Nitrite/Nitrate",                    
          type="text",
          omit="factor",
          covariate.labels=c("Post STP Construction", "Post STP Time Trend"),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses.",
          dep.var.labels = "log(NO2NO3)",
          add.lines = list(c("Downstream Distance",
                             rep(c("5km", "10km", "20km"),2))))

## EC


df.ec.5 <- df %>%
    filter(!is.na(ec), ec > 0, treated_5k == 1) %>%
    mutate(poll = log(ec),
           treat = upSTP_5k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.ec.10 <- df %>%
    filter(!is.na(ec), ec > 0, treated_10k == 1) %>%
    mutate(poll = log(ec),
           treat = upSTP_10k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.ec.20 <- df %>%
    filter(!is.na(ec), ec > 0, treated_20k == 1) %>%
    mutate(poll = log(ec),
           treat = upSTP_20k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

lm.ec.5 <- felm(poll ~ treat | stncode, data = df.ec.5)

lm.ec.10 <- felm(poll ~ treat | stncode, data = df.ec.10)

lm.ec.20 <- felm(poll ~ treat | stncode, data = df.ec.20)


lm.ec.5t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                      stncode, data = df.ec.5)

lm.ec.10t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.ec.10)

lm.ec.20t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.ec.20)

stargazer(lm.ec.5, lm.ec.10, lm.ec.20, lm.ec.5t, lm.ec.10t, lm.ec.20t,
          title="Effect of STP Construction on Conductivity",                    
          type="text",
          omit="factor",
          covariate.labels=c("Post STP Construction", "Post STP Time Trend"),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses.",
          dep.var.labels = "log(EC)",
          add.lines = list(c("Downstream Distance",
                             rep(c("5km", "10km", "20km"),2))))


## NH3


df.nh3.5 <- df %>%
    filter(!is.na(nh3), nh3 > 0, treated_5k == 1) %>%
    mutate(poll = log(nh3),
           treat = upSTP_5k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.nh3.10 <- df %>%
    filter(!is.na(nh3), nh3 > 0, treated_10k == 1) %>%
    mutate(poll = log(nh3),
           treat = upSTP_10k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

df.nh3.20 <- df %>%
    filter(!is.na(nh3), nh3 > 0, treated_20k == 1) %>%
    mutate(poll = log(nh3),
           treat = upSTP_20k) %>%
    group_by(stncode) %>%
    mutate(treatyears = ifelse(treat == 1, year, 9999),
           treatyear = min(treatyears),
           tau = (year - treatyear + 1)*treat)

lm.nh3.5 <- felm(poll ~ treat | stncode, data = df.nh3.5)

lm.nh3.10 <- felm(poll ~ treat | stncode, data = df.nh3.10)

lm.nh3.20 <- felm(poll ~ treat | stncode, data = df.nh3.20)


lm.nh3.5t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                      stncode, data = df.nh3.5)

lm.nh3.10t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.nh3.10)

lm.nh3.20t <- felm(poll ~ treat + factor(stncode):year + tau:treat |
                       stncode, data = df.nh3.20)

stargazer(lm.nh3.5, lm.nh3.10, lm.nh3.20, lm.nh3.5t, lm.nh3.10t, lm.nh3.20t,
          title="Effect of STP Construction on Ammonia",                    
          type="text",
          omit="factor",
          covariate.labels=c("Post STP Construction", "Post STP Time Trend"),
          keep.stat=c("n", "rsq"),
          notes="Standard errors in parentheses.",
          dep.var.labels = "log(NH3)",
          add.lines = list(c("Downstream Distance",
                             rep(c("5km", "10km", "20km"),2))))


### Trends

df.t <- df.poll %>%
    filter(!is.na(bod), bod > 0) %>%
    arrange(stncode, year) %>%
    group_by(stncode) %>%
    summarize(range = max(year) - min(year) + 1,
              diff = log(bod[n()]) - log(bod[1]),
              growth = diff/range)

p <- ggplot(df.t) +
    geom_histogram(aes(x=growth)) +
    labs(x="Average Growth Rate",
         y="Frequency",
         title="Average growth rate of BOD at each monitoring station")
ggsave("figures/growth.png", p, width=9.9, height=6, units="in")
