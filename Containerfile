FROM ghcr.io/wayblueorg/hyprland:latest

LABEL org.opencontainers.image.title="Ryozzite OS" \
      org.opencontainers.image.description="Sistema inmutable con escritorio Ryoku"

# 1. Instalar herramientas adicionales para Ryoku
RUN rpm-ostree install \
        fish \
        fastfetch \
        qt6-qtdeclarative \
        qt6-qtsvg \
    && rpm-ostree cleanup -m

# 2. Copiar dotfiles de Ryoku
COPY config-ryoku/.config /etc/skel/.config
COPY config-ryoku/.config /etc/xdg/

# 3. Copiar e instalar script ryoku-update
COPY ryoku-update /usr/bin/ryoku-update
RUN chmod +x /usr/bin/ryoku-update

# 4. Identificación del SO
RUN echo 'NAME="Ryozzite OS"' > /usr/lib/os-release.d/ryozzite.conf || true