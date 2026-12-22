#!/bin/sh
set -e
export PORT="${PORT:-10000}"
# La web llama a la misma direccion publica (Render la da en RENDER_EXTERNAL_URL).
rm -f /app/web/appsettings*.json*
echo "{ \"ApiBaseUrl\": \"${RENDER_EXTERNAL_URL:-http://localhost:$PORT}/\" }" > /app/web/appsettings.json
envsubst '$PORT' < /app/nginx.conf.template > /etc/nginx/nginx.conf
export ASPNETCORE_ENVIRONMENT=Production ASPNETCORE_URLS=http://127.0.0.1:5200
export FourLine__OrigenesCliente__0="${RENDER_EXTERNAL_URL:-http://localhost:$PORT}"
nginx
cd /app/api && exec dotnet FourLine.Api.dll
