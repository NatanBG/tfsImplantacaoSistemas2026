#!/bin/bash

# Instala o Nginx
sudo apt update
sudo apt install -y nginx

# Cria a pasta do site
sudo mkdir -p /var/www/NexaTech

# Copia os arquivos do site
sudo cp -r website/* /var/www/NexaTech/

# Configura permissões
sudo chown -R www-data:www-data /var/www/NexaTech
sudo chmod -R 755 /var/www/NexaTech

# Copia a configuração do virtual host
sudo cp nginx/site.conf /etc/nginx/sites-available/nexatech

# Ativa o site
sudo ln -sf /etc/nginx/sites-available/nexatech /etc/nginx/sites-enabled/nexatech

# Habilita nginx no boot e reinicia
sudo systemctl enable nginx
sudo systemctl restart nginx

echo "Instalação concluída! Acesse http://localhost"