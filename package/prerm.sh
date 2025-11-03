#!/bin/bash
# ==============================================================================
#  (c) 2025 Astra Empreendedorismo Sistemas e Treinamentos LTDA - AstraDev
#  Website: http://www.astradev.io
#  Licensed under the MIT License (https://opensource.org/licenses/MIT)
# ==============================================================================
set -e
case "$1" in
  remove|deconfigure)
    if command -v systemctl >/dev/null 2>&1; then
      systemctl disable --now caddy.service 2>/dev/null || true
    fi
  ;;
esac
exit 0

