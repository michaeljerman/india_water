library(tidyverse)
library(lfe)
library(stargazer)

df <- read.csv("data/naive.csv")

df.bod <- df %>%
    filter(!is.na(bod)) %>%
    mutate(poll = asinh(bod))

lm.bod.5 <- felm(poll ~ upSTP_5k + year + year:treated_5k |
                     stncode, data = df.bod)
summary(lm.bod.5)
