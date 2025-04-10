#!/bin/bash

echo "Starting MariaDB..."
mysqld_safe --datadir="/var/lib/mysql" &

echo "Waiting for MariaDB to be ready..."
until mysqladmin -u root -p"${MYSQL_ROOT_PASSWORD}" ping -h "localhost" --silent; do
    sleep 5
done
echo "MariaDB is ready!"

echo "Setting up database and user..."
mysql -u root -p"${MYSQL_ROOT_PASSWORD}" << EOF
CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON ${MYSQL_DATABASE}.* TO '${MYSQL_USER}'@'%';
FLUSH PRIVILEGES;
EOF
echo "MariaDB setup done. Keeping container alive..."

tail -f /dev/null
