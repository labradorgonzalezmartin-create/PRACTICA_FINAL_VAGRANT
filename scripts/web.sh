#!/bin/bash
sudo apt-get update
sudo apt-get install -y apache2 php libapache2-mod-php

sudo rm -f /var/www/html/index.html

# Crear el archivo PHP que identifica al servidor
echo "<?php echo '<h1>Hola desde ' . gethostname() . '</h1>'; ?>" | sudo tee /var/www/html/index.php

sudo systemctl restart apache2