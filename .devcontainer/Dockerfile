FROM elixir:1.19.4-otp-27

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive \
    MIX_ENV=dev \
    # Ensure global npm binaries and Claude's default paths are included
    PATH="/usr/local/share/npm-global/bin:/root/.claude/bin:${PATH}"

# 1. Install System Dependencies
RUN apt-get update && \
    apt-get install -y \
    ca-certificates \
    curl \
    git \
    unzip \
    wget \
    gnupg \
    lsb-release \
    build-essential \
    inotify-tools \
    postgresql-client \
    tree \
    htop && \
    # Install Node.js 20 LTS (Required for Phoenix & Claude Code)
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    # Cleanup
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 2. Install Elixir package managers and Phoenix
RUN mix local.hex --force && \

    mix local.rebar --force && \
    mix archive.install hex phx_new 1.8.3 --force

# 3. Install AWS CLI v2 with architecture detection
RUN ARCH=$(uname -m) && \
    if [ "$ARCH" = "x86_64" ]; then AWSCLI_ARCH="x86_64"; \
    elif [ "$ARCH" = "aarch64" ]; then AWSCLI_ARCH="aarch64"; \
    else echo "Unsupported architecture: $ARCH" && exit 1; fi && \
    curl "https://awscli.amazonaws.com/awscli-exe-linux-${AWSCLI_ARCH}.zip" -o "awscliv2.zip" && \
    unzip awscliv2.zip && \
    ./aws/install --bin-dir /usr/local/bin --install-dir /usr/local/aws-cli --update && \
    rm -rf awscliv2.zip aws/

# 4. Install Terraform
RUN wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null && \
    echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/hashicorp.list && \
    apt-get update && \
    apt-get install -y terraform && \
    terraform -install-autocomplete || true && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 5. Install Claude Code
# Using npm -g is the most reliable way to ensure the binary is in the system PATH
RUN npm install -g @anthropic-ai/claude-code

# Set working directory (usually handled by docker-compose, but defined here for safety)
WORKDIR /workspace

CMD ["bash"]