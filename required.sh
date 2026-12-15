#!/bin/bash

TEI_SOURCES_HOME=/usr/share/xml/tei

VERSION_STYLESHEET=$(curl "https://api.github.com/repos/TEIC/Stylesheets/releases/latest" | grep -Po '"tag_name": "v\K.*?(?=")')
echo "Stylesheet version set to ${VERSION_STYLESHEET}" 
# download the required tei odd and stylesheet sources in the image and move them to the respective folders (${TEI_SOURCES_HOME})
curl -s -L -o /tmp/stylesheet.zip https://github.com/TEIC/Stylesheets/releases/download/v${VERSION_STYLESHEET}/tei-xsl-${VERSION_STYLESHEET}.zip 
unzip /tmp/stylesheet.zip -d /tmp/stylesheet 
rm /tmp/stylesheet.zip 
mkdir -p  ${TEI_SOURCES_HOME}/stylesheet 
cp -r /tmp/stylesheet/xml/tei/stylesheet/*  ${TEI_SOURCES_HOME}/stylesheet 
rm -r /tmp/stylesheet
