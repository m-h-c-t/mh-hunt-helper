# Test-only app image: the repo is baked in (no bind mount), so a test run never touches
# the developer's public/*.json or dev config. Built by compose.test.yml.
FROM serversideup/php:8.5-fpm-nginx

USER root
RUN install-php-extensions gd \
 && mkdir -p /state && chown www-data:www-data /state

COPY tests/stack/php.ini /usr/local/etc/php/conf.d/zz-test.ini
COPY --chown=www-data:www-data . /var/www/html

# Test stand-ins for the gitignored production files.
COPY --chown=www-data:www-data tests/stack/config.php tests/stack/versions.txt tests/stack/check-ban.php tests/stack/countdown-settings.php /var/www/html/public/

# Legacy JSON state lives on the shared /state volume so tests can reset and inspect it.
RUN for f in tracker rejections errors; do ln -sf /state/$f.json /var/www/html/public/$f.json; done

USER www-data
RUN composer install --no-dev --no-interaction --no-progress --working-dir=/var/www/html
