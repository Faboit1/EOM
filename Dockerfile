# MCP Director client for Pterodactyl: Minecraft (Fabric) on a virtual screen with software OpenGL, for a
# machine with no GPU. Built on the Pterodactyl Java 25 image (Minecraft 26.x needs Java 25), so it keeps that
# image's user ("container"), working folder (/home/container), tini and /entrypoint.sh, which runs the egg's
# startup command. See README.md.
ARG BASE=ghcr.io/parkervcp/yolks:java_25
FROM ${BASE}

USER root

# Xvfb (virtual screen), Mesa (llvmpipe: OpenGL 4.5 on the CPU), the X libraries GLFW loads, ffmpeg (the mod's
# video encoding), and Python for the launcher.
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      xvfb xauth x11-xkb-utils xkb-data \
      libgl1 libglx-mesa0 libgl1-mesa-dri libegl1 libegl-mesa0 mesa-utils \
      libx11-6 libxext6 libxrender1 libxrandr2 libxinerama1 libxcursor1 libxi6 libxxf86vm1 libxtst6 \
      ffmpeg python3 python3-venv procps \
 && rm -rf /var/lib/apt/lists/*

# portablemc: installs Minecraft and Fabric, and signs in a Microsoft account with a device code
# (microsoft.com/link), which works from the panel console.
ARG PORTABLEMC_VERSION=5.0.6
RUN python3 -m venv /opt/portablemc \
 && /opt/portablemc/bin/pip install --no-cache-dir "portablemc==${PORTABLEMC_VERSION}" \
 && ln -s /opt/portablemc/bin/portablemc /usr/local/bin/portablemc

COPY director-start /usr/local/bin/director-start
RUN chmod 755 /usr/local/bin/director-start

LABEL org.opencontainers.image.source="https://github.com/Faboit1/EOM" \
      org.opencontainers.image.description="Minecraft client with MCP Director for Pterodactyl (no GPU needed)"

USER container
ENV USER=container HOME=/home/container
WORKDIR /home/container
