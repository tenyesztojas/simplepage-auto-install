#!/bin/bash
apt update && apt upgrade -y

apt install apache2 mariadb-server php php-mysql libapache2-mod-php php-cli php-curl php-gd php-mbstring php-xml php-xmlrpc wget unzip -y

cd /var/www/html
rm index.html
wget https://wordpress.org/latest.zip
unzip latest.zip
mv wordpress/* .
rm -rf wordpress latest.zip

chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

echo "✅ WordPress fájlok telepítve a /var/www/html könyvtárba."
