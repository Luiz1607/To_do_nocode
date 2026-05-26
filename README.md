# Todo App

Aplicação web de To-Do List criada com Ruby on Rails, PostgreSQL, Hotwire/Turbo, Stimulus, Tailwind CSS e Docker.

## Funcionalidades

- Cadastro de usuário com senha criptografada via bcrypt.
- Login e logout usando sessões do Rails.
- Cada usuário visualiza e gerencia apenas suas próprias tarefas.
- CRUD completo de tarefas.
- Marcação de tarefa como pendente ou concluída.
- Filtros por todas, pendentes e concluídas.
- Campos de tarefa: título, descrição, status, prioridade, data de vencimento e usuário responsável.
- Interface responsiva com Tailwind CSS.
- Mensagens de flash para sucesso e erro.

## Tecnologias

- Ruby 3.4.8
- Rails 8.0.2
- PostgreSQL 16
- Hotwire/Turbo
- Stimulus
- Tailwind CSS
- Docker e Docker Compose

## Estrutura

```txt
todo_app/
├── app/
│   ├── controllers/
│   ├── helpers/
│   ├── javascript/
│   ├── models/
│   └── views/
├── config/
├── db/
│   └── migrate/
├── Dockerfile
├── docker-compose.yml
└── README.md
```

## Como o projeto foi criado

Comandos usados para criar a base do projeto:

```bash
cd ~/Desenvolvimento/PersonalProjects
rails new todo_app -d postgresql -c tailwind --skip-action-mailbox --skip-action-text --skip-active-storage --skip-jbuilder --skip-system-test
cd todo_app
```

Os models, controllers, views, rotas e migrations foram criados manualmente, sem scaffold.

## Rodando com Docker

Suba a aplicação e o banco:

```bash
docker compose up --build
```

Em outro terminal, rode as migrations se necessário:

```bash
docker compose exec web ruby bin/rails db:migrate
```

Acesse:

```txt
http://localhost:3000
```

O entrypoint também executa `db:prepare` quando o servidor Rails inicia, então em muitos casos o banco já será criado e migrado automaticamente.

## Comandos úteis

Criar o banco:

```bash
docker compose exec web ruby bin/rails db:create
```

Rodar migrations:

```bash
docker compose exec web ruby bin/rails db:migrate
```

Abrir console Rails:

```bash
docker compose exec web ruby bin/rails console
```

Parar os containers:

```bash
docker compose down
```

Remover volumes do banco:

```bash
docker compose down -v
```

## Rodando sem Docker

Pré-requisitos:

- Ruby 3.4.8
- PostgreSQL instalado e rodando
- Bundler

Instale as dependências:

```bash
bundle install
```

Configure as variáveis de ambiente se o PostgreSQL local não usar os padrões:

```bash
export POSTGRES_HOST=localhost
export POSTGRES_USER=postgres
export POSTGRES_PASSWORD=postgres
export POSTGRES_DB=todo_app_development
```

Crie e migre o banco:

```bash
./bin/rails db:create
./bin/rails db:migrate
```

Execute o servidor:

```bash
./bin/rails server
```

## Funcionamento

Usuários são registrados em `users` com `password_digest` e autenticação via `has_secure_password`. Após login, o id do usuário fica salvo em `session[:user_id]`. O helper `current_user` centraliza o usuário autenticado, e `before_action :require_login` protege todas as rotas de tarefas.

As tarefas pertencem a um usuário (`Task belongs_to :user`) e são sempre buscadas a partir de `current_user.tasks`, impedindo acesso a tarefas de outros usuários. Os campos `status` e `priority` usam enums, e a listagem aplica filtros por status.
