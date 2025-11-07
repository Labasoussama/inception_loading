#!/bin/bash
sleep 2;
wp-cli.phar core download --allow-root
wp-cli.phar config create --dbname=$DB_NAME --dbuser=$DB_USER --dbpass=$DB_PASSWD --dbhost=mariadb --allow-root
wp-cli.phar core install --url=$DOMAIN_NAME --title=$SITE_TITLE --admin_user=$DB_ROOT --admin_password=$DB_ROOT_PASSWD --admin_email=$ADMIN_MAIL --allow-root
wp-cli.phar user create $GUSER_LOGIN $GUSER_MAIL --role=subscriber --user_pass=$GUSER_PASS --allow-root
mkdir -p /run/php
php-fpm7.4 -F -R
