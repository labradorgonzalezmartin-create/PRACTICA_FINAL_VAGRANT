#!/bin/bash
apt-get install -y nginx
# Copiamos la configuración personalizada
cp /vagrant/config-files/nginx.conf /etc/nginx/sites-available/default
systemctl restart nginx