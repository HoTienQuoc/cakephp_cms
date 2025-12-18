FROM php:8.5-apache

# Cài các extension cần cho CakePHP
RUN apt-get update && apt-get install -y \
    libicu-dev libpng-dev libonig-dev libxml2-dev zip unzip git \
    && docker-php-ext-install intl pdo pdo_mysql opcache \
    && docker-php-ext-enable intl

# Bật mod_rewrite cho Apache (CakePHP cần)
RUN a2enmod rewrite

# Đặt thư mục làm việc
WORKDIR /var/www/html

# Copy code (có thể dùng volume để auto-sync)
COPY ./Cakephp_cms /var/www/html

# Chỉnh DocumentRoot về webroot của CakePHP
RUN sed -i 's#/var/www/html#/var/www/html/webroot#g' /etc/apache2/sites-available/000-default.conf

# Quyền truy cập
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80
CMD ["apache2-foreground"]
