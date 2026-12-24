
FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    fortune-mod \
    cowsay \
    netcat-openbsd \
    bash && \
    rm -rf /var/lib/apt/lists/*

ENV PATH="/usr/games:${PATH}"

WORKDIR /app

COPY wisecow.sh /app/wisecow.sh

RUN chmod +x /app/wisecow.sh

EXPOSE 4499

CMD ["bash", "/app/wisecow.sh"]

