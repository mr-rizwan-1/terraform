#!/bin/bash
set -e

sudo apt update
sudo apt install -y unzip wget nginx

cd /tmp/ && wget https://www.tooplate.com/zip-templates/2171_spatial_diorama.zip
unzip 2171_spatial_diorama.zip

sudo rm -rf /var/www/html/*
sudo cp -R 2171_spatial_diorama/* /var/www/html/

sudo systemctl restart nginx
sudo systemctl enable nginx
