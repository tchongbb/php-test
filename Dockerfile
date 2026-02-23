# 測試用 Dockerfile - 僅包含 PHP + Apache
FROM php:8.4-apache

# 啟用 Apache rewrite 模組
RUN a2enmod rewrite

# 複製網站檔案
COPY index.php /var/www/html/

# 設定權限
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80

CMD ["apache2-foreground"]
