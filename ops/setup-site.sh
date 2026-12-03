#!/bin/bash
echo "== baixando pagina"
mkdir -p /opt/caddy/site
for f in index.html logo.png favicon.png; do
  curl -fsSL "https://raw.githubusercontent.com/marcow00-collab/mn-suporte/mn-publish/site/$f" -o "/opt/caddy/site/$f" && echo "ok $f" || { echo "ERRO ao baixar $f"; exit 1; }
done
echo "== gravando Caddyfile"
cat > /opt/caddy/Caddyfile.novo <<'CADDY'
suporte.mninformatica.com.br {
	redir / /baixar/
	redir /baixar /baixar/
	handle_path /baixar/* {
		root * /srv/site
		file_server
	}
	handle {
		reverse_proxy 127.0.0.1:21114
	}
}
CADDY
if docker run --rm -v /opt/caddy/Caddyfile.novo:/etc/caddy/Caddyfile caddy:2 caddy validate --config /etc/caddy/Caddyfile --adapter caddyfile >/tmp/caddy-validate.log 2>&1; then
  cp /opt/caddy/Caddyfile /opt/caddy/Caddyfile.bak 2>/dev/null
  mv /opt/caddy/Caddyfile.novo /opt/caddy/Caddyfile
  echo "ok Caddyfile valido"
else
  echo "ERRO no Caddyfile:"; tail -5 /tmp/caddy-validate.log; exit 1
fi
echo "== reiniciando caddy"
docker rm -f caddy >/dev/null 2>&1
docker run -d --name caddy --restart unless-stopped --net host \
  -v /opt/caddy/Caddyfile:/etc/caddy/Caddyfile \
  -v /opt/caddy/site:/srv/site:ro \
  -v /opt/caddy/data:/data -v /opt/caddy/config:/config \
  caddy:2 >/dev/null && echo "ok caddy"
sleep 5
docker ps --format '{{.Names}}  {{.Status}}'
curl -s -o /dev/null -w "teste local /baixar/: %{http_code}\n" --resolve suporte.mninformatica.com.br:443:127.0.0.1 https://suporte.mninformatica.com.br/baixar/
