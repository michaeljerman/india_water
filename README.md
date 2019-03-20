Sewage Treatment and River Pollution in India
=============================================

Results
-------

### STP Radius Estimatation

-   Sample is restricted to monitoring stations within \(d\) kilometers of a sewage treatment plant
-   Monitoring stations are considered treated if the are downstream of the nearest STP

#### STP by Time Fixed Effects

-   Estimating equation: \[Y_{ip\tau} = \sum_\tau \beta_\tau D_{ip} + \alpha_i + \gamma_{p\tau} + \varepsilon_{ip\tau}\]
-   \(\tau\) is the number of years since STP is constructed
-   \(D_{ip}\) is the treatment variable
-   \(\beta_\tau\) is the effect of an STP on a downstream monitoring station \(\tau\) years after the STP is built, relative to upstream (untreated) stations

| Pollutant       | \(d = 5km\)           | \(d = 10km\)           | \(d = 20km\)           |
|-----------------|-----------------------|------------------------|------------------------|
| BOD             | ![](./bod_5km.png)    | ![](./bod_10km.png)    | ![](./bod_20km.png)    |
| COD             | ![](./cod_5km.png)    | ![](./cod_10km.png)    | ![](./cod_20km.png)    |
| FCOLI           |                       | ![](./fcoli_10km.png)  | ![](./fcoli_20km.png)  |
| Nitrite/Nitrate | ![](./no2no3_5km.png) | ![](./no2no3_10km.png) | ![](./no2no3_20km.png) |
| Conductivity    | ![](./ec_5km.png)     | ![](./ec_10km.png)     | ![](./ec_20km.png)     |
| Ammonia         | ![](./nh3_5km.png)    | ![](./nh3_10km.png)    | ![](./nh3_20km.png)    |


