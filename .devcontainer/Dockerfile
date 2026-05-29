FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    curl \
    wget \
    unzip \
    gnupg \
    lsb-release \
    ca-certificates \
    software-properties-common \
    apt-transport-https \
    python3 \
    python3-pip \
    python3-venv \
    pipx \
    jq \
    yq \
    git \
    make \
    vim \
    nano \
    zsh \
    bash-completion \
    build-essential \
    openssh-client \
    rsync \
    iputils-ping \
    dnsutils \
    net-tools \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://apt.releases.hashicorp.com/gpg | gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" > /etc/apt/sources.list.d/hashicorp.list \
    && apt-get update \
    && apt-get install -y terraform \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg | gpg --dearmor -o /usr/share/keyrings/cloud.google.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" > /etc/apt/sources.list.d/google-cloud-sdk.list \
    && apt-get update \
    && apt-get install -y google-cloud-cli google-cloud-cli-gke-gcloud-auth-plugin \
    && rm -rf /var/lib/apt/lists/*

RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip" -o "/tmp/awscliv2.zip" \
    && unzip /tmp/awscliv2.zip -d /tmp \
    && /tmp/aws/install \
    && rm -rf /tmp/aws /tmp/awscliv2.zip

RUN pipx install --include-deps ansible \
    && pipx install ansible-lint \
    && pipx ensurepath

RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y nodejs \
    && npm install -g @openai/codex \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://github.com/vultr/vultr-cli/releases/latest/download/vultr-cli_Linux_arm64.tar.gz -o /tmp/vultr-cli.tar.gz \
    && mkdir -p /tmp/vultr-cli \
    && tar -xzf /tmp/vultr-cli.tar.gz -C /tmp/vultr-cli \
    && find /tmp/vultr-cli -type f -name "vultr-cli" -exec install -m 0755 {} /usr/local/bin/vultr-cli \; \
    && rm -rf /tmp/vultr-cli /tmp/vultr-cli.tar.gz

USER vscode

ENV PATH="/home/vscode/.local/bin:${PATH}"
