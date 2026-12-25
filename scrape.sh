#!/bin/sh
mkdir -p output

podman run --rm \
  -v "$(pwd)/output:/output:Z" \
  ghcr.io/openzim/mwoffliner \
  mwoffliner --mwUrl=https://encyclopediaofmath.org/ \
  --adminEmail=archargelod@gmail.com --customZimTitle='Encyclopedia of Math' \
  --customZimDescription='Site of Encyclopedia of Math' \
  --customZimFavicon=https://encyclopediaofmath.org/favicon.ico \
  --customZimName=encyclopediaofmath.org_en_all \
  --format=novid:maxi --getCategories \
  --mwActionApiPath=/api.php --outputDirectory=/output --speed=0.4 --webp\
