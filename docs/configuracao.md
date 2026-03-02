# Documentação Técnica - NexaTech

## Servidor Web
- **Software:** Nginx
- **Sistema:** Ubuntu 24.04
- **Porta:** 80
- **Root:** /var/www/NexaTech

## Virtual Host
O arquivo de configuração está em `/etc/nginx/sites-available/nexatech`
e ativado via link simbólico em `/etc/nginx/sites-enabled/nexatech`.

## Logs
- **Acesso:** /var/log/nginx/nexatech_access.log
- **Erro:** /var/log/nginx/nexatech_error.log

## Permissões
- Arquivos do site: `chmod 755`
- Dono dos arquivos: `www-data:www-data`
- Motivo: o Nginx roda com o usuário www-data, sem isso retorna erro 403

## Segurança
- Permissões mínimas necessárias nos arquivos
- Nginx sem acesso a diretórios fora do root
- Página 404 customizada evita exposição de informações do servidor

## Comandos Úteis
```bash
# Status do Nginx
sudo systemctl status nginx

# Testar configuração
sudo nginx -t

# Reiniciar
sudo systemctl restart nginx

# Logs de acesso
sudo tail -f /var/log/nginx/nexatech_access.log

# Logs de erro
sudo tail -f /var/log/nginx/nexatech_error.log
```