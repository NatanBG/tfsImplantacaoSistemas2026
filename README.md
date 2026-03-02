# TF01 - TheckCorp

## Aluno
- **Nome:** Natan Borges Leme
- **RA:** 6324696
- **Curso:** Análise e Desenvolvimento de Sistemas

## Empresa Fictícia
- **Nome:** TheckCorp
- **Ramo:** Tecnologia da Informação
- **Descrição:** Empresa especializada em desenvolvimento web, infraestrutura cloud e consultoria em TI para pequenas e médias empresas.

## Como Executar

### Pré-requisitos
- Ubuntu 20.04+ ou similar
- Acesso sudo

### Instalação
```bash
# Clone o repositório
git clone https://github.com/NatanBG/tfsImplantacaoSistemas2026.git
cd TF01

# Execute o script de instalação
chmod +x scripts/install.sh
./scripts/install.sh
```

## Acesso
- Site principal: http://localhost
- Páginas disponíveis:
  - `/` (Home)
  - `/sobre.html`
  - `/servicos.html`
  - `/contato.html`

## Configurações Aplicadas
- Nginx configurado com virtual host personalizado
- Logs personalizados em `/var/log/nginx/TheckCorp_access.log` e `/var/log/nginx/TheckCorp_error.log`
- Permissões configuradas para usuário `www-data`
- Página 404 customizada

## Comandos Úteis
```bash
# Verificar status do Nginx
sudo systemctl status nginx

# Ver logs de acesso
sudo tail -f /var/log/nginx/TheckCorp_access.log

# Ver logs de erro
sudo tail -f /var/log/nginx/TheckCorp_error.log

# Testar configuração do Nginx
sudo nginx -t

# Reiniciar Nginx
sudo systemctl restart nginx
```
