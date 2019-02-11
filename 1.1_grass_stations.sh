#!/bin/bash

cd ~/Dropbox/Projects/mine_rivers

# Load DEM raster
g.region -p rast=wv_elevation

# Create stream raster from DEM
r.watershed elev=wv_elevation drain=fdir accumulation=acc stream=stream --overwrite threshold=20

# Load station shapefile
v.in.ogr input=data/shapefiles layer=stations output=stations --overwrite

# Snap stations to streams
r.stream.snap input=stations output=stations_snap stream_rast=stream radius=20 --overwrite

# Create new attribute table with station names for snapped vector
v.db.addtable stations_snap 
v.db.join map=stations_snap column=cat other_table=stations other_column=cat

# Write snapped data to text file for looping
v.out.ascii in=stations_snap out=data/stn_points.csv format=point separator=space columns="Station" --overwrite

# Loop over stations, find upstream stations
# Create master file
echo "down_station,up_station" > data/1.5_stn_upstream.csv
while read X Y W Z; do
    # Create upstream raster
    r.water.outlet input=fdir coordinates=$X,$Y output=watershed --overwrite
    # Convert raster to vector
    r.to.vect in=watershed out=watershed_v type=area --overwrite

    # Find mines in watershed area
    v.select ainput=stations_snap binput=watershed_v output=point_in_area --overwrite

    # Export intersecting stations to text file
    v.out.ascii input=point_in_area output=data/point_in_area.tmp columns="Station" separator=comma --overwrite

    # Echo station pairs to master file
    cat data/point_in_area.tmp | sed "s/.*,/$Z,/" | uniq >> data/1.5_stn_upstream.csv
done < data/station_points.csv



