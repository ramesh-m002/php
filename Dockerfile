FROM wordpress:6.8.2

# Add wp-content directory
ADD wp-content /usr/src/wordpress/wp-content/

# Add .htaccess file
ADD .htaccess /usr/src/wordpress/

# Add replace script
ADD cicd/replace.sh /usr/local/bin/replace.sh

# Copy PHP configuration for production
RUN mv "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"

# Source our PHP env sub task just below #!/bin/bash so we make as little changes as possible to docker-entrypoint.sh
RUN sed -i '3 a source /usr/local/bin/replace.sh' /usr/local/bin/docker-entrypoint.sh