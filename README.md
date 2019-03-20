<div id="table-of-contents">
<h2>Table of Contents</h2>
<div id="text-table-of-contents">
<ul>
<li><a href="#sec-1">1. Sewage Treatment and River Pollution in India</a>
<ul>
<li><a href="#sec-1-1">1.1. Results</a>
<ul>
<li><a href="#sec-1-1-1">1.1.1. STP Radius Estimatation</a></li>
</ul>
</li>
</ul>
</li>
</ul>
</div>
</div>

# Sewage Treatment and River Pollution in India<a id="sec-1" name="sec-1"></a>

## Results<a id="sec-1-1" name="sec-1-1"></a>

### STP Radius Estimatation<a id="sec-1-1-1" name="sec-1-1-1"></a>

-   Sample is restricted to monitoring stations within \(d\) kilometers of a sewage treatment plant
-   Monitoring stations are considered treated if the are downstream of the nearest STP

1.  STP by Time Fixed Effects

    -   Estimating equation: $$Y_{ip\tau} = \sum_\tau \beta_\tau D_{ip} + \alpha_i + \gamma_{p\tau} + \varepsilon_{ip\tau}$$
    -   \(\tau\) is the number of years since STP is constructed
    -   \(D_{ip}\) is the treatment variable
    -   \(\beta_\tau\) is the effect of an STP on a downstream monitoring station \(\tau\) years after the STP is built, relative to upstream (untreated) stations
    
    <table border="2" cellspacing="0" cellpadding="6" rules="groups" frame="hsides">
    <caption class="t-above"><span class="table-number">Table 1:</span> Event Study Graphs</caption>
    
    <colgroup>
    <col  class="left" />
    
    <col  class="left" />
    
    <col  class="left" />
    
    <col  class="left" />
    
    <col  class="left" />
    
    <col  class="left" />
    
    <col  class="left" />
    </colgroup>
    <thead>
    <tr>
    <th scope="col" class="left">\(d\)</th>
    <th scope="col" class="left">BOD</th>
    <th scope="col" class="left">COD</th>
    <th scope="col" class="left">FCOLI</th>
    <th scope="col" class="left">Nitrate/Nitrite</th>
    <th scope="col" class="left">Conductivity</th>
    <th scope="col" class="left">Ammonia</th>
    </tr>
    </thead>
    
    <tbody>
    <tr>
    <td class="left">5km</td>
    <td class="left">[bod 5k](./bod_5km.png)</td>
    <td class="left">[cod<sub>5k</sub>](./cod_5km.png)</td>
    <td class="left">[fcoli<sub>5k</sub>](./fcoli_5km.png)</td>
    <td class="left">[no2no3<sub>5k</sub>](./no2no3_5km.png)</td>
    <td class="left">[ec<sub>5k</sub>](./ec_5km.png)</td>
    <td class="left">[nh3<sub>5k</sub>](./nh3_5km.png)</td>
    </tr>
    
    
    <tr>
    <td class="left">10km</td>
    <td class="left">[bod 10k](./bod_10km.png)</td>
    <td class="left">[cod<sub>10k</sub>](./cod_10km.png)</td>
    <td class="left">[fcoli<sub>10k</sub>](./fcoli_10km.png)</td>
    <td class="left">[no2no3<sub>10k</sub>](./no2no3_10km.png)</td>
    <td class="left">[ec<sub>10k</sub>](./ec_10km.png)</td>
    <td class="left">[nh3<sub>10k</sub>](./nh3_10km.png)</td>
    </tr>
    
    
    <tr>
    <td class="left">20km</td>
    <td class="left">[bod 20k](./bod_20km.png)</td>
    <td class="left">[cod<sub>20k</sub>](./cod_20km.png)</td>
    <td class="left">[fcoli<sub>20k</sub>](./fcoli_20km.png)</td>
    <td class="left">[no2no3<sub>20k</sub>](./no2no3_20km.png)</td>
    <td class="left">[ec<sub>20k</sub>](./ec_20km.png)</td>
    <td class="left">[nh3<sub>20k</sub>](./nh3_20km.png)</td>
    </tr>
    </tbody>
    </table>