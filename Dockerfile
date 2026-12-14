FROM maptiler/tileserver-gl:latest

COPY config.json /data/config.json
COPY opentopo-compleet.json /data/opentopo-compleet.json
COPY opentopo-wmts-style.json /data/opentopo-wmts-style.json

ENV PORT=8080
EXPOSE 8080

CMD ["--config", "/data/config.json", "--port", "8080"]
