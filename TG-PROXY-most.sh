TOKEN="$1"
architect="$2"

echo '█████  ███       ████  ████   ███  █   █ █   █      █   █  ███   ████ █████ 
  █   █          █   █ █   █ █   █  █ █   █ █       ██ ██ █   █ █       █   
  █   █  ██ ████ ████  ████  █   █   █     █   ████ █ █ █ █   █  ███    █   
  █   █   █      █     █  █  █   █  █ █    █        █   █ █   █     █   █   
  █    ███       █     █   █  ███  █   █   █        █   █  ███  ████    █    '
echo ' КОРОЧ управление такое: скрипт.sh "КЛЮЧИК" "АРХЕТЕКТУРА" '

rm -rf tg-ws-proxy
git clone https://github.com/Flowseal/tg-ws-proxy.git
cd tg-ws-proxy
docker build -t tg-ws-proxy:arm64 .
docker run -d --name tg-ws-proxy --restart=always -p 1443:1443 -e TG_WS_PROXY_SECRET=$TOKEN  tg-ws-proxy:$architect
docker ps -a
echo "Вроде все готово!"
docker logs --tail 100 tg-ws-proxy
cd ~
