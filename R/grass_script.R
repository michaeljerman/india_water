#!/bin/bash

cd ~/india_water

# Load DEM raster
g.region -p rast=india_dem

# Create stream raster from DEM
r.watershed elev=india_dem drain=fdir accumulation=acc stream=stream --overwrite threshold=40

# Load station shapefile
v.in.ogr input=data layer=stations output=stations --overwrite

# Load stp shapefile
v.in.ogr input=data layer=plants output=plants --overwrite

# g.extension r.stream.snap

# Snap stations to streams
r.stream.snap input=stations output=stations_snap stream_rast=stream radius=50 --overwrite

# Snap plants to streams
r.stream.snap input=plants output=plants_snap stream_rast=stream radius=50 --overwrite

# Create new attribute table with station names for snapped vector
v.db.addtable stations_snap 
v.db.join map=stations_snap column=cat other_table=stations other_column=cat

# Create new attribute table with station names for snapped vector
v.db.addtable plants_snap 
v.db.join map=plants_snap column=cat other_table=plants other_column=cat

# Write snapped data to text file for looping
v.out.ascii in=stations_snap out=data/stn_points.csv format=point separator=space columns="stncode" --overwrite

# Loop over stations, find upstream stations
                                        # Create master file
touch data/stn_pairs.csv
touch data/stn_plants.csv
echo "down_station,up_station" > data/stn_pairs.csv
echo "stncode,stp_index" > data/stn_plants.csv
while read X Y W Z; do
    # Create upstream raster
    r.water.outlet input=fdir coordinates=$X,$Y output=watershed --overwrite
    # Convert raster to vector
    r.to.vect in=watershed out=watershed_v type=area --overwrite

    # Find upstream stations in watershed area
    v.select ainput=stations_snap binput=watershed_v output=point_in_area --overwrite

    # Find upstream plants in watershed area
    v.select ainput=plants_snap binput=watershed_v output=plant_in_area --overwrite

    # Export intersecting stations to text file
    v.out.ascii input=point_in_area output=data/point_in_area.tmp columns="stncode" separator=comma --overwrite

    # Export intersecting plants to text file
    v.out.ascii input=plant_in_area output=data/plant_in_area.tmp columns="stp_index" separator=comma --overwrite

    # Echo station pairs to master file
    cat data/point_in_area.tmp | sed "s/.*,/$Z,/" | uniq >> data/stn_pairs.csv
    cat data/plant_in_area.tmp | sed "s/.*,/$Z,/" | uniq >> data/stn_plants.csv

done < data/stn_points.csv



