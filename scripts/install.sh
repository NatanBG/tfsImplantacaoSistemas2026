#!/bin/bash

# Instala o Nginx
sudo apt update
sudo apt install -y nginx

# Cria a pasta do site
sudo mkdir -p /var/www/TheckCorp

# Copia os arquivos do site
sudo cp -r website/* /var/www/TheckCorp/

# Configura permissões
sudo chown -R www-data:www-data /var/www/TheckCorp
sudo chmod -R 755 /var/www/TheckCorp

# Copia a configuração do virtual host
sudo cp nginx/site.conf /etc/nginx/sites-available/TheckCorp

# Ativa o site
sudo ln -sf /etc/nginx/sites-available/TheckCorp /etc/nginx/sites-enabled/TheckCorp

# Habilita nginx no boot e reinicia
sudo systemctl enable nginx
sudo systemctl restart nginx

echo "Instalação concluída! Acesse http://localhost"