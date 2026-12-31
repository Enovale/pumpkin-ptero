FROM ubuntu:26.04
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates \
 && rm -rf /var/lib/apt/lists/* \
 && useradd -m -d /mnt/server container
USER container
ENV USER=container HOME=/mnt/server
WORKDIR /mnt/server
CMD ["/bin/bash", "-c", "exec ${STARTUP}"]
