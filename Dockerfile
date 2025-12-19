FROM debian:bookworm-slim

## Ensure latest packages/source repos
RUN apt update -y

## Shell should be bash
RUN apt install -y bash 
SHELL ["/bin/bash", "-c"]

## Make sure these utilities are available to claude
RUN apt install -y \
    curl \
    wget \
    sed  \
    grep \
    git  \
    ripgrep \
    jq \
    nodejs

## Make a non-root user
RUN useradd -m -s /bin/bash claude-user
USER claude-user
WORKDIR /home/claude-user

## Install claude code
RUN curl -fsSL https://claude.ai/install.sh | bash # run the install

# ensure that .local/bin is in $PATH (this is where claude will install by default)
ENV PATH="/home/claude-user/.local/bin:${PATH}"

RUN echo "CLAUDE LOCATION: $(which claude)"
RUN echo "CLAUDE VERSION: $(claude --version)"

CMD ["/bin/bash", "-c", "claude"]
