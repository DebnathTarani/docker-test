FROM astral/uv:python3.13-trixie-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-client \
    git \
    curl \
    iputils-tracepath \
    && rm -rf /var/lib/apt/lists/*

# System-wide SSH legacy config for all users in container
RUN mkdir -p /etc/ssh/ssh_config.d && cat > /etc/ssh/ssh_config.d/10-legacy-routers.conf <<'EOF'
Host *
    KexAlgorithms +diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1
    HostKeyAlgorithms +ssh-rsa,ssh-dss
    PubkeyAcceptedAlgorithms +ssh-rsa,ssh-dss
    Ciphers +aes128-cbc,aes192-cbc,aes256-cbc,3des-cbc
    MACs +hmac-sha1,hmac-sha1-96,hmac-md5
    StrictHostKeyChecking no
    UserKnownHostsFile /dev/null
    LogLevel ERROR
EOF

# install GNOIC
RUN bash -c "$(curl -sL https://get-gnoic.kmrd.dev)"


WORKDIR /app

# cloning git repo for testing
# RUN git clone https://github.com/karimra/gnoic.git

# RUN uv init --bare && \
#     uv add "pyats[full]"

# ENV PATH="/app/.venv/bin:$PATH"

ENTRYPOINT ["tracepath"]
CMD ["--help"]
