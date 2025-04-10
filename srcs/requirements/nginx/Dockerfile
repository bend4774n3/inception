FROM debian:bullseye

# Install nginx and OpenSSL
RUN apt-get update && \
    apt-get install -y nginx openssl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Copy nginx configuration
COPY conf/nginx.conf /etc/nginx/conf.d/default.conf

# Create directory for SSL certificates
RUN mkdir -p /etc/nginx/ssl

# Generate SSL certificates
RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout /etc/nginx/ssl/nginx.key \
    -out /etc/nginx/ssl/nginx.crt \
    -subj "/C=FR/ST=IDF/L=Paris/O=42/OU=42/CN=zbendahh.42.fr/emailAddress=zbendahh@student.42.fr"

# Create directory for website files
RUN mkdir -p /var/www/html

# Set proper permissions
RUN chown -R www-data:www-data /var/www/html

# Expose HTTPS port
EXPOSE 443

# Start nginx in foreground
CMD ["nginx", "-g", "daemon off;"]