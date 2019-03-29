Estimating the Effects of Sewage Treatment
==========================================

The simplest approach to estimating the effects of sewage treatment plant (STP) construction on pollution levels is to simply compare pollution levels before and after STP construction. Obtaining plausible estimates of the causal effect of STPs (the "treatment effect") requires the identification of valid "treatment" and "control" monitoring stations, where the stations in the control group will serve as the counterfactual--what would have happened to pollution levels at the treated stations had they not been treated.

The unique properties of rivers create opportunities for identifying the treatment and control groups. First, water flow (and hence pollution flow) is unidirectional. A STP built along a river can only have an effect on pollution levels measured at downstream monitoring stations--upstream stations will not be affected and can therefore serve as a control group. Second, pollution concentrations in a river decrease substantially as the distance from the point-source increases. This is due to dilution, as moving downstream increases the size of the catchment area, and is due to ecological processes that decrease pollution over time. Because of this, the effect of STP construction on pollution levels decreases as the downstream distance from the STP gets larger.

A simple estimation of the treatment effect can therefore be estimated by considering monitoring stations within *d* kilometers downstream of an STP as the treatment group, with all other monitoring stations acting as a control. Given the heterogeneity in volume, flow, and pollution point-sources along India's rivers, there is very little prior knowledge that can be used to select a universally appropriate value for the parameter *d*. Each estimation of the treatment effect will therefore be performed using a variety of distances.

Columns 1,2, and 3 in the following tables show the results of this simple specification (for *d* = 5, 10, and 20 respectively). All regressions include monitoring station fixed effects to control for any non time-varying factors that influence pollution at each monitoring station. STP construction is associated with an increase in most pollution measures.

``` example

Effect of STP Construction on log(BOD)
===========================================================================
                                       Dependent variable:                 
                      -----------------------------------------------------
                                            log(BOD)                       
                        (1)     (2)      (3)      (4)      (5)       (6)   
---------------------------------------------------------------------------
Post STP Construction -0.037  -0.060* -0.170*** -0.124** -0.122** -0.221***
                      (0.039) (0.035)  (0.029)  (0.061)  (0.054)   (0.047) 

Post STP Time Trend                             0.024**  0.027***   0.009  
                                                (0.012)  (0.011)   (0.009) 

---------------------------------------------------------------------------
Downstream Distance     5km    10km     20km      5km      10km     20km   
Observations           1,476   1,922    2,662    1,476    1,922     2,662  
R2                     0.791   0.811    0.830    0.847    0.866     0.879  
===========================================================================
Note:                                           *p<0.1; **p<0.05; ***p<0.01
                                            Standard errors in parentheses.




Effect of STP Construction on log(COD)
======================================================================
                                    Dependent variable:               
                      ------------------------------------------------
                                          log(COD)                    
                        (1)      (2)     (3)     (4)     (5)     (6)  
----------------------------------------------------------------------
Post STP Construction 0.223***  0.098   0.016   0.076  -0.074  -0.095 
                      (0.074)  (0.068) (0.060) (0.102) (0.092) (0.085)

Post STP Time Trend                            -0.011  -0.043  -0.015 
                                               (0.035) (0.035) (0.034)

----------------------------------------------------------------------
Downstream Distance     5km     10km    20km     5km    10km    20km  
Observations            788     1,003   1,329    788    1,003   1,329 
R2                     0.759    0.756   0.769   0.805   0.802   0.811 
======================================================================
Note:                                      *p<0.1; **p<0.05; ***p<0.01
                                       Standard errors in parentheses.




Effect of STP Construction on FColi
==========================================================================
                                      Dependent variable:                 
                      ----------------------------------------------------
                                           log(FCOLI)                     
                        (1)     (2)      (3)      (4)      (5)      (6)   
--------------------------------------------------------------------------
Post STP Construction 0.304** 0.580*** 0.429***  0.056    0.049   0.358** 
                      (0.139) (0.117)  (0.100)  (0.196)  (0.163)  (0.144) 

Post STP Time Trend                             0.232*** 0.202*** 0.183***
                                                (0.037)  (0.032)  (0.027) 

--------------------------------------------------------------------------
Downstream Distance     5km     10km     20km     5km      10km     20km  
Observations           1,092   1,502    2,182    1,092    1,502    2,182  
R2                     0.837   0.837    0.812    0.900    0.902    0.889  
==========================================================================
Note:                                          *p<0.1; **p<0.05; ***p<0.01
                                           Standard errors in parentheses.



Effect of STP Construction on Nitrite/Nitrate
===========================================================================
                                       Dependent variable:                 
                      -----------------------------------------------------
                                           log(NO2NO3)                     
                        (1)      (2)      (3)      (4)      (5)      (6)   
---------------------------------------------------------------------------
Post STP Construction 1.193*** 1.058*** 1.029*** 0.616**  0.509**  0.567***
                      (0.128)  (0.115)  (0.102)  (0.251)  (0.218)  (0.191) 

Post STP Time Trend                              0.212*** 0.183*** 0.161***
                                                 (0.042)  (0.039)  (0.035) 

---------------------------------------------------------------------------
Downstream Distance     5km      10km     20km     5km      10km     20km  
Observations            746      945     1,216     746      945     1,216  
R2                     0.524    0.541    0.578    0.616    0.631    0.664  
===========================================================================
Note:                                           *p<0.1; **p<0.05; ***p<0.01
                                            Standard errors in parentheses.




Effect of STP Construction on Conductivity
==============================================================================
                                        Dependent variable:                   
                      --------------------------------------------------------
                                              log(EC)                         
                        (1)      (2)      (3)       (4)       (5)       (6)   
------------------------------------------------------------------------------
Post STP Construction 0.673*** 0.690*** 0.754***  -0.053   -0.123**  -0.118** 
                      (0.049)  (0.044)  (0.041)   (0.067)   (0.058)   (0.054) 

Post STP Time Trend                              -0.077*** -0.071*** -0.079***
                                                  (0.012)   (0.010)   (0.009) 

------------------------------------------------------------------------------
Downstream Distance     5km      10km     20km      5km      10km      20km   
Observations           1,936    2,491    3,283     1,936     2,491     3,283  
R2                     0.548    0.550    0.563     0.757     0.760     0.769  
==============================================================================
Note:                                              *p<0.1; **p<0.05; ***p<0.01
                                               Standard errors in parentheses.



Effect of STP Construction on Ammonia
=====================================================================
                                    Dependent variable:              
                      -----------------------------------------------
                                         log(NH3)                    
                        (1)     (2)     (3)     (4)     (5)     (6)  
---------------------------------------------------------------------
Post STP Construction -0.123  -0.057  -0.113   0.451  0.648**  0.257 
                      (0.180) (0.150) (0.130) (0.336) (0.257) (0.224)

Post STP Time Trend                           -0.015   0.006   0.049 
                                              (0.063) (0.056) (0.053)

---------------------------------------------------------------------
Downstream Distance     5km    10km    20km     5km    10km    20km  
Observations            450     624     805     450     624     805  
R2                     0.693   0.701   0.706   0.785   0.789   0.786 
=====================================================================
Note:                                     *p<0.1; **p<0.05; ***p<0.01
                                      Standard errors in parentheses.
```

These counterintuitive results may be due to misspecification error. In particular, the location of a STP is likely a function of pollution trends and expected future pollution, in addition to the aggregate pollution level. There is substantial heterogeneity in the pollution trends observed at each monitoring station. The following figure shows the average annual growth rate in BOD observed at each station in the sample. On average, BOD increases by about 1% per year at each station, but this aggregate trend masks significant variation in growth rates. Failing to account for these differences in the treatment and control groups may therefore be biasing the estimate of the treatment effect.

![](./figures/growth.png)

Columns 4, 5, and 6 of the previous columns show the results of regressions that include monitoring station specific time trends to account for secular differences in growth rates across monitoring stations. In addition to the level treatment effect, these regressions also allow for the underlying pollution trend to change after the STP is built. The results are similar. Though some pollutants (BOD, conductivity) appear to decrease following STP construction, other pollutants appear to not be affected at all or appear to increase after STP construction. Taken as a whole, these tables suggest that STPs have little effect on measured pollution levels.

Regional Regressions
--------------------

The above regressions implicitly use the extrapolated pretreatment trends for each monitoring station as the counterfactual "control" group, with the assumption being that pollution at each downstream monitoring station would have continued at the same trend were it not for the construction of an STP. However, idiosyncratic regional differences in both pollution trends and STP construction decisions may be biasing the results. For instance, policymakers may build STPs in areas that have pollution levels that are predicted to deviate from previous trends, perhaps due to increased population growth or industrial activity. A strategy that accounts for regional differences is to compare downstream monitoring stations with monitoring stations immediately upstream of the same STP. This "difference-in-difference" approach can control for year-to-year variation in pollution levels that occur at all monitoring stations "nearby" any particular STP. For each year before and after an STP is constructed, we can directly compare pollution levels downstream of an STP to pollution levels upstream. If STP construction decreases pollution, we would expect to see downstream pollution fall relative to upstream pollution starting when the STP is built. Before the STP is built, we would expect to see no difference in trends between upstream and downstream monitoring stations (the so-called "parallel trends" assumption).

The following figures show the estimated downstream pollution relative to upstream pollution for the five years before and after an STP is built. As a whole, we see no changes in pollution levels following construction of an STP.

| Pollutant       | \(d = 5km\)                   | \(d = 10km\)                   | \(d = 20km\)                   |
|-----------------|-------------------------------|--------------------------------|--------------------------------|
| BOD             | ![](./figures/bod_5km.png)    | ![](./figures/bod_10km.png)    | ![](./figures/bod_20km.png)    |
| COD             | ![](./figures/cod_5km.png)    | ![](./figures/cod_10km.png)    | ![](./figures/cod_20km.png)    |
| FCOLI           | ![](./figures/fcoli_5km.png)  | ![](./figures/fcoli_10km.png)  | ![](./figures/fcoli_20km.png)  |
| Nitrite/Nitrate | ![](./figures/no2no3_5km.png) | ![](./figures/no2no3_10km.png) | ![](./figures/no2no3_20km.png) |
| Conductivity    | ![](./figures/ec_5km.png)     | ![](./figures/ec_10km.png)     | ![](./figures/ec_20km.png)     |
| Ammonia         | ![](./figures/nh3_5km.png)    | ![](./figures/nh3_10km.png)    | ![](./figures/nh3_20km.png)    |

Power and Noise
---------------

The river pollution environment features a large degree of statistical noise as pollution levels fluctuate considerably from year to year for unobserved reasons. Estimated standard errors in most specifications above are between 0.1 and 0.3 log points. A standard 95% confidence interval would not include 0 (no estimated effect) only if the point-estimate for the treatment effect were relatively large in magnitude. For instance, a STP that reduced downstream pollution levels by 20% would be unobserved in most of the specifications presented here (on average). Given the state of India's sewage treatment capacity relative to sewage generation, reductions of this magnitude are perhaps unlikely to occur.
