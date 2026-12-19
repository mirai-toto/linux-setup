FROM ubuntu:26.04 AS base

ENV DEBIAN_FRONTEND=noninteractive
# Required for Homebrew to install non-interactively
ENV NONINTERACTIVE=1

RUN apt-get update && apt-get install -y sudo && rm -rf /var/lib/apt/lists/*

# Create a non-root user with passwordless sudo (mirrors WSL setup).
# USER_UID/USER_GID default to 1000 but dev-env.sh overrides them with the
# invoking host user's ids so bind-mounted files share the same owner on both
# sides (no chowning needed). Free the target uid/gid first: some bases (e.g.
# ubuntu) ship a default user already occupying 1000.
ARG USER_UID=1000
ARG USER_GID=1000
RUN if getent passwd "$USER_UID" >/dev/null; then userdel -r "$(getent passwd "$USER_UID" | cut -d: -f1)" 2>/dev/null || true; fi \
  && if getent group "$USER_GID" >/dev/null; then groupdel "$(getent group "$USER_GID" | cut -d: -f1)" 2>/dev/null || true; fi \
  && groupadd -g "$USER_GID" testuser \
  && useradd -m -u "$USER_UID" -g "$USER_GID" -s /bin/bash testuser \
  && echo 'testuser ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

USER testuser
ENV USER=testuser
WORKDIR /home/testuser

FROM base AS install

COPY --chown=testuser:testuser . /home/testuser/linux-setup
# Record the exit code so the logs target is available even after a failure.
RUN cd /home/testuser/linux-setup \
  && (bash install.sh 2>&1; echo "install.sh exit=$?") | tee /tmp/install.log

FROM scratch AS logs
COPY --from=install /tmp/install.log /

FROM install AS final
RUN grep -qx 'install.sh exit=0' /tmp/install.log || { cat /tmp/install.log; exit 1; }
RUN test -x /home/linuxbrew/.linuxbrew/bin/zsh || { echo "zsh missing"; exit 1; }
CMD ["/home/linuxbrew/.linuxbrew/bin/zsh"]
