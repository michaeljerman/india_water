Estimating the Effects of Sewage Treatment
==========================================

The simplest approach to estimating the effects of sewage treatment plant (STP) construction on pollution levels is to simply compare pollution levels before and after STP construction. Obtaining plausible estimates of the causal effect of STPs (the "treatment effect") requires the identification of valid "treatment" and "control" monitoring stations, where the stations in the control group will serve as the counterfactual--what would have happened to pollution levels at the treated stations had they not been treated.

The unique properties of rivers create opportunities for identifying the treatment and control groups. First, water flow (and hence pollution flow) is unidirectional. A STP built along a river can only have an effect on pollution levels measured at downstream monitoring stations--upstream stations will not be affected and can therefore serve as a control group. Second, pollution concentrations in a river decrease substantially as the distance from the point-source increases. This is due to dilution, as moving downstream increases the size of the catchment area, and is due to ecological processes that decrease pollution over time. Because of this, the effect of STP construction on pollution levels decreases as the downstream distance from the STP gets larger.

A simple estimation of the treatment effect can therefore be estimated by considering monitoring stations within *d* kilometers downstream of an STP as the treatment group, with all other monitoring stations acting as a control. Given the heterogeneity in volume, flow, and pollution point-sources along India's rivers, there is very little prior knowledge that can be used to select a universally appropriate value for the parameter *d*. Each estimation of the treatment effect will therefore be performed using a variety of distances.

``` example

Effect of STP Construction on log(BOD)
================================================================================================================================================================
                                                                                 Dependent variable:                                                            
                      ------------------------------------------------------------------------------------------------------------------------------------------
                                                                                         poll                                                                   
                                           (1)                                            (2)                                           (3)                     
----------------------------------------------------------------------------------------------------------------------------------------------------------------
Post STP Construction                     0.036                                                                                                                 
                                         (0.030)                                                                                                                

upSTP_10k                                                                                0.010                                                                  
                                                                                        (0.027)                                                                 

upSTP_20k                                                                                                                            -0.077***                  
                                                                                                                                      (0.023)                   

----------------------------------------------------------------------------------------------------------------------------------------------------------------
Observations                              15,738                                        15,738                                        15,738                    
R2                                        0.796                                          0.796                                         0.796                    
================================================================================================================================================================
Note:                                                                                                                                *p<0.1; **p<0.05; ***p<0.01
                        Standard errors in parentheses. Stations within 20km of a sewage treatment plant are included. All regressions include STP fixed effects

```
