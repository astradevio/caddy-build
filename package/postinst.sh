#!/bin/bash
# ==============================================================================
#  (c) 2025 Astra Empreendedorismo Sistemas e Treinamentos LTDA - AstraDev
#  Website: http://www.astradev.io
#  Licensed under the MIT License (https://opensource.org/licenses/MIT)
# ==============================================================================
set -e
case "$1" in
  configure)
    id caddy >/dev/null 2>&1 || useradd --system --home /var/lib/caddy --shell /usr/sbin/nologin caddy
    chown -R caddy:caddy /var/lib/caddy || true
    chown -R caddy:caddy /etc/caddy || true

    # permitir bind em portas <1024
    if command -v setcap >/dev/null 2>&1; then
        setcap cap_net_bind_service=+ep /usr/bin/caddy || true
    fi

    systemctl daemon-reload || true
    #systemctl enable caddy || true
    # não inicia automaticamente em upgrade “silencioso”; comente a linha abaixo se preferir
    #systemctl start caddy || true
  ;;
esac
exit 0

