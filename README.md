# n8n via Docker Compose

Este projeto fornece uma configuração simples para executar o n8n usando Docker Compose.

## Pré-requisitos
- Docker Desktop instalado
- Docker Compose disponível (no Docker Desktop atual, o comando é `docker compose`)

## Arquivos
- `docker-compose.yml`: definição do serviço n8n com variáveis de ambiente
- `workflow.json`: exemplo de workflow vazio para importação futura
- `start.sh`: script opcional para subir os serviços (funciona em ambientes Bash como WSL/Git Bash)
- `README.md`: este guia

## Variáveis de ambiente necessárias
Defina as seguintes variáveis (preferencialmente em um arquivo `.env` na mesma pasta):
- `N8N_USER`: usuário para autenticação básica
- `N8N_PASSWORD`: senha para autenticação básica
- `WEBHOOK_URL`: URL pública para webhooks do n8n (ex.: https://seu-dominio.com)
- `OPENAI_API_KEY`: chave da API OpenAI
- `EVOLUTION_AI_TOKEN`: token Evolution AI
- `EVOLUTION_AI_INSTANCE_ID`: ID da instância Evolution AI

Exemplo de `.env`:
```
N8N_USER=admin
N8N_PASSWORD=senha-segura
WEBHOOK_URL=https://seu-dominio.com
OPENAI_API_KEY=sk-...
EVOLUTION_AI_TOKEN=...
EVOLUTION_AI_INSTANCE_ID=...
```

Observação: por padrão o `docker-compose.yml` usa `N8N_PROTOCOL=https`. Se você não estiver atrás de um proxy com HTTPS, ajuste para `http` e garanta que o `WEBHOOK_URL` corresponda.

## Como iniciar
Você pode iniciar de duas formas:

1) Usando o script (em WSL/Git Bash):
```
./start.sh
```

2) Diretamente pelo Docker Compose (PowerShell/Terminal):
```
docker compose up -d
```

Para parar:
```
docker compose down
```

## Acesso ao n8n
- URL local: http://localhost:5678
- Autenticação básica: use `N8N_USER` e `N8N_PASSWORD` definidos no `.env`

## Importar o workflow
Dentro do n8n, utilize a opção de importar workflow e selecione o arquivo `workflow.json` deste projeto.