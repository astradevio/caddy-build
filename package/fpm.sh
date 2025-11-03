#!/bin/bash
# ==============================================================================
#  (c) 2025 Astra Empreendedorismo Sistemas e Treinamentos LTDA - AstraDev
#  Website: http://www.astradev.io
#  Licensed under the MIT License (https://opensource.org/licenses/MIT)
# ==============================================================================
set -e 

STAGE=$(mktemp -d)
CONFIG=../astradev
ARCH="$(dpkg --print-architecture)"
VERSION="1:2025.11.03-1"

echo "🔧 Copiando arquivos personalizados..."
cp $CONFIG/* $STAGE/ -rfvp

mkdir -p $STAGE/usr/bin
cp ../build/caddy $STAGE/usr/bin/caddy -vp

echo "🔧 Ajustando permissões..."
sudo chown root:root $STAGE -R
sudo chmod go-w $STAGE -R

fpm -s dir -t deb \
  -n astradev-caddy \
  -v "$VERSION" \
  -a "$ARCH" \
  --prefix / \
  \
  --vendor "Astra Empreendedorismo Sistemas e Treinamentos Ltda" \
  --maintainer "Leandro Neves <leandro@astradev.io>" \
  --url "http://www.astradev.io" \
  --description "Caddy Web Server (rfc2136 custom build with)" \
  --license "Mixed (Apache-2.0/MIT)" \
  \
  --replaces  "caddy" \
  \
  --depends "systemd" \
  \
  --after-install ./postinst.sh \
  --before-remove ./prerm.sh \
  --deb-systemd $STAGE/lib/systemd/system/caddy.service \
  \
  --config-files /etc/caddy/Caddyfile \
  \
  -C "$STAGE" .

[ -d "$STAGE" ] && rm -rf "$STAGE"
