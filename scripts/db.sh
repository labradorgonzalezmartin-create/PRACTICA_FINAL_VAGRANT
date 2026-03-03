#!/bin/bash
apt-get install -y mariadb-server
# Configurar para aceptar conexiones de los servidores web
sed -i 's/127.0.0.1/0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf
systemctl restart mariadb
# Crear base de datos y usuario de ejemplo
mysql -u root -e "CREATE DATABASE proyecto; CREATE USER 'user'@'%' IDENTIFIED BY 'pass'; GRANT ALL PRIVILEGES ON proyecto.* TO 'user'@'%'; FLUSH PRIVILEGES;"