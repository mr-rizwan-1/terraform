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

curl -s "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip -q awscliv2.zip
sudo ./aws/install
rm -rf /tmp/aws /tmp/awscliv2.zip

aws s3 sync /var/www/html/ s3://terra-s3-web-bkt/web-files/
aws s3 sync /etc/nginx/ s3://terra-s3-web-bkt/nginx-config/
