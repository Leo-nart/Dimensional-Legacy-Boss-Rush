#!/bin/sh
# usage: ./stamp.sh 2.2   -> sets the build number inside index.html and version.json
sed -i "s/const BUILD='[^']*'/const BUILD='$1'/" index.html
echo "{\"build\":\"$1\"}" > version.json
