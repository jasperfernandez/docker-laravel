#!/bin/bash
set -e

if [ ! -f "vendor/autoload.php" ]; then
    echo "autoload.php not found, running composer install..."
    composer install --no-interaction --optimize-autoloader
fi

if [ ! -d "node_modules" ]; then
    echo "node_modules not found, running npm install..."
    npm install
fi

chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache

exec /usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf