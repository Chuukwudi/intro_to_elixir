# Elixir Phoenix Dev Container

A development container setup for Elixir and Phoenix Framework with PostgreSQL database.

## Tech Stack

- **Elixir:** 1.19.4
- **Erlang/OTP:** 27
- **Phoenix Framework:** 1.8.3
- **PostgreSQL:** 16
- **Node.js:** 20 LTS

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop)
- [Visual Studio Code](https://code.visualstudio.com/)
- [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)

## Quick Start

1. Open this project in VS Code
2. When prompted, click "Reopen in Container" (or use Command Palette: "Dev Containers: Reopen in Container")
3. Wait for the container to build (first time may take 5-10 minutes)
4. Once inside the container, initialize a new Phoenix application:

```bash
cd /workspace
mix phx.new . --app elixir_devcontainer --database postgres
```

5. When prompted about overwriting files, respond accordingly (the devcontainer setup will be preserved)
6. Create the database:

```bash
mix ecto.create
```

7. Start the Phoenix server:

```bash
mix phx.server
```

8. Open your browser to http://localhost:4000

## Database Configuration

The PostgreSQL database is automatically configured with the following credentials:

- **Host:** `db` (Docker service name)
- **Port:** `5432`
- **Database:** `elixir_devcontainer_dev`
- **Username:** `postgres`
- **Password:** `postgres`

These settings are already configured in the `config/dev.exs` file after running `mix phx.new`.

## Common Commands

### Phoenix Development

```bash
# Start the Phoenix server
mix phx.server

# Start Phoenix with interactive Elixir shell
iex -S mix phx.server

# Run tests
mix test

# Run tests with coverage
mix test --cover

# Format code
mix format

# Check code quality with Credo
mix credo

# Run static analysis with Dialyzer
mix dialyzer
```

### Database Operations

```bash
# Create database
mix ecto.create

# Run migrations
mix ecto.migrate

# Rollback last migration
mix ecto.rollback

# Reset database (drop, create, migrate)
mix ecto.reset

# Drop database
mix ecto.drop
```

### Dependencies

```bash
# Install dependencies
mix deps.get

# Update dependencies
mix deps.update --all

# Clean dependencies
mix deps.clean --all
```

## Debugging Tools

The dev container includes:

- **ElixirLS:** Language server with IntelliSense, go-to-definition, and debugging
- **Dialyxir:** Static analysis tool for type checking
- **Credo:** Code quality and consistency checker

### Using IEx Debugger

Add breakpoints in your code:

```elixir
require IEx
IEx.pry()
```

Then start your application with `iex -S mix phx.server` and interact with the breakpoint.

## Ports

- **4000:** Phoenix web server
- **5432:** PostgreSQL database

Both ports are automatically forwarded to your host machine.

## Git Credentials

When using dev containers, if you wish to use git inside the container, see [VS Code documentation on sharing Git credentials](https://code.visualstudio.com/remote/advancedcontainers/sharing-git-credentials#_using-ssh-keys) for instructions on how to allow the dev container to access your local git credentials.

## VS Code Extensions Included

- **ElixirLS** - Elixir language support
- **Phoenix Framework** - Phoenix-specific tooling
- **Tailwind CSS IntelliSense** - Tailwind CSS support (Phoenix 1.7+ default)
- **GitHub Copilot** - AI pair programmer
- **Even Better TOML** - TOML file support

## Notes

- **First startup:** ElixirLS takes 2-5 minutes to compile dependencies on first load
- **Database hostname:** Use `db` (Docker service name), not `localhost` in your Phoenix config
- **Live reload:** Phoenix live reload is enabled by default and works inside the container
- **Node.js:** Included for advanced asset pipeline needs, though Phoenix 1.7+ doesn't require it by default

## Troubleshooting

### ElixirLS not starting

Try reloading the VS Code window (Command Palette: "Developer: Reload Window")

### Database connection errors

Ensure the database service is running:
```bash
docker ps | grep postgres
```

The database should be accessible at hostname `db` from within the dev container.

### Port already in use

If port 4000 or 5432 is already in use on your host machine, update the port mappings in `.devcontainer/docker-compose.yml`.

## Command Sequence for Terraform Deployment

The following commands represent a standard Terraform workflow for infrastructure deployment:

```bash
cd IaC
terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

## Resources

- [Elixir Documentation](https://elixir-lang.org/docs.html)
- [Phoenix Framework Guides](https://hexdocs.pm/phoenix/overview.html)
- [Phoenix LiveView](https://hexdocs.pm/phoenix_live_view/Phoenix.LiveView.html)
- [Ecto Documentation](https://hexdocs.pm/ecto/Ecto.html)
- [ElixirLS GitHub](https://github.com/elixir-lsp/elixir-ls)
