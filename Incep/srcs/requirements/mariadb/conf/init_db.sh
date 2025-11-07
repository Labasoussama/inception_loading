#!/bin/bash
set -e

# Ensure data directory exists
mkdir -p /var/lib/mysql
chown -R mysql:mysql /var/lib/mysql

# If the database directory doesn't exist, initialize
if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "[INFO] Initializing new MariaDB data directory..."

    # Initialize the database
    mysql_install_db --user=mysql --datadir=/var/lib/mysql

    # Start MariaDB in background
    mysqld_safe --datadir=/var/lib/mysql &

    # Wait for MariaDB to be ready
    echo "[INFO] Waiting for MariaDB to start..."
    for i in {1..30}; do
        if mysqladmin ping -uroot --silent 2>/dev/null; then
            echo "[INFO] MariaDB is ready!"
            break
        fi
        sleep 1
    done

    echo "[INFO] Creating database and users..."
    mysql -uroot -e "CREATE DATABASE IF NOT EXISTS \${DB_NAME}\;"
    mysql -uroot -e "CREATE USER IF NOT EXISTS \${DB_USER}\@'%' IDENTIFIED BY '${DB_PASSWD}';"
    mysql -uroot -e "GRANT ALL PRIVILEGES ON \${DB_NAME}\.* TO \${DB_USER}\@'%';"
    mysql -uroot -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWD}';"
    mysql -uroot -p"${DB_ROOT_PASSWD}" -e "FLUSH PRIVILEGES;"

    # Shutdown MariaDB gracefully
    mysqladmin -uroot -p"${DB_ROOT_PASSWD}" shutdown
    sleep 2
else
    echo "[INFO] Existing MariaDB data detected — skipping initialization."
fi

# Start MariaDB normally (foreground)
exec mysqld_safe --datadir=/var/lib/mysql

#-------------------------------


# #!/bin/bash
# set -e
# service mariadb start
# sleep 5
# mysql -e "CREATE DATABASE IF NOT EXISTS \${MYSQL_DATABASE}\;";
# mysql -e "CREATE USER IF NOT EXISTS \${MYSQL_USER}\@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';";
# mysql -e "GRANT ALL PRIVILEGES ON \${MYSQL_DATABASE}\.* TO \${MYSQL_USER}\@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';";
# mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';";
# mysql -u root -p$MYSQL_ROOT_PASSWORD -e "FLUSH PRIVILEGES;";
# mysql -u root -p$MYSQL_ROOT_PASSWORD -e "shutdown";
# sleep 1;
# exec mysqld_safe;


#-------------------------------

# #!/bin/bash
# set -e

# # Start MariaDB service temporarily
# service mariadb start
# sleep 5

# # Secure root and create DB + user
# mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWD}';"
# mysql -u root -p"${DB_ROOT_PASSWD}" -e "CREATE DATABASE IF NOT EXISTS \${DB_NAME}\;"
# mysql -u root -p"${DB_ROOT_PASSWD}" -e "CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWD}';"
# mysql -u root -p"${DB_ROOT_PASSWD}" -e "GRANT ALL PRIVILEGES ON \${DB_NAME}\.* TO '${DB_USER}'@'%';"
# mysql -u root -p"${DB_ROOT_PASSWD}" -e "FLUSH PRIVILEGES;"

# # Stop temporary service cleanly
# service mariadb stop
# sleep 1

# # Run MariaDB in foreground (container will stay alive)
# exec mariadbd
