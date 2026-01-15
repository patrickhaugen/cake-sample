FROM php:8.3-apache
RUN a2enmod rewrite
RUN apt update && apt install -y libicu-dev
RUN docker-php-ext-configure intl && docker-php-ext-install intl
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer
COPY --chown=www-data:www-data . /var/www/html/
RUN composer install -q
RUN rm /var/www/html/config/app_local.php
ENV SECURITY_SALT=insecure_bef157b79b9f98c2231ece1b24a1fb54
ENV DEBUG=true